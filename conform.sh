#!/usr/bin/env bash
# Build RI-2 from what people write, and run every conformance case.
#
#   bash pgc-ri2-conformance/conform.sh           build into a scratch folder; the workspace stays as it is
#   bash pgc-ri2-conformance/conform.sh --clean   move the workspace's snapshots/, evidence/ and data/ aside,
#                                                 then build them fresh in the workspace
#
# The script builds and tests the three machine workspaces, seals both platforms' genesis, and builds
# web_contacts with one command (pgc-ri2-transformation/tools/build.py). The build regenerates every
# generated file in place, seals each proposal, and runs the run cases. The script then runs the
# checks the build leaves out: the change request checks, the planted build defects, the state cases
# (SW), the scenario, and the release test. The release test builds a copy of web_contacts, applies
# the suite's test change requests `TEST_CR_1` and `TEST_CR_2` as releases 1 and 2, and activates a
# filled store at each: release 1 migrates every contact, and release 2 retires the note.
#
# - The default mode writes snapshots, records and data to a scratch folder.
# - --clean moves the workspace's snapshots/, evidence/ and data/ into the scratch folder, and builds
#   them fresh in the workspace. The scenario's records stay in data/web_contacts/ for people to
#   read, with contacts.json, the contacts view.
#
# In both modes every regenerated file must equal its committed bytes. After a change to a ledger or
# a tool, the first run reports the files that differ. Commit them, and the next run passes.
#
# The script reports the four measures: law coverage, defect detection, mutation detection and
# unplanned escapes. A check passes when its command exits 0 and prints the line the check expects. A
# failed check prints its command, what it wanted and its output. The scratch folder keeps
# checks.log, one line per check, and out/, each check's output. The script exits 1 when any check fails.
set -u

usage() { echo "usage: conform.sh [--clean]"; exit 2; }
MODE=scratch
case "${1:-}" in
  "") ;;
  --clean) MODE=clean ;;
  *) usage ;;
