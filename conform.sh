#!/usr/bin/env bash
# Build RI-2 from what people write, and run every conformance case.
#
#   bash pgc-ri2-conformance/conform.sh           build into a scratch folder; the workspace stays as it is
#   bash pgc-ri2-conformance/conform.sh --clean   move the workspace's snapshots/, evidence/ and data/ aside,
#                                                 then build them fresh in the workspace
#   add --verbose to either                       print a line for every check, not one for each section
#   add --serial to either                        run the streams one after another, to read a failure in order
#
# After the platforms, the script runs its sections in streams. web_contacts, web_mail_client,
# web_wallet and web_shop build at once. Then the conformance federation, the web interface and the release test run at once. Each
# stream keeps its own counts, log and check outputs, and the script prints each stream's lines whole,
# in a fixed order. Seals that run at once share the store: construction binds each name under the
# store's lock, and build.py builds the platform under its own lock.
#
# The script builds and tests the three machine workspaces, seals both platforms' genesis, and builds
# web_contacts, web_mail_client, web_wallet and web_shop (pgc-ri2-transformation/tools/build.py).
# Each domain
# builds as a chain: release 0 from a copy of its dossier that holds CR_0 alone, each next release
# from a copy that holds one CR more, and the dossier itself as its last release.
# The conformance federation then seals each manifest version, the last on web_contacts' release 6,
# web_mail_client's release 3, web_wallet's release 3 and web_shop's release 1, and one registration
# crosses the pair:
# web_mail_client asks web_contacts for the address under the manifest. One serve process then runs
# all four members, and a person who signed in once sees their own wallets and their own orders. The build regenerates every generated file in place, seals each proposal,
# and runs the run cases. The script then runs the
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
# In both modes every regenerated file must equal its committed bytes. A run that starts on a clean
# workspace proves it: any file the run rewrites fails the check. A run that starts on uncommitted
# changes, after a change to a CR, a ledger or a tool, cannot prove it, since the build regenerates
# from those changes. That run passes the check, and ends by naming the files to commit with them.
#
# The script reports case executions, blocked cases and four measures: law coverage, defect detection, mutation detection and
# unplanned escapes. A check passes when its command exits 0 and prints the line the check expects. A
# failed check prints its command, what it wanted and its whole output, and the run goes on. By
# default the script prints one line for each section and the final count. The scratch folder keeps
# checks.log, one line per check, and out/, each check's output. The script exits 1 when any check fails.
set -u

usage() { echo "usage: conform.sh [--clean] [--verbose] [--serial]"; exit 2; }
MODE=scratch
VERBOSE=0
SERIAL=0
for a in "$@"; do
  case "$a" in
    --clean) MODE=clean ;;
    --verbose) VERBOSE=1 ;;
    --serial) SERIAL=1 ;;
    *) usage ;;
  esac
done

W=$(cd "$(dirname "$0")/.." && pwd)
C=$W/pgc-ri2-conformance
T=$W/pgc-ri2-transformation/tools
X=$W/pgc-ri2-execution/target/release
PL=$W/pgc-ri2-platforms/platforms/local_unsigned
D=$C/web_contacts
FUEL=1000000
TMP=$(mktemp -d "${TMPDIR:-/tmp}/conform.XXXXXX")
mkdir -p "$TMP/out"
# what people had not committed when the run started, in every repository
REPOS=(pgc-ri2-conformance pgc-ri2-platforms pgc-ri2-transformation pgc-ri2-execution pgc-ri2-construction pgc-ri2-snapshot)
STARTED_DIRTY=$(for r in "${REPOS[@]}"; do git -C "$W/$r" status --porcelain 2>/dev/null | sed "s|^|$r: |"; done)
LOG=$TMP/checks.log
PASS=0
FAIL=0
BLOCKED=0
FAILED=()
START=$SECONDS
LAST=$SECONDS
STREAM=main
NCHK=0
. "$HOME/.cargo/env"

check() {
  local name=$1 want=$2
  shift 2
  local out code n
  out=$("$@" 2>&1)
  code=$?
  NCHK=$((NCHK + 1))
  printf '%s\n' "$out" > "$TMP/out/$STREAM-$NCHK.txt"
  if [ $code -eq 0 ] && printf '%s\n' "$out" | grep -Eq -- "$want"; then
    # A declared open case can block a check without turning it into a pass.
    if printf '%s\n' "$out" | grep -Eq '^federation (one|link): .* [1-9][0-9]* blocked$'; then
      BLOCKED=$((BLOCKED + 1))
      SECT_BLOCKED=$((SECT_BLOCKED + 1))
      printf 'OPEN  %4ds  %s\n' $((SECONDS - LAST)) "$name" | tee -a "$LOG"
      printf '%s\n' "$out" | grep -E '^(open  |      open because |federation (one|link):)' | tee -a "$LOG"
      LAST=$SECONDS
      return 0
    fi
    PASS=$((PASS + 1))
    SECT_OK=$((SECT_OK + 1))
    printf 'ok    %4ds  %s\n' $((SECONDS - LAST)) "$name" >> "$LOG"
    [ $VERBOSE = 1 ] && printf 'ok    %4ds  %s\n' $((SECONDS - LAST)) "$name"
  else
    FAIL=$((FAIL + 1))
    SECT_FAIL=$((SECT_FAIL + 1))
    FAILED+=("$name")
    {
      printf 'FAIL  %4ds  %s\n' $((SECONDS - LAST)) "$name"
      printf '      exit %s, and wanted a line matching: %s\n' "$code" "$want"
      printf '      command: %s\n' "$(printf '%s ' "$@" | cut -c1-600)"
      printf '%s\n' "$out" | sed 's/^/      | /'
    } | tee -a "$LOG"
  fi
  LAST=$SECONDS
}