esac
[ $# -le 1 ] || usage

W=$(cd "$(dirname "$0")/.." && pwd)
C=$W/pgc-ri2-conformance
T=$W/pgc-ri2-transformation/tools
X=$W/pgc-ri2-execution/target/release
PL=$W/pgc-ri2-platforms/platforms/local_unsigned
D=$C/web_contacts
FUEL=1000000
TMP=$(mktemp -d "${TMPDIR:-/tmp}/conform.XXXXXX")
mkdir -p "$TMP/out"
LOG=$TMP/checks.log
PASS=0
FAIL=0
FAILED=()
START=$SECONDS
LAST=$SECONDS
. "$HOME/.cargo/env"

check() {
  local name=$1 want=$2
  shift 2
  local out code n
  out=$("$@" 2>&1)
  code=$?
  n=$((PASS + FAIL + 1))
  printf '%s\n' "$out" > "$TMP/out/$n.txt"
  if [ $code -eq 0 ] && printf '%s\n' "$out" | grep -Eq -- "$want"; then
    PASS=$((PASS + 1))
    printf 'ok    %4ds  %s\n' $((SECONDS - LAST)) "$name" | tee -a "$LOG"
  else
    FAIL=$((FAIL + 1))
    FAILED+=("$name")
    {
      printf 'FAIL  %4ds  %s\n' $((SECONDS - LAST)) "$name"
      printf '      exit %s, and wanted a line matching: %s\n' "$code" "$want"
      printf '      command: %s\n' "$(printf '%s ' "$@" | cut -c1-600)"
      printf '%s\n' "$out" | tail -40 | sed 's/^/      | /'
    } | tee -a "$LOG"
  fi
  LAST=$SECONDS
}

section() { printf '\n== %s\n' "$1"; }

if [ $MODE = clean ]; then
  mkdir -p "$TMP/retired"
  for d in snapshots evidence data; do
    if [ -e "$W/$d" ]; then mv "$W/$d" "$TMP/retired/"; fi
  done
  INTO=$W
else
  INTO=$TMP/into
fi

section "the machines"
for r in pgc-ri2-snapshot pgc-ri2-construction pgc-ri2-execution; do
  check "$r builds, and its tests pass" "test result: ok" bash -c "cd $W/$r && cargo build --release -q && cargo test --release -q"
done

section "the two readers"
check "the checker reads the shared YAML fixtures as construction does" "fixtures read alike, 0 failed" python3 -I "$T/tests/yaml_cases.py"
check "the checker evaluates the shared condition cases as construction does" "conditions evaluated alike, 0 failed" python3 -I "$T/tests/cel_cases.py" "$W/pgc-ri2-construction/tests/cel_cases.txt"

section "the platforms"
check "local_unsigned's genesis seals" "^genesis [0-9a-f]{64}" python3 -I "$T/build.py" platform "$PL" --workspace "$W" --into "$INTO"
check "signed_federated's genesis seals" "^genesis [0-9a-f]{64}" python3 -I "$T/build.py" platform "$W/pgc-ri2-platforms/platforms/signed_federated" --workspace "$W" --into "$TMP/signed"
for p in local_unsigned signed_federated; do
  P=$(printf '%s' $p | tr a-z A-Z)
  check "$p's genesis proposal checks clean" " 0 refused" bash -c "cd $W/pgc-ri2-platforms/platforms/$p && python3 -I $T/lanes/check_lanes.py construction_proposals/GENESIS_$P.yaml"
done

section "web_contacts"
CR=$D/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md
check "CR_0's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR" --check
check "CR_0 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR" "$W" "$TMP/carry"
check "the domain builds: its run cases pass, and its derivation matches" "web_contacts is complete" \
  python3 -I "$T/build.py" domain "$D" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases"
check "construction refuses each planted build defect" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $D $PL $W $D/verification/defects/BUILD_DEFECTS.json"
check "the build refuses a ledger the signed CR no longer projects" "differs from what change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md projects" \
  bash -c "mkdir -p $TMP/stale && cp -R $D $TMP/stale/ && sed -i.bak 's/Please check your current email\\./Changed message./g' $TMP/stale/web_contacts/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md && python3 -I $T/build.py domain $TMP/stale/web_contacts --platform $PL --workspace $W --into $TMP/stale/into; true"
# the owner's approval: a copy without it, a copy approved by someone else, and a copy whose CR
# changed after the owner approved it, each projected again so only the approval tells them apart
approval_copy() {
  local c=$TMP/approval/$1; mkdir -p "$c"; cp -R "$D" "$c/"
  local m=$c/web_contacts/dossier/MANIFEST_WEB_CONTACTS.yaml
  case $1 in
    missing) sed -i.bak '/approval:/,/package:/d' "$m" ;;
    signer) sed -i.bak 's/by: the web_contacts domain owner/by: the contacts administrator/' "$m" ;;
    changed) sed -i.bak 's/Please check your current email\./Changed message./g' "$c/web_contacts/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md"
             python3 -I "$T/change_request/package_to_ledger.py" "$c/web_contacts/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" > /dev/null ;;
  esac
  python3 -I "$T/build.py" domain "$c/web_contacts" --platform "$PL" --workspace "$W" --into "$c/into" 2>&1; true
}
check "the build refuses a CR the owner has not approved" "change request 0 carries no approval" approval_copy missing
check "the build refuses an approval by someone other than the ledger's owner" "is approved by the contacts administrator" approval_copy signer
check "the build refuses a CR that changed after the owner approved it" "the owner approved package" approval_copy changed
SNAP=$INTO/snapshots/local_unsigned.0/web_contacts/releases/0/behavior
check "the state cases pass (SW)" "cases run, 0 failed" "$X/run-state-cases" "$SNAP" "$D/verification/STATE_CASES_WEB_CONTACTS.json" --evidence "$INTO/evidence" --fuel $FUEL
check "the scenario runs every operation" "every operation exercised" "$X/run-scenario" "$SNAP" "$D/verification/SCENARIO_WEB_CONTACTS.json" --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL

section "web_mail_client"
M=$W/pgc-ri2-conformance/web_mail_client
CRM=$M/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_MAIL_CLIENT.md
check "web_mail_client's CR_0 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRM" --check
check "web_mail_client's CR_0 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRM" "$W" "$TMP/carry_mail"
check "web_mail_client builds: its run cases pass on the stand-in mail server, and its derivation matches" "web_mail_client is complete" \
  python3 -I "$T/build.py" domain "$M" --platform "$PL" --workspace "$W" --into "$INTO"
CR1M=$M/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_MAIL_CLIENT.md
check "web_mail_client's draft CR_1 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR1M" --check
MR=$TMP/mail_release
mkdir -p "$MR"
cp -R "$M" "$MR/"
MC=$MR/web_mail_client
rm -rf "$MC"/implementation/*/target "$MC/dossier/change_requests/cr_1" "$MC"/dossier/CR_1_*
if grep -q '^  - cr: 1' "$MC/dossier/MANIFEST_WEB_MAIL_CLIENT.yaml"; then
  sed -i.bak '/^  - cr: 1/,$d' "$MC/dossier/MANIFEST_WEB_MAIL_CLIENT.yaml"
  rm -f "$MC/dossier/MANIFEST_WEB_MAIL_CLIENT.yaml.bak"
fi
check "web_mail_client's CR_0 projects in a copy of the dossier" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MC/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_MAIL_CLIENT.md" "$W/pgc-ri2-transformation"
check "release 0 of the web_mail_client copy packages" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$MC" --platform "$PL" --workspace "$W" --into "$MR/into" --package "$MR/releases"
MR0=$MR/releases/$(ls "$MR/releases" | head -1)
MHEAD=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["head"])' "$MR0/release.json" 2>/dev/null)
mkdir -p "$MC/dossier/change_requests/cr_1"
cp "$CR1M" "$MC/dossier/change_requests/cr_1/"
cp -R "$M/dossier/change_requests/cr_1/diagrams" "$MC/dossier/change_requests/cr_1/"
MCR1=$MC/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_MAIL_CLIENT.md
check "web_mail_client's draft CR_1 projects onto release 0, and changes O-1" "changes .*O-1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MCR1" "$W/pgc-ri2-transformation" --baseline "$MHEAD"
check "web_mail_client's draft CR_1 checks clean on release 0" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$MCR1" "$W" "$MR/carry"
check "a stand-in approval of web_mail_client's draft CR_1, in the copy only" "approves change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MCR1" "$W/pgc-ri2-transformation" --approve "the web_mail_client owner"
check "web_mail_client's draft CR_1 builds release 1 on release 0, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$MC" --platform "$PL" --workspace "$W" --into "$MR/into" --package "$MR/releases" \
  --change "$MC/dossier/CR_1_DIFF_WEB_MAIL_CLIENT.md" --predecessor "$MR0"

section "web_contacts' draft CR_1, on a copy"
CR1C=$D/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_CONTACTS.md
check "web_contacts' draft CR_1 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR1C" --check
CRR=$TMP/contacts_release
mkdir -p "$CRR"
cp -R "$D" "$CRR/"
CC=$CRR/web_contacts
rm -rf "$CC"/implementation/*/target "$CC/dossier/change_requests/cr_1" "$CC"/dossier/CR_1_* "$CC/verification/release_tests"
if grep -q '^  - cr: 1' "$CC/dossier/MANIFEST_WEB_CONTACTS.yaml"; then
  sed -i.bak '/^  - cr: 1/,$d' "$CC/dossier/MANIFEST_WEB_CONTACTS.yaml"
  rm -f "$CC/dossier/MANIFEST_WEB_CONTACTS.yaml.bak"