# each section ends in one line: how many of its checks passed, and its time
SECT=""
SECT_OK=0
SECT_FAIL=0
SECT_BLOCKED=0
SECT_START=$SECONDS
section_end() {
  [ -n "$SECT" ] || return 0
  local mark=ok
  [ $SECT_BLOCKED -gt 0 ] && mark=OPEN
  [ $SECT_FAIL -gt 0 ] && mark=FAIL
  printf '%-4s  %4ds  %s: %s of %s checks pass\n' $mark $((SECONDS - SECT_START)) "$SECT" $SECT_OK $((SECT_OK + SECT_FAIL + SECT_BLOCKED)) | tee -a "$LOG"
}
section() {
  section_end
  SECT=$1 SECT_OK=0 SECT_FAIL=0 SECT_BLOCKED=0 SECT_START=$SECONDS
  [ $VERBOSE = 1 ] && printf '\n== %s\n' "$1"
  return 0
}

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

# a domain with later CRs builds as a chain: release 0 from a copy of its dossier that holds CR_0
# alone, each next release from a copy that holds one CR more, and the dossier itself as its last
# release. Every check of CR_0's rules runs on the CR_0 copy
cr_copy() {
  local into=$1 dom=$2 keep=$3 up k
  up=$(printf '%s' "$2" | tr a-z A-Z)
  mkdir -p "$into"
  cp -R "$C/$dom" "$into/"
  rm -rf "$into/$dom"/implementation/*/target "$into/$dom/verification/release_tests"
  for k in 1 2 3 4 5 6 7 8 9; do
    [ $k -gt $keep ] && rm -rf "$into/$dom/dossier/change_requests/cr_$k" "$into/$dom"/dossier/CR_${k}_*
  done
  rm -rf "$into/$dom/registry" "$into/$dom/construction_proposals"
  mkdir -p "$into/$dom/registry" "$into/$dom/construction_proposals"
  sed -i.bak "/^  - cr: $((keep + 1))\$/,\$d" "$into/$dom/dossier/MANIFEST_$up.yaml"
  rm -f "$into/$dom/dossier/MANIFEST_$up.yaml.bak"
}
cr0_copy() { cr_copy "$1" "$2" 0; }
# the release a build just added to a package folder: the one folder not in the list before it
new_release() {
  local dir=$1 before=$2 r
  for r in $(ls "$dir"); do case " $before " in *" $r "*) ;; *) echo "$dir/$r"; return ;; esac; done
}

# the streams: after the platforms, the domains build at once, then the federation, the web interface
# and the release test run at once. Each stream keeps its own counts, log and outputs, and the script
# prints each stream's lines whole, in a fixed order. --serial runs them one after another
run_stream() {
  local name=$1
  shift
  (
    STREAM=$name
    LOG=$TMP/log.$name
    PASS=0 FAIL=0 BLOCKED=0 NCHK=0 SECT=""
    FAILED=()
    "$@"
    section_end
    echo "$PASS $FAIL $BLOCKED" > "$TMP/count.$name"
    printf '%s\n' ${FAILED[@]+"${FAILED[@]}"} > "$TMP/failed.$name"
  ) > "$TMP/stream.$name" 2>&1
}
spawn() {
  if [ $SERIAL = 1 ]; then run_stream "$@"; else run_stream "$@" & fi
}
join_streams() {
  local name p f b
  wait
  for name in "$@"; do
    cat "$TMP/stream.$name"
    [ -f "$TMP/log.$name" ] && cat "$TMP/log.$name" >> "$LOG"
    read -r p f b < "$TMP/count.$name"
    PASS=$((PASS + p)) FAIL=$((FAIL + f)) BLOCKED=$((BLOCKED + b))
    while IFS= read -r line; do [ -n "$line" ] && FAILED+=("$line"); done < "$TMP/failed.$name"
  done
}

# the paths more than one stream reads
C0=$TMP/release0/web_contacts
SNAP=$INTO/snapshots/local_unsigned.0/web_contacts/releases/0/behavior

stream_contacts() {
section "web_contacts"
CR=$D/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md
CR1=$D/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_CONTACTS.md
CR2=$D/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_CONTACTS.md
CR3=$D/dossier/change_requests/cr_3/CR_3_REQUEST_WEB_CONTACTS.md
CR4=$D/dossier/change_requests/cr_4/CR_4_REQUEST_WEB_CONTACTS.md
CR5=$D/dossier/change_requests/cr_5/CR_5_REQUEST_WEB_CONTACTS.md
CR6=$D/dossier/change_requests/cr_6/CR_6_REQUEST_WEB_CONTACTS.md
check "CR_0's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR" --check
check "CR_0 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR" "$W" "$TMP/carry"
check "CR_1's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR1" --check
check "CR_1 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR1" "$W" "$TMP/carry1"
check "CR_2's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR2" --check
check "CR_2 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR2" "$W" "$TMP/carry2"
check "CR_3's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR3" --check
check "CR_3 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR3" "$W" "$TMP/carry3"
check "CR_4's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR4" --check
check "CR_4 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR4" "$W" "$TMP/carry4"
check "CR_5's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR5" --check
check "CR_5 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR5" "$W" "$TMP/carry5"
check "CR_6's lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR6" --check
check "CR_6 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR6" "$W" "$TMP/carry6"
cr0_copy "$TMP/release0" web_contacts
C0=$TMP/release0/web_contacts
check "CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$C0/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 0 builds from CR_0: its run cases pass, and its derivation matches" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$C0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases"
R0C=$TMP/releases/$(ls "$TMP/releases" | head -1)
cr_copy "$TMP/release1" web_contacts 1
C1=$TMP/release1/web_contacts
check "CR_1 projects in a copy of the dossier that holds CR_0 and CR_1" "change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$C1/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 1 builds on release 0 from CR_1: its run cases pass, and a build from scratch gives the same executable snapshot" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$C1" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases" \
  --change "$C1/dossier/CR_1_DIFF_WEB_CONTACTS.md" --predecessor "$R0C"
R1C=$(new_release "$TMP/releases" "$(basename "$R0C")")
cr_copy "$TMP/release2" web_contacts 2
C2=$TMP/release2/web_contacts
check "CR_2 projects in a copy of the dossier that holds CR_0 to CR_2" "change request 2" \
  python3 -I "$T/change_request/package_to_ledger.py" "$C2/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 2 builds on release 1 from CR_2, which forgets a person at every stage, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$C2" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases" \
  --change "$C2/dossier/CR_2_DIFF_WEB_CONTACTS.md" --predecessor "$R1C"
R2C=$(new_release "$TMP/releases" "$(basename "$R0C") $(basename "$R1C")")
cr_copy "$TMP/release3" web_contacts 3
C3=$TMP/release3/web_contacts
check "CR_3 projects in a copy of the dossier that holds CR_0 to CR_3" "change request 3" \
  python3 -I "$T/change_request/package_to_ledger.py" "$C3/dossier/change_requests/cr_3/CR_3_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 3 builds on release 2 from CR_3, which accepts KYC and asks web_wallet to enroll the person, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$C3" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases" \
  --change "$C3/dossier/CR_3_DIFF_WEB_CONTACTS.md" --predecessor "$R2C"
R3C=$(new_release "$TMP/releases" "$(basename "$R0C") $(basename "$R1C") $(basename "$R2C")")
cr_copy "$TMP/release4" web_contacts 4
C4=$TMP/release4/web_contacts
check "CR_4 projects in a copy of the dossier that holds CR_0 to CR_4" "change request 4" \
  python3 -I "$T/change_request/package_to_ledger.py" "$C4/dossier/change_requests/cr_4/CR_4_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 4 builds on release 3 from CR_4, which rejects KYC and gives web_wallet its reference for a signed-in person, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$C4" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases" \
  --change "$C4/dossier/CR_4_DIFF_WEB_CONTACTS.md" --predecessor "$R3C"
R4C=$(new_release "$TMP/releases" "$(basename "$R0C") $(basename "$R1C") $(basename "$R2C") $(basename "$R3C")")
cr_copy "$TMP/release5" web_contacts 5
C5=$TMP/release5/web_contacts
check "CR_5 projects in a copy of the dossier that holds CR_0 to CR_5" "change request 5" \
  python3 -I "$T/change_request/package_to_ledger.py" "$C5/dossier/change_requests/cr_5/CR_5_REQUEST_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 5 builds on release 4 from CR_5, which sends the wallet notice and lets a forget reach web_wallet, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$C5" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases" \
  --change "$C5/dossier/CR_5_DIFF_WEB_CONTACTS.md" --predecessor "$R4C"
R5C=$(new_release "$TMP/releases" "$(basename "$R0C") $(basename "$R1C") $(basename "$R2C") $(basename "$R3C") $(basename "$R4C")")
check "release 6 builds on release 5 from CR_6, which vouches to web_shop for a wallet holder, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$D" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases" \
  --change "$D/dossier/CR_6_DIFF_WEB_CONTACTS.md" --predecessor "$R5C"
check "construction refuses each planted build defect" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $C0 $PL $W $C0/verification/defects/BUILD_DEFECTS.json"
check "the build refuses a ledger the signed CR no longer projects" "differs from what change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md projects" \
  bash -c "mkdir -p $TMP/stale && cp -R $C0 $TMP/stale/ && sed -i.bak 's/Please check your current email\\./Changed message./g' $TMP/stale/web_contacts/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md && python3 -I $T/build.py domain $TMP/stale/web_contacts --platform $PL --workspace $W --into $TMP/stale/into; true"
# the owner's approval: a copy without it, a copy approved by someone else, and a copy whose CR
# changed after the owner approved it, each projected again so only the approval tells them apart
approval_copy() {
  local c=$TMP/approval/$1; mkdir -p "$c"; cp -R "$C0" "$c/"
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
check "the state cases pass on release 0 (SW)" "cases run, 0 failed" "$X/run-state-cases" "$SNAP" "$D/verification/STATE_CASES_WEB_CONTACTS.json" --evidence "$INTO/evidence" --fuel $FUEL
check "the scenario runs every operation of release 0" "every operation exercised" "$X/run-scenario" "$SNAP" "$D/verification/SCENARIO_WEB_CONTACTS.json" --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL

}

stream_mail() {
section "web_mail_client"
M=$C/web_mail_client
CRM=$M/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_MAIL_CLIENT.md
CR1M=$M/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_MAIL_CLIENT.md
CR2M=$M/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_MAIL_CLIENT.md
CR3M=$M/dossier/change_requests/cr_3/CR_3_REQUEST_WEB_MAIL_CLIENT.md
check "web_mail_client's CR_0 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRM" --check
check "web_mail_client's CR_0 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRM" "$W" "$TMP/carry_mail"
check "web_mail_client's CR_1 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR1M" --check
check "web_mail_client's CR_1 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR1M" "$W" "$TMP/carry_mail1"
check "web_mail_client's CR_2 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR2M" --check
check "web_mail_client's CR_2 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR2M" "$W" "$TMP/carry_mail2"
check "web_mail_client's CR_3 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CR3M" --check
check "web_mail_client's CR_3 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CR3M" "$W" "$TMP/carry_mail3"
cr0_copy "$TMP/mail_release0" web_mail_client
MC=$TMP/mail_release0/web_mail_client
check "web_mail_client's CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MC/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_MAIL_CLIENT.md" "$W/pgc-ri2-transformation"
check "web_mail_client's release 0 builds from CR_0: its run cases pass on the stand-in mail server" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$MC" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases"
MR0=$TMP/mail_releases/$(ls "$TMP/mail_releases" | head -1)
cr_copy "$TMP/mail_release1" web_mail_client 1
MC1C=$TMP/mail_release1/web_mail_client
check "web_mail_client's CR_1 projects in a copy of the dossier that holds CR_0 and CR_1" "change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MC1C/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_MAIL_CLIENT.md" "$W/pgc-ri2-transformation"
check "web_mail_client's release 1 builds on release 0 from CR_1, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$MC1C" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases" \
  --change "$MC1C/dossier/CR_1_DIFF_WEB_MAIL_CLIENT.md" --predecessor "$MR0"
MR1=$(new_release "$TMP/mail_releases" "$(basename "$MR0")")
cr_copy "$TMP/mail_release2" web_mail_client 2
MC2C=$TMP/mail_release2/web_mail_client
check "web_mail_client's CR_2 projects in a copy of the dossier that holds CR_0 to CR_2" "change request 2" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MC2C/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_MAIL_CLIENT.md" "$W/pgc-ri2-transformation"
check "web_mail_client's release 2 builds on release 1 from CR_2, the notice's new words, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$MC2C" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases" \
  --change "$MC2C/dossier/CR_2_DIFF_WEB_MAIL_CLIENT.md" --predecessor "$MR1"
MR2=$(new_release "$TMP/mail_releases" "$(basename "$MR0") $(basename "$MR1")")
check "web_mail_client's release 3 builds on release 2 from CR_3, the wallet notice, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$M" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases" \
  --change "$M/dossier/CR_3_DIFF_WEB_MAIL_CLIENT.md" --predecessor "$MR2"

}

stream_wallet() {
section "web_wallet"
WW=$C/web_wallet
CRW=$WW/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_WALLET.md
CRW1=$WW/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_WALLET.md
CRW2=$WW/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_WALLET.md
CRW3=$WW/dossier/change_requests/cr_3/CR_3_REQUEST_WEB_WALLET.md
check "web_wallet's CR_0 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRW" --check
check "web_wallet's CR_0 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRW" "$W" "$TMP/carry_wallet"
check "web_wallet's CR_1 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRW1" --check
check "web_wallet's CR_1 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRW1" "$W" "$TMP/carry_wallet1"
check "web_wallet's CR_2 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRW2" --check
check "web_wallet's CR_2 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRW2" "$W" "$TMP/carry_wallet2"
check "web_wallet's CR_3 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRW3" --check
check "web_wallet's CR_3 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRW3" "$W" "$TMP/carry_wallet3"
cr0_copy "$TMP/wallet_release0" web_wallet
WC0=$TMP/wallet_release0/web_wallet
check "web_wallet's CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$WC0/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_WALLET.md" "$W/pgc-ri2-transformation"
check "web_wallet's release 0 builds from CR_0: enrollment opens one ETH, one BTC and one USD wallet, and its run cases pass" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$WC0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases"
WR0=$TMP/wallet_releases/$(ls "$TMP/wallet_releases" | head -1)
cr_copy "$TMP/wallet_release1" web_wallet 1
WC1C=$TMP/wallet_release1/web_wallet
check "web_wallet's CR_1 projects in a copy of the dossier that holds CR_0 and CR_1" "change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$WC1C/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_WALLET.md" "$W/pgc-ri2-transformation"
check "web_wallet's release 1 builds on release 0 from CR_1, which shows a person their own wallets, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$WC1C" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases" \
  --change "$WC1C/dossier/CR_1_DIFF_WEB_WALLET.md" --predecessor "$WR0"
WR1=$(new_release "$TMP/wallet_releases" "$(basename "$WR0")")
cr_copy "$TMP/wallet_release2" web_wallet 2
WC2C=$TMP/wallet_release2/web_wallet
check "web_wallet's CR_2 projects in a copy of the dossier that holds CR_0 to CR_2" "change request 2" \
  python3 -I "$T/change_request/package_to_ledger.py" "$WC2C/dossier/change_requests/cr_2/CR_2_REQUEST_WEB_WALLET.md" "$W/pgc-ri2-transformation"
check "web_wallet's release 2 builds on release 1 from CR_2, which forgets a user when web_contacts asks, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$WC2C" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases" \
  --change "$WC2C/dossier/CR_2_DIFF_WEB_WALLET.md" --predecessor "$WR1"
WR2=$(new_release "$TMP/wallet_releases" "$(basename "$WR0") $(basename "$WR1")")
check "web_wallet's release 3 builds on release 2 from CR_3, which opens a wallet only under a user it knows, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$WW" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases" \
  --change "$WW/dossier/CR_3_DIFF_WEB_WALLET.md" --predecessor "$WR2"

}

stream_shop() {
section "web_shop"
WS=$C/web_shop
CRS=$WS/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_SHOP.md
CRS1=$WS/dossier/change_requests/cr_1/CR_1_REQUEST_WEB_SHOP.md
check "web_shop's CR_0 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRS" --check
check "web_shop's CR_0 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRS" "$W" "$TMP/carry_shop"
check "web_shop's CR_1 lines are numbered" "0 unnumbered, 0 other problems" python3 -I "$T/change_request/number_lines.py" "$CRS1" --check
check "web_shop's CR_1 checks clean" " 0 problems" python3 -I "$T/change_request/check_cr.py" "$CRS1" "$W" "$TMP/carry_shop1"
cr0_copy "$TMP/shop_release0" web_shop
WS0=$TMP/shop_release0/web_shop
check "web_shop's CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$WS0/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_SHOP.md" "$W/pgc-ri2-transformation"
check "web_shop's release 0 builds from CR_0: only a recorded customer, who holds a wallet, may order, and its run cases pass" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$WS0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/shop_releases"
SR0=$TMP/shop_releases/$(ls "$TMP/shop_releases" | head -1)
check "web_shop's release 1 builds on release 0 from CR_1, which signs a wallet holder in through web_contacts and gives them their own orders, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$WS" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/shop_releases" \
  --change "$WS/dossier/CR_1_DIFF_WEB_SHOP.md" --predecessor "$SR0"
# the scenario lets an hour pass, so time expires two unpaid orders
check "the shop's scenario runs every operation, and an hour expires each unpaid order" "every operation exercised" \
  "$X/run-scenario" "$INTO/snapshots/local_unsigned.0/web_shop/releases/1/behavior" "$WS/verification/SCENARIO_WEB_SHOP.json" \
  --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL

}

stream_federation() {
section "the conformance federation"
# the pair composes under one manifest: release 1 of each, two authorities, and the two services
# each may ask of the other. The manifest feeds run, deliver and serve an asker
F=$C/conformance
FM=$INTO/snapshots/federations/conformance/releases/6/manifest
FM1=$INTO/snapshots/federations/conformance/releases/1/manifest
WC1=$INTO/snapshots/local_unsigned.0/web_contacts/releases/6/behavior
WW1=$INTO/snapshots/local_unsigned.0/web_wallet/releases/3/behavior
WS1=$INTO/snapshots/local_unsigned.0/web_shop/releases/1/behavior
MC1=$INTO/snapshots/local_unsigned.0/web_mail_client/releases/3/binding
check "the federation's ledger checks clean" "ledger: 4 of 4 questions answered" \
  python3 -I "$T/ledger/check_ledger.py" check "$W/pgc-ri2-transformation/catalogs/FEDERATION_LEDGER_TEMPLATE.md" \
  "$F/dossier/CR_6_FULL_FEDERATION_LEDGER_CONFORMANCE.md" "$F/dossier/FEDERATION_DECISIONS_CONFORMANCE.md"
check "manifest version 0 seals on release 1 of both members, version 1 with web_contacts' release 2, version 2 with web_mail_client's release 2, version 3 with web_contacts' release 3 and web_wallet's release 0, version 4 with web_contacts' release 4 and web_wallet's release 1, version 5 with web_contacts' release 5, web_mail_client's release 3 and web_wallet's release 2, and version 6 with web_contacts' release 6, web_wallet's release 3 and web_shop's release 1, under four authorities, so it is a federation (SF-14)" "under 4 authorities, so it is a federation" \
  python3 -I "$T/build.py" federation "$F" --workspace "$W" --into "$INTO"
GEN=$(python3 -I -c 'import json,sys; print(next(n["identity"] for n in json.load(open(sys.argv[1])) if n["name"] == "local_unsigned.0:binding"))' "$INTO/snapshots/names.json")
check "construction refuses each planted federation defect (F1, F5 to F8)" "cases, 0 failed" \
  python3 -I "$T/tests/change_cases.py" "$W/pgc-ri2-construction/target/release/construct" "$F/registry" "$INTO/snapshots" "$GEN" "$F/verification/defects/FEDERATION_DEFECTS.json"
check "run refuses a release the manifest does not pin" "pins no member whose seal is" \
  bash -c "$X/run $SNAP contacts.verify --caller 'member domain' --data $TMP/federation_refused --evidence $INTO/evidence --fuel $FUEL --federation $FM current_email=x 2>&1; true"
# one registration across the pair: the request, the ask for the address, the send on the stand-in
# mail server, and the reply that completes the registration. Then serve takes both members and the manifest
federation_probe() {
  local d=$TMP/federation pid spid port=7994 code
  mkdir -p "$d/data/platform/secrets"
  cp "$INTO"/data/platform/secrets/web_contacts.secret "$d/data/platform/secrets/"
  [ -f "$INTO/data/platform/secrets/web_mail_client.secret" ] && cp "$INTO/data/platform/secrets/web_mail_client.secret" "$d/data/platform/secrets/"
  [ -f "$INTO/data/platform/secrets/web_wallet.secret" ] && cp "$INTO/data/platform/secrets/web_wallet.secret" "$d/data/platform/secrets/"
  printf '%s\n' '{"inbox": []}' > "$d/mailbox.json"
  "$X/stand-in" "$d/mailbox.json" --secrets "$d/data/web_mail_client/mailbox.secrets" > "$d/stand-in.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do [ -s "$d/data/web_mail_client/mailbox.secrets" ] && break; sleep 0.1; done
  python3 -I "$T/evidence/run_federation_scenario.py" "$FM" "$F/verification/SCENARIO_CONFORMANCE.json" --store "$INTO/snapshots" \
    --data "$d/data" --evidence "$INTO/evidence" --fuel $FUEL --workspace "$W" --token "$INTO/data/platform/operator.token" 2>&1
  code=$?
  kill $pid
  [ $code -eq 0 ] || return $code
  "$X/serve" "$WC1" "$MC1" --data "$d/data" --evidence "$INTO/evidence" --fuel $FUEL --port $port --federation "$FM" > "$d/serve.log" 2>&1 &
  spid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "http://127.0.0.1:$port/" && break; sleep 0.1; done
  local n=0
  grep -q "asking under the federation manifest" "$d/serve.log" && n=$((n + 1))
  # a person who claims a domain's name gains no member's permission (SF-11)
  curl -s -X POST "http://127.0.0.1:$port/signin" --data-urlencode name=web_contacts | grep -q "names a domain" && n=$((n + 1))
  curl -s -H "Cookie: who=web_mail_client" "http://127.0.0.1:$port/domain?ns=web_mail_client" | grep -q "names a domain" && n=$((n + 1))
  kill $spid
  [ $n = 3 ] && echo "serve takes both members, asks under the manifest, and refuses a person who claims a domain's name"
}
check "web_mail_client asks web_contacts for the address under the manifest, and the notice's reply completes the registration (SF-11)" \
  "^serve takes both members" federation_probe
# the recovery and privacy cases, each on a store of its own; SF-10 starts from release 0's scenario store
# SF-08 and SF-09 start on manifest version 1 and upgrade to the head manifest. SF-20 accepts KYC, and
# web_wallet enrolls the person, opens their three wallets, and the wallet notice makes them a wallet
# holder. SF-21 rejects KYC, and nothing opens. SF-22 forgets a wallet holder at both members
check "the members' recovery, privacy and enrollment cases hold, and each open case says why (SF-01 to SF-22)" "cases, 0 failed" \
  python3 -I "$T/evidence/run_federation_cases.py" "$FM" "$F/verification/CASES_CONFORMANCE.json" --store "$INTO/snapshots" \
  --work "$TMP/federation_cases" --evidence "$INTO/evidence" --fuel $FUEL --workspace "$W" --token "$INTO/data/platform/operator.token" \
  --secrets "$INTO/data/platform/secrets" --seed "$INTO/data" --earlier "$FM1"
# the link: each member in a serve process of its own, with its own store and link key, over HTTP.
# SF-01 to SF-04 hold as on one platform, and each member refuses a forged post (SF-13, SF-18)
check "the pair runs as two serve processes over the link: SF-01 to SF-04 hold as on one platform, and each member refuses a forged post (SF-13, SF-18)" "cases, 0 failed" \
  python3 -I "$T/evidence/run_federation_link.py" "$FM" "$F/verification/CASES_CONFORMANCE.json" --store "$INTO/snapshots" \
  --work "$TMP/federation_link" --evidence "$INTO/evidence" --fuel $FUEL --workspace "$W" --token "$INTO/data/platform/operator.token" \
  --secrets "$INTO/data/platform/secrets" --port 7980
# one serve process runs all four members under the manifest: it relays and delivers between
# requests (D139), and a person who signed in once sees their own wallets under web_contacts'
# reference for them, which is all web_wallet learns (D138). The same sign-in lets a wallet holder
# join web_shop and reach their own orders, and nobody else's (D147)
front_door() {
  local d=$TMP/front_door port=7995 n=0 pid sp
  local U=http://127.0.0.1:$port P="Cookie: who=fakepeachy%40gmail.com" Q="Cookie: who=centristuprising%40gmail.com" A="Cookie: who=contacts%20administrator" O="Cookie: who=wallet%20operator" K="Cookie: who=shopkeeper" H="Cookie: who=warehouse"
  mkdir -p "$d/data/platform/secrets"
  cp "$INTO"/data/platform/secrets/*.secret "$d/data/platform/secrets/"
  printf '%s\n' '{"inbox": []}' > "$d/mailbox.json"
  "$X/stand-in" "$d/mailbox.json" --secrets "$d/data/web_mail_client/mailbox.secrets" > "$d/stand-in.log" 2>&1 &
  sp=$!
  for _ in $(seq 1 50); do [ -s "$d/data/web_mail_client/mailbox.secrets" ] && break; sleep 0.1; done
  for r in "$WC1" "$MC1" "$WW1" "$WS1"; do "$X/activate" "$r" --data "$d/data" > /dev/null 2>&1; done
  "$X/serve" "$WC1" "$MC1" "$WW1" "$WS1" --data "$d/data" --evidence "$INTO/evidence" --fuel $FUEL --port $port --federation "$FM" > "$d/serve.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "$U/" && break; sleep 0.1; done
  txt() { sed 's/<[^>]*>/ /g' | tr -s ' \n' ' '; }
  curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=fakepeachy@gmail.com --data-urlencode in.web_wallet=true | txt | grep -q "Thank you for registering" && n=$((n + 1)) && echo "a person registers through the one server"
  curl -s -H "$Q" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=centristuprising@gmail.com --data-urlencode in.web_wallet=true > /dev/null
  for _ in $(seq 1 100); do [ "$(grep -c 'DBWF_COMPLETE_REGISTRATION: registration_completed' "$d/serve.log")" -ge 2 ] && break; sleep 0.2; done
  [ "$(grep -c 'DBWF_COMPLETE_REGISTRATION: registration_completed' "$d/serve.log")" -ge 2 ] && n=$((n + 1)) && echo "the one server relays the notices and completes both registrations"
  curl -s -H "$A" -X POST "$U/op" --data-urlencode operation=contacts.accept_kyc --data-urlencode in.contact=1 \
    --data-urlencode "in.kyc_grounds=passport checked" | txt | grep -q "KYC is accepted" && n=$((n + 1)) && echo "the administrator accepts KYC for the first person"
  for _ in $(seq 1 100); do grep -q usd_wallet_opened "$d/serve.log" && grep -q btc_wallet_opened "$d/serve.log" && grep -q eth_wallet_opened "$d/serve.log" && break; sleep 0.2; done
  grep -q usd_wallet_opened "$d/serve.log" && grep -q btc_wallet_opened "$d/serve.log" && grep -q eth_wallet_opened "$d/serve.log" && n=$((n + 1)) && echo "web_wallet enrolls the person and opens three wallets"
  local mine
  mine=$(curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=wallet.my_wallets | txt)
  echo "$mine" | grep -q "Records 3" && echo "$mine" | grep -q ETH && echo "$mine" | grep -q BTC && echo "$mine" | grep -q USD && n=$((n + 1)) && echo "the person sees their own three wallets"
  curl -s -H "$Q" -X POST "$U/op" --data-urlencode operation=wallet.my_wallets | txt | grep -q "Not authorized" && n=$((n + 1)) && echo "a person with no wallet is refused"
  curl -s -H "$P" "$U/domain?ns=web_wallet" | txt | grep -q "My wallets" && n=$((n + 1)) && echo "web_wallet's page offers the person My wallets"
  curl -s -H "$O" -X POST "$U/op" --data-urlencode operation=wallet.list | txt | grep -q "Records 3" && n=$((n + 1)) && echo "the wallet operator sees every wallet"
  grep -rq fakepeachy "$d/data/web_wallet" || { n=$((n + 1)); echo "web_wallet's store holds no email address"; }
  ask() { local who=$1 op=$2; shift 2; curl -s -H "$who" -X POST "$U/op" --data-urlencode "operation=$op" "$@" | txt; }
  for _ in $(seq 1 100); do grep -q 'DBWF_COMPLETE_WALLET_NOTICE: wallet_notice_sent' "$d/serve.log" && break; sleep 0.2; done
  ask "$K" shop.add_item --data-urlencode in.title=Teapot --data-urlencode in.price=2400 | grep -q "The item is listed" &&
    ask "$K" shop.add_unit --data-urlencode in.item=1 --data-urlencode in.barcode=T-001 | grep -q "The unit is on the shelf" && n=$((n + 1)) && echo "the shopkeeper lists an item and shelves a unit"
  ask "$P" shop.join_shop | grep -q "Welcome to the shop" && n=$((n + 1)) && echo "a wallet holder joins the shop"
  ask "$Q" shop.join_shop | grep -q "Only a person who holds a wallet may join" && n=$((n + 1)) && echo "a person with no wallet cannot join the shop"
  ask "$P" shop.place_order --data-urlencode in.unit=1 | grep -q "The unit is ordered for you" &&
    ask "$P" shop.pay_order --data-urlencode in.order=1 | grep -q "The order is paid" &&
    ask "$H" shop.pick_order --data-urlencode in.order=1 | grep -q "The order is picked" && n=$((n + 1)) && echo "the person orders and pays, and the warehouse picks"
  for _ in $(seq 1 50); do ask "$P" shop.my_orders | grep -q shipped && break; sleep 0.2; done
  ask "$P" shop.my_orders | grep -q shipped && n=$((n + 1)) && echo "the shop ships the order, and the person sees it in My orders"
  grep -rq fakepeachy "$d/data/web_shop" || { n=$((n + 1)); echo "web_shop's store holds no email address"; }
  kill $pid $sp
  echo "front door: $n of 15"
}
check "one server runs the four members, and a person who signed in once sees only their own wallets and orders, under web_contacts' reference for them (D138, D139, D147)" "^front door: 15 of 15$" front_door

}

stream_web() {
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
  curl -s -D - -o /dev/null "$U/signin" --data-urlencode "name=centristuprising@gmail.com" --data-urlencode "next=/$C" |
    grep -q "^Location: /$C" && n=$((n + 1)) && echo "sign-in returns to the selected domain"
  curl -s -H "$P" "$U/$C" | grep -q ">Register<" && n=$((n + 1)) && echo "a person's page offers Register"
  curl -s -H "$P" "$U/$C" | grep -q ">List<" || { n=$((n + 1)); echo "a person's page offers no List"; }
  curl -s -H "$P" "$U/op?name=contacts.register" | grep -q '<select name="in.web_wallet"><option value="false" selected>No' && n=$((n + 1)) && echo "the web wallet entry is a Yes/No choice set to No"
  # a person who wants a wallet has a Gmail mailbox, which can receive the notices (the cast's rule)
  local result=$d/result.html
  curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=centristuprising@gmail.com --data-urlencode in.web_wallet=true > "$result"
  grep -q "Thank you for registering. We will send another email after a wallet is set up." "$result" && n=$((n + 1)) && echo "the form registers Bachi, with the wallet message"
  grep -q 'Execution record' "$result" && ! grep -q 'name="in.first_name"' "$result" &&
    n=$((n + 1)) && echo "success shows the receipt without repeating the registration form"
  curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=centristuprising@gmail.com --data-urlencode in.web_wallet=true > "$result"
  grep -q 'value="Bachi"' "$result" && grep -q 'value="true" selected' "$result" &&
    n=$((n + 1)) && echo "a duplicate registration keeps the entries for correction"
  curl -s -H "$A" "$U/view?domain=web_contacts&file=contacts" | grep -q "centristuprising@gmail.com" && n=$((n + 1)) && echo "the administrator's view holds Bachi"
  curl -s -H "$A" "$U/$C" | grep -q ">Register<" || { n=$((n + 1)); echo "the administrator's page offers no Register"; }
  curl -s -H "$P" "$U/view?domain=web_contacts&file=contacts" | grep -q "may not read this view" && n=$((n + 1)) && echo "a person may not read the view"
  curl -s -H "$A" "$U/view?domain=web_contacts&file=contacts" --data-urlencode q=absent > "$result"
  grep -q '0 of 1' "$result" && ! grep -q 'centristuprising@gmail.com' "$result" &&
    n=$((n + 1)) && echo "search counts the records and omits unmatched rows"
  curl -s -H "$P" "$U/view?domain=web_contacts&file=contacts" --data-urlencode q=Bachi |
    grep -q "may not read this view" && n=$((n + 1)) && echo "search requires the same standing as the view"
  kill $pid
  echo "web: $n of 15"
}
check "a person registers through the pages, and only the administrator reads the contacts database" "^web: 15 of 15$" web_probe

}

stream_release() {
section "the release test: TEST_CR_1 and TEST_CR_2 on a copy of web_contacts"
RT=$TMP/release_test
mkdir -p "$RT"
cp -R "$C0" "$RT/"
rm -rf "$RT/web_contacts/dossier/change_requests/cr_1"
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

}

section_end
spawn contacts stream_contacts
spawn mail stream_mail
spawn wallet stream_wallet
spawn shop stream_shop
join_streams contacts mail wallet shop
spawn federation stream_federation
spawn web stream_web
spawn release stream_release
join_streams federation web release
SECT="" LAST=$SECONDS

section "what people write"
# the sealed identities join the committed files, so a second clean run must seal the same ones
python3 -I -c 'import json,sys; print("\n".join(f"{n["name"]} {n["identity"]}" for n in sorted(json.load(open(sys.argv[1])), key=lambda n: n["name"])))' \
  "$INTO/snapshots/names.json" > "$D/verification/IDENTITIES.txt"
# from a clean start any rewritten file fails; from uncommitted changes the run lists what to commit
regenerated() {
  local s
  s=$(git -C "$C" status --porcelain | sed 's|^|pgc-ri2-conformance: |'; git -C "$W/pgc-ri2-platforms" status --porcelain | sed 's|^|pgc-ri2-platforms: |')
  if [ -z "$s" ]; then echo unchanged; return 0; fi
  if [ -z "$STARTED_DIRTY" ]; then echo "$s"; return 1; fi
  printf '%s\n' "$s" > "$TMP/to_commit.txt"
  echo "to commit: $(printf '%s\n' "$s" | wc -l | tr -d ' ') files the run regenerated from uncommitted changes"
}
check "every regenerated file equals its committed bytes, or the run started on uncommitted changes and lists them" "^(unchanged|to commit: .*)$" regenerated

section "the measures"
check "every planted defect is refused and every removed rule noticed" "^escapes: 0 unplanned" \
  python3 -I "$T/tests/measures.py" "$W/pgc-ri2-transformation/catalogs/COHERENCE_LAWS.md" "$TMP/out" \
  --run-cases "$D/verification/RUN_CASES_WEB_CONTACTS.json" \
  --defects "$D/verification/defects/BUILD_DEFECTS.json" "$C/conformance/verification/defects/FEDERATION_DEFECTS.json"
sed 's/^/      /' "$TMP/out/$STREAM-$NCHK.txt"

section_end
printf '\n%s checks: %s executed, %s passed, %s failed, %s blocked, in %ss. Scratch folder: %s\n' $((PASS + FAIL + BLOCKED)) $((PASS + FAIL)) $PASS $FAIL $BLOCKED $((SECONDS - START)) "$TMP"
if [ $MODE = clean ]; then
  printf 'The earlier snapshots/, evidence/ and data/ are in %s/retired. The scenario'"'"'s records are in %s/data/web_contacts.\n' "$TMP" "$W"
fi
if [ -s "$TMP/to_commit.txt" ]; then
  printf 'The run started on uncommitted changes, and regenerated %s files from them. Commit them with your changes;\n' "$(wc -l < "$TMP/to_commit.txt" | tr -d ' ')"
  printf 'the next run starts clean, and proves every regenerated file equals its committed bytes. The list: %s/to_commit.txt\n' "$TMP"
fi
if [ $FAIL -gt 0 ]; then
  printf 'failed:\n'
  printf '  %s\n' "${FAILED[@]}"
  exit 1
fi