fi
check "release 0 of the web_contacts copy packages" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$CC" --platform "$PL" --workspace "$W" --into "$CRR/into" --package "$CRR/releases"
CR0=$CRR/releases/$(ls "$CRR/releases" | head -1)
CHEAD=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["head"])' "$CR0/release.json" 2>/dev/null)
mkdir -p "$CC/dossier/change_requests/cr_1"
cp "$CR1C" "$CC/dossier/change_requests/cr_1/"
cp -R "$D/dossier/change_requests/cr_1/diagrams" "$CC/dossier/change_requests/cr_1/"
CCR1=$CC/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_CONTACTS.md
check "web_contacts' draft CR_1 projects onto release 0, and changes C-1" "changes .*C-1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$CCR1" "$W/pgc-ri2-transformation" --baseline "$CHEAD"
check "web_contacts' draft CR_1 checks clean on release 0" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CCR1" "$W" "$CRR/carry"
check "a stand-in approval of web_contacts' draft CR_1, in the copy only" "approves change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$CCR1" "$W/pgc-ri2-transformation" --approve "the web_contacts domain owner"
check "web_contacts' draft CR_1 builds release 1 on release 0, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$CC" --platform "$PL" --workspace "$W" --into "$CRR/into" --package "$CRR/releases" \
  --change "$CC/dossier/CR_1_DIFF_WEB_CONTACTS.md" --predecessor "$CR0"

section "the web interface"
# a person and the administrator use the system as people do: through its pages, on a fresh store
web_probe() {
  local d=$TMP/web port=7993 n=0 pid
  local U=http://127.0.0.1:$port P="Cookie: who=centristuprising%40gmail.com" A="Cookie: who=contacts%20administrator" C="domain?ns=web_contacts"
  mkdir -p "$d"
  # the server changes no store, so it refuses one that activation has not brought in line (decision 7)
  "$X/serve" "$SNAP" --data "$d/data" --evidence "$d/evidence" --fuel $FUEL --port $port 2>&1 | grep -q "is not ready" && n=$((n + 1)) && echo "the server refuses a store no activation readied"
  "$X/activate" "$SNAP" --data "$d/data" > "$d/activate.log" 2>&1
  "$X/serve" "$SNAP" --data "$d/data" --evidence "$d/evidence" --fuel $FUEL --port $port > "$d/serve.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "$U/" && break; sleep 0.1; done
  curl -s "$U/" | grep -q 'href="/domain?ns=web_contacts">Web contacts<' && n=$((n + 1)) && echo "the splash page lists each domain the server serves"
  curl -s "$U/$C" | grep -q "Sign in" && n=$((n + 1)) && echo "a stranger is asked to sign in"
  curl -s -H "$P" "$U/$C" | grep -q ">Register<" && n=$((n + 1)) && echo "a person's page offers Register"
  curl -s -H "$P" "$U/$C" | grep -q ">List<" || { n=$((n + 1)); echo "a person's page offers no List"; }
  curl -s -H "$P" "$U/op?name=contacts.register" | grep -q '<select name="in.web_wallet"><option value="false" selected>No' && n=$((n + 1)) && echo "the web wallet entry is a Yes/No choice set to No"
  # a person who wants a wallet has a Gmail mailbox, which can receive the notices (the cast's rule)
  curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=centristuprising@gmail.com --data-urlencode in.web_wallet=true \
    | grep -q "Thank you for registering. We will send another email after a wallet is set up." && n=$((n + 1)) && echo "the form registers Bachi, with the wallet message"
  curl -s -H "$A" "$U/view?domain=web_contacts&file=contacts" | grep -q "centristuprising@gmail.com" && n=$((n + 1)) && echo "the administrator's view holds Bachi"
  curl -s -H "$A" "$U/$C" | grep -q ">Register<" || { n=$((n + 1)); echo "the administrator's page offers no Register"; }
  curl -s -H "$P" "$U/view?domain=web_contacts&file=contacts" | grep -q "may not read this view" && n=$((n + 1)) && echo "a person may not read the view"
  kill $pid
  echo "web: $n of 10"
}
check "a person registers through the pages, and only the administrator reads the contacts database" "^web: 10 of 10$" web_probe

section "the release test: TEST_CR_1 and TEST_CR_2 on a copy of web_contacts"
RT=$TMP/release_test
mkdir -p "$RT"
cp -R "$D" "$RT/"
rm -rf "$RT/web_contacts/verification/release_tests" "$RT/web_contacts/dossier/change_requests/cr_1"
mkdir -p "$RT/web_contacts/dossier/change_requests/cr_1"
cp "$D/verification/release_tests/cr_1/CR_1_REQUEST_WEB_CONTACTS.md" "$RT/web_contacts/dossier/change_requests/cr_1/"
check "release 0 of the copy packages" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$RT/web_contacts" --platform "$PL" --workspace "$W" --into "$RT/into" --package "$RT/releases"
R0=$RT/releases/$(ls "$RT/releases" | head -1)
HEAD=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["head"])' "$R0/release.json" 2>/dev/null)
check "TEST_CR_1 projects onto release 0, and changes C-1" "changes .*C-1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --baseline "$HEAD"
check "the owner approves TEST_CR_1's package" "approves change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --approve "the web_contacts domain owner"
BEFORE=$(ls "$RT/releases")
check "TEST_CR_1 builds release 1 on release 0, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$RT/web_contacts" --platform "$PL" --workspace "$W" --into "$RT/into" --package "$RT/releases" \
  --change "$RT/web_contacts/dossier/CR_1_DIFF_WEB_CONTACTS.md" --predecessor "$R0"
RS=$RT/into/snapshots/local_unsigned.0/web_contacts/releases
R1S=""
for l in binding behavior policy; do if [ -d "$RS/1/$l" ]; then R1S=$RS/1/$l; break; fi; done
VERIFY=(contacts.verify --caller "member domain" --data "$RT/data" --evidence "$RT/evidence" --fuel $FUEL current_email=liam@omnibachi.org)
check "the scenario fills release 0's store" "every operation exercised" "$X/run-scenario" "$RS/0/behavior" "$D/verification/SCENARIO_WEB_CONTACTS.json" --data "$RT/data" --evidence "$RT/evidence" --fuel $FUEL
check "release 1 refuses the store until activation migrates it" "runs UPDATE_RECORD_TYPE first" "$X/run" "$R1S" "${VERIFY[@]}"
STORE=$RT/data/web_contacts/records.json
check "readiness at release 1 reports UPDATE_RECORD_TYPE on the contact, and changes nothing (SW-12)" "^unchanged: .*contact: activation gives updated" bash -c \
  "b=\$(shasum -a 256 < $STORE); r=\$($X/ready $R1S --data $RT/data); a=\$(shasum -a 256 < $STORE); [ \"\$b\" = \"\$a\" ] && echo \"unchanged: \$(echo \$r)\""
EXPECT=$("$X/ready" "$R1S" --data "$RT/data" | sed -n 's/^activate with //p')
check "activation refuses a revision the operator did not approve" "the operator approved revision 0" bash -c "$X/activate $R1S --data $RT/data --expect web_contacts=0 2>&1; true"
check "activation at the approved revision calls UPDATE_RECORD_TYPE on the contact" "PBSW_UPDATE_RECORD_TYPE web_contacts contact: updated" "$X/activate" "$R1S" --data "$RT/data" $EXPECT
check "every contact holds the new phone field, and the type is at revision 2" "^migrated 5 of 5, type revision 2$" \
  python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); r=d["records"]["contact"]; n=sum(1 for v in r.values() if v.get("phone")==""); print("migrated %d of %d, type revision %d" % (n, len(r), d["types"]["contact"]["revision"]))' "$RT/data/web_contacts/records.json"
check "READ_RECORD_TYPE answers the contact's definition at revision 2" "PBSW_READ_RECORD_TYPE web_contacts contact: found" "$X/ready" "$R1S" --data "$RT/data" --type web_contacts.contact --revision 2
check "READ_RECORD_TYPE finds no revision 1, which the store no longer holds" "PBSW_READ_RECORD_TYPE web_contacts contact: not_found" "$X/ready" "$R1S" --data "$RT/data" --type web_contacts.contact --revision 1
check "release 1 serves the migrated store" "person_verified" "$X/run" "$R1S" "${VERIFY[@]}"
check "release 0 refuses the migrated store" "runs UPDATE_RECORD_TYPE first" "$X/run" "$RS/0/behavior" "${VERIFY[@]}"
check "readiness refuses to take the store back to release 0" "does not succeed the release that established it" bash -c "$X/ready $RS/0/behavior --data $RT/data 2>&1; true"
# TEST_CR_2 removes the note that TEST_CR_1 added, so release 2 retires a record type
R1=$RT/releases/$(comm -13 <(echo "$BEFORE") <(ls "$RT/releases") | head -1)
HEAD1=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["head"])' "$R1/release.json" 2>/dev/null)
mkdir -p "$RT/web_contacts/dossier/change_requests/cr_2"
cp "$D/verification/release_tests/cr_2/CR_2_REQUEST_WEB_CONTACTS.md" "$RT/web_contacts/dossier/change_requests/cr_2/"
check "TEST_CR_2 removes the note's elements from release 1, and changes C-1" "changes .*C-1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --baseline "$HEAD1"
check "the owner approves TEST_CR_2's package" "approves change request 2" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --approve "the web_contacts domain owner"
check "TEST_CR_2 builds release 2 on release 1, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$RT/web_contacts" --platform "$PL" --workspace "$W" --into "$RT/into" --package "$RT/releases" \
  --change "$RT/web_contacts/dossier/CR_2_DIFF_WEB_CONTACTS.md" --predecessor "$R1"
R2S=""
for l in binding behavior policy; do if [ -d "$RS/2/$l" ]; then R2S=$RS/2/$l; break; fi; done
cp -R "$RT/data" "$RT/noted"
check "the administrator adds a note at release 1, in a copy of the store" "note_added" \
  "$X/run" "$R1S" contacts.add_note --caller "contacts administrator" --data "$RT/noted" --evidence "$RT/evidence" --fuel $FUEL "text=Call back on Monday."
check "readiness at release 2 refuses to retire the note while one remains" "1 of its records remain" bash -c "$X/ready $R2S --data $RT/noted 2>&1; true"
check "readiness at release 2 reports DELETE_RECORD_TYPE on the note" "note: activation gives retired" "$X/ready" "$R2S" --data "$RT/data"
EXPECT2=$("$X/ready" "$R2S" --data "$RT/data" | sed -n 's/^activate with //p')
check "activation at release 2 retires the note" "PBSW_DELETE_RECORD_TYPE web_contacts note: retired" "$X/activate" "$R2S" --data "$RT/data" $EXPECT2
check "READ_RECORD_TYPE refuses the note, which release 2 does not seal" "seals no such record type" bash -c "$X/ready $R2S --data $RT/data --type web_contacts.note 2>&1; true"
check "release 2 serves the store" "person_verified" "$X/run" "$R2S" "${VERIFY[@]}"

section "what people write"
# the sealed identities join the committed files, so a second clean run must seal the same ones
python3 -I -c 'import json,sys; print("\n".join(f"{n["name"]} {n["identity"]}" for n in sorted(json.load(open(sys.argv[1])), key=lambda n: n["name"])))' \
  "$INTO/snapshots/names.json" > "$D/verification/IDENTITIES.txt"
check "every regenerated file equals its committed bytes" "^unchanged$" bash -c \
  "s=\$(git -C $C status --porcelain; git -C $W/pgc-ri2-platforms status --porcelain); if [ -z \"\$s\" ]; then echo unchanged; else echo \"\$s\"; exit 1; fi"

section "the measures"
check "every planted defect is refused and every removed rule noticed" "^escapes: 0 unplanned" \
  python3 -I "$T/tests/measures.py" "$W/pgc-ri2-transformation/catalogs/COHERENCE_LAWS.md" "$TMP/out" \
  --run-cases "$D/verification/RUN_CASES_WEB_CONTACTS.json" --defects "$D/verification/defects/BUILD_DEFECTS.json"
sed 's/^/      /' "$TMP/out/$((PASS + FAIL)).txt"

printf '\n%s checks: %s passed, %s failed, in %ss. Scratch folder: %s\n' $((PASS + FAIL)) $PASS $FAIL $((SECONDS - START)) "$TMP"
if [ $MODE = clean ]; then
  printf 'The earlier snapshots/, evidence/ and data/ are in %s/retired. The scenario'"'"'s records are in %s/data/web_contacts.\n' "$TMP" "$W"
fi
if [ $FAIL -gt 0 ]; then
  printf 'failed:\n'
  printf '  %s\n' "${FAILED[@]}"
  exit 1
fi
