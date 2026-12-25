#!/usr/bin/env bash
# Build RI-2 from what people write, and run every conformance case.
#
#   bash pgc-ri2-conformance/conform.sh           build into a scratch folder; the workspace stays as it is
#   bash pgc-ri2-conformance/conform.sh --clean   move the workspace's snapshots/, evidence/ and data/ aside,
#                                                 then build them fresh in the workspace
#   add --verbose to either                       print a line for every check, not one for each section
#   add --serial to either                        run the streams one after another, to read a failure in order
#
# After the platforms, the five members build at once, each in a stream of its own. Then the
# federation, web_contacts' planted build defects, the web interface and the release test run at
# once. Last come the regenerated files and the measures. Each stream prints its lines whole, in a
# fixed order. One run holds the workspace at a time: a second run refuses to start.
#
# The suite covers every member of the web federation, and web_fun on its own. Each change is a
# parent, one child contract per workflow and their translation
# (pgc-ri2-transformation/catalogs/CR_AUTHORING_GUIDELINES.md).
#
# The script builds and tests the three machine workspaces and seals both platforms' genesis. Then
# it checks web_contacts' contracts: they read clean, every name survives edits to them, and the
# check report finds no problem. It builds release 0 from a copy of the dossier that holds CR_0
# alone (pgc-ri2-transformation/tools/build.py), then each later release on the one before it, one
# per change request. Each later release must equal a build from scratch.
# Then it runs the checks the build leaves out: the planted build defects, the refusals of a stale
# projection and of a missing, wrong or outdated approval, the state cases (SW) and the scenario.
# web_mail_client, web_wallet, web_shop and web_fun check and build the same way.
#
# The web federation then seals its manifest versions on those releases, and runs its planted
# defects, its recovery, privacy, enrollment and forgetting cases (SF), the same cases over the
# link, and one server that runs the four members.
#
# - The default mode writes snapshots, records and data to a scratch folder.
# - --clean moves the workspace's snapshots/, evidence/ and data/ into the scratch folder, and builds
#   them fresh in the workspace. The scenario's records stay in data/web_contacts/ for people to
#   read, with contacts.json, the contacts view.
#
# In both modes every regenerated file must equal its committed bytes. A run that starts on a clean
# workspace proves it: any file the run rewrites fails the check. A run that starts on uncommitted
# changes cannot prove it, since the build regenerates from those changes. That run passes the
# check, and ends by naming the files to commit with them.
#
# The script reports executed, failed and blocked checks, and the measures: law coverage, defect
# detection, mutation detection and unplanned escapes. A check passes when its command exits 0 and
# prints the line the check expects. A failed check prints its command, what it wanted and its whole
# output, and the run goes on. The scratch folder keeps checks.log, one line per check, and out/,
# each check's output. The script exits 1 when any check fails.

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
# one run at a time: every run rebuilds the machines, and a run with --clean rewrites the
# workspace's snapshots/, evidence/ and data/, so a second run would break the first. The run holds
# a lock folder that names its process, and a lock whose process has ended is taken over
RUN_LOCK=${TMPDIR:-/tmp}/pgc-ri2-conform.lock
if ! mkdir "$RUN_LOCK" 2>/dev/null; then
  held=$(cat "$RUN_LOCK/pid" 2>/dev/null)
  if [ -n "$held" ] && kill -0 "$held" 2>/dev/null; then
    echo "another conform.sh runs as process $held; wait for it to end, or stop it" >&2
    exit 2
  fi
  rm -rf "$RUN_LOCK"
  mkdir "$RUN_LOCK" || { echo "cannot take the run lock $RUN_LOCK" >&2; exit 2; }
fi
echo $$ > "$RUN_LOCK/pid"
trap 'rm -rf "$RUN_LOCK"' EXIT
C=$W/pgc-ri2-conformance
T=$W/pgc-ri2-transformation/tools
X=$W/pgc-ri2-execution/target/release
PL=$W/pgc-ri2-platforms/platforms/local_unsigned
D=$C/web_contacts
CR=$D/dossier/change_requests/cr_0/CR_0_PARENT_WEB_CONTACTS.md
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

# a stand-in mail server that carries sign-in links, and writes each letter it sent to <dir>/signin_sent.json
signin_door() {
  local dir=$1
  mkdir -p "$dir"
  printf '%s\n' '{"inbox": []}' > "$dir/signin.json"
  "$X/stand-in" "$dir/signin.json" --secrets "$dir/signin.secrets" --sent "$dir/signin_sent.json" > "$dir/signin.log" 2>&1 &
  DOOR=$!
  for _ in $(seq 1 50); do [ -s "$dir/signin.secrets" ] && [ -f "$dir/signin_sent.json" ] && break; sleep 0.1; done
}
# sign a person in by link, as a browser does: ask the server at <url> for a link, take the newest
# link the door sent to <address>, open it, and give back the cookie of the session it starts
signin() {
  local u=$1 sent=$2 who=$3 before link='' cookie
  before=$(python3 -I -c 'import json,sys; print(len(json.load(open(sys.argv[1]))))' "$sent")
  curl -s -X POST "$u/signin" --data-urlencode "name=$who" --data-urlencode next=/ > /dev/null
  for _ in $(seq 1 50); do
    link=$(python3 -I -c 'import json,sys
l = json.load(open(sys.argv[1]))
new = [x for x in l[int(sys.argv[3]):] if sys.argv[2] in x["to"] and x["subject"] == "Your sign-in link"]
print(next((w for w in new[-1]["text"].split() if w.startswith("http://")), "") if new else "")' "$sent" "$who" "$before" 2>/dev/null)
    [ -n "$link" ] && break
    sleep 0.1
  done
  cookie=$(curl -s -D - -o /dev/null "$link" | tr -d '\r' | sed -n 's/^Set-Cookie: \(session=[0-9a-f]*\).*/\1/p')
  printf 'Cookie: %s' "$cookie"
}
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
# the machines are built, so no build the streams start rebuilds them while another stream runs one
export PGC_MACHINES_BUILT=1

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
# release
cr_copy() {
  local into=$1 dom=$2 keep=$3 up k
  up=$(printf '%s' "$2" | tr a-z A-Z)
  mkdir -p "$into"
  cp -R "$C/$dom" "$into/"
  rm -rf "$into/$dom"/implementation/*/target
  for k in 1 2 3 4 5 6 7 8 9; do
    [ $k -gt $keep ] && rm -rf "$into/$dom/dossier/change_requests/cr_$k" "$into/$dom"/dossier/CR_${k}_*
  done
  rm -rf "$into/$dom/registry" "$into/$dom/construction_proposals"
  mkdir -p "$into/$dom/registry" "$into/$dom/construction_proposals"
  sed -i.bak "/^  - cr: $((keep + 1))\$/,\$d" "$into/$dom/dossier/MANIFEST_$up.yaml"
  rm -f "$into/$dom/dossier/MANIFEST_$up.yaml.bak"
}

# the streams: after the platforms, the five members build at once; then the federation, the web
# interface and the release test run at once. Each stream keeps its own counts, log and outputs, and
# the script prints each stream's lines whole, in a fixed order. --serial runs them one after another
run_stream() {
  local name=$1
  shift
  (
    STREAM=$name
    LOG=$TMP/log.$name
    PASS=0 FAIL=0 BLOCKED=0 NCHK=0 SECT=""
    LAST=$SECONDS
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
# a script's background jobs ignore Ctrl-C, so the script stops every stream and its children itself
stop_tree() {
  local c
  kill -STOP "$1" 2>/dev/null
  for c in $(pgrep -P "$1"); do stop_tree "$c"; done
  kill -KILL "$1" 2>/dev/null
}
stop_streams() {
  trap - INT TERM
  local c
  for c in $(pgrep -P $$); do stop_tree "$c"; done
  printf '\nstopped: every stream and its children. Scratch folder: %s\n' "$TMP"
  exit 130
}
trap stop_streams INT TERM
join_streams() {
  local name p f b line
  wait
  for name in "$@"; do
    cat "$TMP/stream.$name"
    [ -f "$TMP/log.$name" ] && cat "$TMP/log.$name" >> "$LOG"
    read -r p f b < "$TMP/count.$name"
    PASS=$((PASS + p)) FAIL=$((FAIL + f)) BLOCKED=$((BLOCKED + b))
    while IFS= read -r line; do [ -n "$line" ] && FAILED+=("$line"); done < "$TMP/failed.$name"
  done
  LAST=$SECONDS
}

# the paths more than one stream reads
SNAP=$INTO/snapshots/local_unsigned.0/web_contacts/releases/0/binding
MD=$C/web_mail_client
WD=$C/web_wallet
SD=$C/web_shop
FD=$C/web_fun
F=$C/web

stream_contacts() {
section "web_contacts"
check "CR_0's contracts read clean: every clause carries a permanent name" "clauses in 7 contracts" \
  python3 -I "$T/change_request/contract.py" "$CR"
check "every name survives a new note, heading, message and refusal; a missing or doubled name is refused" "contract cases: 7 run, 0 failed" \
  python3 -I "$T/tests/contract_cases.py" "$D" register_contact rule.valid_names
check "CR_0 checks clean: every clause feeds an element, and every case runs as its rules say" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR" "$W" "$TMP/carry"
CR1=$D/dossier/change_requests/cr_1/CR_1_PARENT_WEB_CONTACTS.md
check "CR_1, the mail path, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR1" "$W" "$TMP/carry1"
cr_copy "$TMP/contacts_release0" web_contacts 0
DC0=$TMP/contacts_release0/web_contacts
check "CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$DC0/dossier/change_requests/cr_0/CR_0_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 0 builds from CR_0: its run cases pass, and its derivation matches" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$DC0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases"
R0=$TMP/releases/$(ls "$TMP/releases" | head -1)
cr_copy "$TMP/contacts_release1" web_contacts 1
DC1=$TMP/contacts_release1/web_contacts
check "CR_1 projects in a copy of the dossier that holds CR_0 and CR_1 alone" "change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$DC1/dossier/change_requests/cr_1/CR_1_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 1 builds on release 0 from CR_1, the mail path, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$DC1" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases1" \
  --change "$DC1/dossier/CR_1_DIFF_WEB_CONTACTS.md" --predecessor "$R0"
R1=$TMP/releases1/$(ls "$TMP/releases1" | head -1)
CR2=$D/dossier/change_requests/cr_2/CR_2_PARENT_WEB_CONTACTS.md
check "CR_2, the wallet path, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR2" "$W" "$TMP/carry2"
cr_copy "$TMP/contacts_release2" web_contacts 2
DC2=$TMP/contacts_release2/web_contacts
check "CR_2 projects in a copy of the dossier that holds CR_0 to CR_2 alone" "change request 2" \
  python3 -I "$T/change_request/package_to_ledger.py" "$DC2/dossier/change_requests/cr_2/CR_2_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 2 builds on release 1 from CR_2, the wallet path, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$DC2" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases2" \
  --change "$DC2/dossier/CR_2_DIFF_WEB_CONTACTS.md" --predecessor "$R1"
R2=$TMP/releases2/$(ls "$TMP/releases2" | head -1)
CR3=$D/dossier/change_requests/cr_3/CR_3_PARENT_WEB_CONTACTS.md
check "CR_3, the shop path, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR3" "$W" "$TMP/carry3"
cr_copy "$TMP/contacts_release3" web_contacts 3
DC3=$TMP/contacts_release3/web_contacts
check "CR_3 projects in a copy of the dossier that holds CR_0 to CR_3 alone" "change request 3" \
  python3 -I "$T/change_request/package_to_ledger.py" "$DC3/dossier/change_requests/cr_3/CR_3_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 3 builds on release 2 from CR_3, the shop path, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$DC3" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases3" \
  --change "$DC3/dossier/CR_3_DIFF_WEB_CONTACTS.md" --predecessor "$R2"
R3=$TMP/releases3/$(ls "$TMP/releases3" | head -1)
CR4=$D/dossier/change_requests/cr_4/CR_4_PARENT_WEB_CONTACTS.md
check "CR_4, the contacts administrator as a role, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR4" "$W" "$TMP/carry4"
cr_copy "$TMP/contacts_release4" web_contacts 4
DC4=$TMP/contacts_release4/web_contacts
check "CR_4 projects in a copy of the dossier that holds CR_0 to CR_4 alone" "change request 4" \
  python3 -I "$T/change_request/package_to_ledger.py" "$DC4/dossier/change_requests/cr_4/CR_4_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 4 builds on release 3 from CR_4: a person acts as the contacts administrator only while they hold the role" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$DC4" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases4" \
  --change "$DC4/dossier/CR_4_DIFF_WEB_CONTACTS.md" --predecessor "$R3"
R4=$TMP/releases4/$(ls "$TMP/releases4" | head -1)
CR5=$D/dossier/change_requests/cr_5/CR_5_PARENT_WEB_CONTACTS.md
check "CR_5, contacts found by email, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR5" "$W" "$TMP/carry5"
cr_copy "$TMP/contacts_release5" web_contacts 5
DC5=$TMP/contacts_release5/web_contacts
check "CR_5 projects in a copy of the dossier that holds CR_0 to CR_5 alone" "change request 5" \
  python3 -I "$T/change_request/package_to_ledger.py" "$DC5/dossier/change_requests/cr_5/CR_5_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation"
check "release 5 builds on release 4 from CR_5: a workflow finds its contact by the current email" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$DC5" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases5" \
  --change "$DC5/dossier/CR_5_DIFF_WEB_CONTACTS.md" --predecessor "$R4"
R5=$TMP/releases5/$(ls "$TMP/releases5" | head -1)
CR6=$D/dossier/change_requests/cr_6/CR_6_PARENT_WEB_CONTACTS.md
check "CR_6, forgetting a person at every member, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR6" "$W" "$TMP/carry6"
check "release 6 builds on release 5 from CR_6: web_contacts asks each bound member to forget the person, and waits for every answer" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$D" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases6" \
  --change "$D/dossier/CR_6_DIFF_WEB_CONTACTS.md" --predecessor "$R5"
# a copy of the domain, with one edit, built into its own scratch store
copy_build() {
  local c=$TMP/copies/$1; mkdir -p "$c"; cp -R "$DC0" "$c/"
  rm -rf "$c"/web_contacts/implementation/*/target
  local cr0=$c/web_contacts/dossier/change_requests/cr_0 m=$c/web_contacts/dossier/MANIFEST_WEB_CONTACTS.yaml
  case $1 in
    stale) sed -i.bak 's/refuses_with: Please check your name\./refuses_with: Check the name./' "$cr0/CR_0_TRANSLATION_WEB_CONTACTS.yaml" ;;
    missing) sed -i.bak '/approval:/,/package:/d' "$m" ;;
    signer) sed -i.bak 's/by: the web_contacts domain owner/by: the contacts administrator/' "$m" ;;
    changed) sed -i.bak 's/“Please check your name\.”/“Check the name.”/' "$cr0/CR_0_REGISTER_CONTACT.md"
             sed -i.bak 's/refuses_with: Please check your name\./refuses_with: Check the name./' "$cr0/CR_0_TRANSLATION_WEB_CONTACTS.yaml"
             python3 -I "$T/change_request/package_to_ledger.py" "$cr0/CR_0_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" > /dev/null ;;
  esac
  python3 -I "$T/build.py" domain "$c/web_contacts" --platform "$PL" --workspace "$W" --into "$c/into" 2>&1; true
}
check "the build refuses a ledger the contracts no longer project" "differs from what change_requests/cr_0/CR_0_PARENT_WEB_CONTACTS.md projects" copy_build stale
check "the build refuses a change the owner has not approved" "change request 0 carries no approval" copy_build missing
check "the build refuses an approval by someone other than the ledger's owner" "is approved by the contacts administrator" copy_build signer
check "the build refuses a change whose contracts changed after the owner approved them" "the owner approved package" copy_build changed
SNAP=$INTO/snapshots/local_unsigned.0/web_contacts/releases/0/binding
check "the state cases pass on release 0 (SW)" "cases run, 0 failed" "$X/run-state-cases" "$SNAP" "$D/verification/STATE_CASES_WEB_CONTACTS.json" --evidence "$INTO/evidence" --fuel $FUEL
check "the scenario runs every operation of release 0" "every operation exercised" "$X/run-scenario" "$SNAP" "$D/verification/SCENARIO_WEB_CONTACTS.json" --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL

}

stream_mail() {
section "web_mail_client"
MD=$C/web_mail_client
CRM=$MD/dossier/change_requests/cr_0/CR_0_PARENT_WEB_MAIL_CLIENT.md
check "web_mail_client's CR_0 contracts read clean: every clause carries a permanent name" "clauses in 6 contracts" \
  python3 -I "$T/change_request/contract.py" "$CRM"
check "every web_mail_client name survives a new note, heading, message and refusal" "contract cases: 7 run, 0 failed" \
  python3 -I "$T/tests/contract_cases.py" "$MD" mark_message rule.valid_mark
check "web_mail_client's CR_0 checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CRM" "$W" "$TMP/carry_mail"
CR1M=$MD/dossier/change_requests/cr_1/CR_1_PARENT_WEB_MAIL_CLIENT.md
check "web_mail_client's CR_1, the notice's words, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR1M" "$W" "$TMP/carry_mail1"
cr_copy "$TMP/mail_release0" web_mail_client 0
MC0=$TMP/mail_release0/web_mail_client
check "web_mail_client's CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MC0/dossier/change_requests/cr_0/CR_0_PARENT_WEB_MAIL_CLIENT.md" "$W/pgc-ri2-transformation"
check "web_mail_client's release 0 builds from CR_0: its run cases pass on the stand-in mail server, and only web_contacts asks for a notice" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$MC0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases"
MR0=$TMP/mail_releases/$(ls "$TMP/mail_releases" | head -1)
cr_copy "$TMP/mail_release1" web_mail_client 1
MC1C=$TMP/mail_release1/web_mail_client
check "web_mail_client's CR_1 projects in a copy of the dossier that holds CR_0 and CR_1 alone" "change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$MC1C/dossier/change_requests/cr_1/CR_1_PARENT_WEB_MAIL_CLIENT.md" "$W/pgc-ri2-transformation"
check "web_mail_client's release 1 builds on release 0 from CR_1, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$MC1C" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases1" \
  --change "$MC1C/dossier/CR_1_DIFF_WEB_MAIL_CLIENT.md" --predecessor "$MR0"
MR1=$TMP/mail_releases1/$(ls "$TMP/mail_releases1" | head -1)
CR2M=$MD/dossier/change_requests/cr_2/CR_2_PARENT_WEB_MAIL_CLIENT.md
check "web_mail_client's CR_2, the mailbox owner as a role, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR2M" "$W" "$TMP/carry_mail2"
check "web_mail_client's release 2 builds on release 1 from CR_2: a person reads the mailbox only while they hold the mailbox owner role" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$MD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases2" \
  --change "$MD/dossier/CR_2_DIFF_WEB_MAIL_CLIENT.md" --predecessor "$MR1"

}

stream_wallet() {
section "web_wallet"
WD=$C/web_wallet
CRW=$WD/dossier/change_requests/cr_0/CR_0_PARENT_WEB_WALLET.md
check "web_wallet's CR_0 contracts read clean: every clause carries a permanent name" "clauses in 9 contracts" \
  python3 -I "$T/change_request/contract.py" "$CRW"
check "every web_wallet name survives a new note, heading, message and refusal" "contract cases: 7 run, 0 failed" \
  python3 -I "$T/tests/contract_cases.py" "$WD" open_wallet rule.valid_kind
check "web_wallet's CR_0 checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CRW" "$W" "$TMP/carry_wallet"
CR1W=$WD/dossier/change_requests/cr_1/CR_1_PARENT_WEB_WALLET.md
check "web_wallet's CR_1, the wallet operator as a role, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR1W" "$W" "$TMP/carry_wallet1"
cr_copy "$TMP/wallet_release0" web_wallet 0
WC0=$TMP/wallet_release0/web_wallet
check "web_wallet's CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$WC0/dossier/change_requests/cr_0/CR_0_PARENT_WEB_WALLET.md" "$W/pgc-ri2-transformation"
check "web_wallet's release 0 builds from CR_0: enrollment opens one ETH, one BTC and one USD wallet, a person lists their own, and a forget deletes the user" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$WC0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases"
check "construction refuses a request or event path with no grant, and a grant whose condition its constitution lacks" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $WC0 $PL $W $WC0/verification/defects/BUILD_DEFECTS.json"
check "the build refuses each planted breach of a ledger law in web_wallet's CR_0: subdomains and links" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $WC0 $PL $W $WD/verification/defects/CR_DEFECTS.json"
WR0=$TMP/wallet_releases/$(ls "$TMP/wallet_releases" | head -1)
cr_copy "$TMP/wallet_release1" web_wallet 1
WC1C=$TMP/wallet_release1/web_wallet
check "web_wallet's CR_1 projects in a copy of the dossier that holds CR_0 and CR_1 alone" "change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$WC1C/dossier/change_requests/cr_1/CR_1_PARENT_WEB_WALLET.md" "$W/pgc-ri2-transformation"
check "web_wallet's release 1 builds on release 0 from CR_1: a person acts as the wallet operator only while they hold the role" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$WC1C" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases1" \
  --change "$WC1C/dossier/CR_1_DIFF_WEB_WALLET.md" --predecessor "$WR0"
WR1=$TMP/wallet_releases1/$(ls "$TMP/wallet_releases1" | head -1)
CR2W=$WD/dossier/change_requests/cr_2/CR_2_PARENT_WEB_WALLET.md
check "web_wallet's CR_2, forgetting a user and closing their wallets, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR2W" "$W" "$TMP/carry_wallet2"
check "web_wallet's release 2 builds on release 1 from CR_2: a forgotten user keeps no link to the person, and one run closes their wallets" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$WD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases2" \
  --change "$WD/dossier/CR_2_DIFF_WEB_WALLET.md" --predecessor "$WR1"
# the owner assigns and revokes the role in a store of its own; only the owner may, and only a role
# the domain declares (design 2c §9.3)
WW2=$INTO/snapshots/local_unsigned.0/web_wallet/releases/2/binding
RD=$TMP/wallet_roles
mkdir -p "$RD/platform/secrets" && cp "$INTO/data/platform/secrets/web_wallet.secret" "$RD/platform/secrets/" && "$X/activate" "$WW2" --data "$RD" > /dev/null 2>&1
OWNER=bachipeachy@gmail.com
GOMER=gomer.adams@omnibachi.org
held_run() { "$X/run" "$WW2" wallet.list --caller "$GOMER" --role "wallet operator" --data "$RD" --evidence "$INTO/evidence" --fuel $FUEL; }
check "only web_wallet's owner assigns a role" "Only the owner of web_wallet assigns or revokes its roles" \
  bash -c "'$X/roles' assign '$WW2' --data '$RD' --evidence '$INTO/evidence' --by '$GOMER' '$GOMER' 'wallet operator'; [ \$? -eq 1 ]"
check "the owner assigns only a role web_wallet declares" "web_wallet declares no role shopkeeper" \
  bash -c "'$X/roles' assign '$WW2' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' '$GOMER' shopkeeper; [ \$? -eq 1 ]"
check "a person who holds no role is refused acting in it" "#role: You do not hold the role wallet operator" held_run
check "the owner assigns the role, and the person then lists the wallets as the wallet operator" "wallets_listed \\(accepted\\)" \
  bash -c "'$X/roles' assign '$WW2' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' '$GOMER' 'wallet operator' > /dev/null && '$X/run' '$WW2' wallet.list --caller '$GOMER' --role 'wallet operator' --data '$RD' --evidence '$INTO/evidence' --fuel $FUEL"
check "the owner revokes the role, and the next request is refused" "#role: You do not hold the role wallet operator" \
  bash -c "'$X/roles' revoke '$WW2' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' '$GOMER' 'wallet operator' > /dev/null && '$X/run' '$WW2' wallet.list --caller '$GOMER' --role 'wallet operator' --data '$RD' --evidence '$INTO/evidence' --fuel $FUEL"
check "web_wallet's store keeps each holding under a keyed reference, and no sign-in name" "^keyed$" \
  bash -c "grep -rq gomer '$RD' && echo plain || echo keyed"

}

stream_shop() {
section "web_shop"
SD=$C/web_shop
CRS=$SD/dossier/change_requests/cr_0/CR_0_PARENT_WEB_SHOP.md
check "web_shop's CR_0 contracts read clean: every clause carries a permanent name" "clauses in 10 contracts" \
  python3 -I "$T/change_request/contract.py" "$CRS"
check "every web_shop name survives a new note, heading, message and refusal" "contract cases: 7 run, 0 failed" \
  python3 -I "$T/tests/contract_cases.py" "$SD" place_order rule.not_on_shelf
check "web_shop's CR_0 checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CRS" "$W" "$TMP/carry_shop"
CR1S=$SD/dossier/change_requests/cr_1/CR_1_PARENT_WEB_SHOP.md
check "web_shop's CR_1, the shop's link to web_contacts, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR1S" "$W" "$TMP/carry_shop1"
cr_copy "$TMP/shop_release0" web_shop 0
SC0=$TMP/shop_release0/web_shop
check "web_shop's CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$SC0/dossier/change_requests/cr_0/CR_0_PARENT_WEB_SHOP.md" "$W/pgc-ri2-transformation"
check "web_shop's release 0 builds from CR_0: only a recorded customer, who holds a wallet, may order, and its run cases pass" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$SC0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/shop_releases"
check "construction refuses each planted breach of an event path, a join or a deadline" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $SC0 $PL $W $SD/verification/defects/BUILD_DEFECTS.json"
SR0=$TMP/shop_releases/$(ls "$TMP/shop_releases" | head -1)
cr_copy "$TMP/shop_release1" web_shop 1
SC1=$TMP/shop_release1/web_shop
check "web_shop's CR_1 projects in a copy of the dossier that holds CR_0 and CR_1 alone" "change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$SC1/dossier/change_requests/cr_1/CR_1_PARENT_WEB_SHOP.md" "$W/pgc-ri2-transformation"
check "web_shop's release 1 builds on release 0 from CR_1: a wallet holder joins and owns their orders, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$SC1" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/shop_releases1" \
  --change "$SC1/dossier/CR_1_DIFF_WEB_SHOP.md" --predecessor "$SR0"
SR1=$TMP/shop_releases1/$(ls "$TMP/shop_releases1" | head -1)
CR2S=$SD/dossier/change_requests/cr_2/CR_2_PARENT_WEB_SHOP.md
check "web_shop's CR_2, the shopkeeper and the warehouse as roles kept apart, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR2S" "$W" "$TMP/carry_shop2"
cr_copy "$TMP/shop_release2" web_shop 2
SC2=$TMP/shop_release2/web_shop
check "web_shop's CR_2 projects in a copy of the dossier that holds CR_0 to CR_2 alone" "change request 2" \
  python3 -I "$T/change_request/package_to_ledger.py" "$SC2/dossier/change_requests/cr_2/CR_2_PARENT_WEB_SHOP.md" "$W/pgc-ri2-transformation"
check "web_shop's release 2 builds on release 1 from CR_2: a person acts in a shop role only while they hold it" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$SC2" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/shop_releases2" \
  --change "$SC2/dossier/CR_2_DIFF_WEB_SHOP.md" --predecessor "$SR1"
SR2=$TMP/shop_releases2/$(ls "$TMP/shop_releases2" | head -1)
CR3S=$SD/dossier/change_requests/cr_3/CR_3_PARENT_WEB_SHOP.md
check "web_shop's CR_3, keeping cancelled orders and forgetting a customer, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR3S" "$W" "$TMP/carry_shop3"
check "web_shop's release 3 builds on release 2 from CR_3: a cancelled order stays and frees its unit, and a forgotten customer's orders stay" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$SD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/shop_releases3" \
  --change "$SD/dossier/CR_3_DIFF_WEB_SHOP.md" --predecessor "$SR2"
# the owner gives Isha the shopkeeper role; the warehouse role is kept apart from it, so the owner
# cannot give her that too, and gives it to Liam (design 2c §9.3)
SH2=$INTO/snapshots/local_unsigned.0/web_shop/releases/3/binding
SRD=$TMP/shop_roles
mkdir -p "$SRD/platform/secrets" && cp "$INTO/data/platform/secrets/web_shop.secret" "$SRD/platform/secrets/" && "$X/activate" "$SH2" --data "$SRD" > /dev/null 2>&1
shop_role() { "$X/roles" "$1" "$SH2" --data "$SRD" --evidence "$INTO/evidence" --by bachipeachy@gmail.com "$2" "$3"; }
check "the owner gives Isha the shopkeeper role" "shopkeeper is assigned" shop_role assign isha.adams@omnibachi.org shopkeeper
check "the owner cannot give Isha the warehouse role, which web_shop keeps apart from the shopkeeper" "keeps apart from warehouse" \
  bash -c "'$X/roles' assign '$SH2' --data '$SRD' --evidence '$INTO/evidence' --by bachipeachy@gmail.com isha.adams@omnibachi.org warehouse; [ \$? -eq 1 ]"
check "the owner gives Liam the warehouse role" "warehouse is assigned" shop_role assign liam.adams@omnibachi.org warehouse
check "the shop's scenario runs every operation of release 1, and an hour expires each unpaid order" "every operation exercised" \
  "$X/run-scenario" "$INTO/snapshots/local_unsigned.0/web_shop/releases/1/binding" "$SD/verification/SCENARIO_WEB_SHOP.json" \
  --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL

}

stream_fun() {
section "web_fun"
FD=$C/web_fun
CRF=$FD/dossier/change_requests/cr_0/CR_0_PARENT_WEB_FUN.md
check "web_fun's CR_0 contracts read clean: every clause carries a permanent name" "clauses in 2 contracts" \
  python3 -I "$T/change_request/contract.py" "$CRF"
check "every web_fun name survives a new note, heading, message and refusal" "contract cases: 7 run, 0 failed" \
  python3 -I "$T/tests/contract_cases.py" "$FD" compute_sequence rule.valid_start
check "web_fun's CR_0 checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CRF" "$W" "$TMP/carry_fun"
cr_copy "$TMP/fun_release0" web_fun 0
FC0=$TMP/fun_release0/web_fun
check "web_fun's CR_0 projects in a copy of the dossier that holds it alone" "change request 0" \
  python3 -I "$T/change_request/package_to_ledger.py" "$FC0/dossier/change_requests/cr_0/CR_0_PARENT_WEB_FUN.md" "$W/pgc-ri2-transformation"
check "web_fun's release 0 builds from CR_0: the Collatz game runs its 28 cases, the planted loop included" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$FC0" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/fun_releases"
check "the build refuses each planted breach of a ledger law in web_fun's CR_0: capability bindings" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $FC0 $PL $W $FD/verification/defects/CR_DEFECTS.json"
check "construction refuses a runtime binding that gives its component no base fuel" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $FC0 $PL $W $FD/verification/defects/BUILD_DEFECTS.json"
FR0=$TMP/fun_releases/$(ls "$TMP/fun_releases" | head -1)
CR1F=$FD/dossier/change_requests/cr_1/CR_1_PARENT_WEB_FUN.md
check "web_fun's CR_1, an authority of its own with the collatz user as a role, checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CR1F" "$W" "$TMP/carry_fun1"
check "web_fun's release 1 builds on release 0 from CR_1: a person asks for a sequence only while they hold the collatz user role" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$FD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/fun_releases1" \
  --change "$FD/dossier/CR_1_DIFF_WEB_FUN.md" --predecessor "$FR0"
check "the game's failed append, second request and request identity cases pass on the sealed binding" "^OK" \
  python3 -I "$FD/verification/check_game.py" "$X" "$INTO/snapshots/local_unsigned.0/web_fun/releases/0/binding"
check "the game's scenario leaves its trail and its result log in data/web_fun" "every operation exercised" \
  "$X/run-scenario" "$INTO/snapshots/local_unsigned.0/web_fun/releases/0/binding" "$FD/verification/SCENARIO_WEB_FUN.json" \
  --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL

}

# web_contacts' planted build defects and ledger breaches run beside the federation: they read only release 0's copy
# of the dossier, which the web_contacts stream leaves as it was
stream_defects() {
section "web_contacts' planted build defects"
check "construction refuses each planted build defect" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $TMP/contacts_release0/web_contacts $PL $W $D/verification/defects/BUILD_DEFECTS.json"
check "the build refuses each planted breach of a ledger law in web_contacts' CR_0" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $TMP/contacts_release0/web_contacts $PL $W $D/verification/defects/CR_DEFECTS.json"
check "the runtime refuses a caller who names another person's record (G3), and a run that stops halfway leaves nothing (K6)" "cases, 0 failed" \
  python3 -I "$T/tests/runtime_cases.py" "$X/run-state-cases" "$SNAP" "$D/verification/defects/RUNTIME_DEFECTS.json" --evidence "$INTO/evidence" --fuel $FUEL
}

stream_federation() {
section "the web federation"
# the members compose under one manifest in six versions: version 0 is the mail path, web_contacts'
# release 1 and web_mail_client's release 0; version 1 adds the wallet path, web_contacts' release 2,
# web_mail_client's release 1 and web_wallet's release 0; version 2 adds the shop path, web_contacts'
# release 3 and web_shop's release 1; version 3 pins each member's roles release: web_contacts' release
# 4, web_mail_client's release 2, web_wallet's release 1 and web_shop's release 2; version 4 pins
# web_contacts' release 5, which finds a contact by its email; version 5 pins the releases that forget
# a person, web_contacts' release 6, web_wallet's release 2 and web_shop's release 3, and states the
# duty to forget in the federation's constitution. The manifest feeds run, deliver and serve an asker
F=$C/web
FM=$INTO/snapshots/federations/web/releases/5/manifest
FM0=$INTO/snapshots/federations/web/releases/0/manifest
WC1=$INTO/snapshots/local_unsigned.0/web_contacts/releases/6/binding
MC1=$INTO/snapshots/local_unsigned.0/web_mail_client/releases/2/binding
WW1=$INTO/snapshots/local_unsigned.0/web_wallet/releases/2/binding
WS1=$INTO/snapshots/local_unsigned.0/web_shop/releases/3/binding
check "the federation's ledger checks clean" "ledger: 5 of 5 questions answered" \
  python3 -I "$T/ledger/check_ledger.py" check "$W/pgc-ri2-transformation/catalogs/FEDERATION_LEDGER_TEMPLATE.md" \
  "$F/dossier/CR_5_FULL_FEDERATION_LEDGER_WEB.md" "$F/dossier/FEDERATION_DECISIONS_WEB.md"
check "manifest version 0 seals on the mail path, version 1 adds the wallet path and web_mail_client's successor, version 2 the shop path, version 3 each member's roles, version 4 contacts by email, and version 5 the duty to forget, under four authorities, so it is a federation (SF-14)" "under 4 authorities, so it is a federation" \
  python3 -I "$T/build.py" federation "$F" --workspace "$W" --into "$INTO"
GEN=$(python3 -I -c 'import json,sys; print(next(n["identity"] for n in json.load(open(sys.argv[1])) if n["name"] == "local_unsigned.0:binding"))' "$INTO/snapshots/names.json")
check "construction refuses each planted federation defect (F1 to F3, F5 to F10)" "cases, 0 failed" \
  python3 -I "$T/tests/change_cases.py" "$W/pgc-ri2-construction/target/release/construct" "$F/registry" "$INTO/snapshots" "$GEN" "$F/verification/defects/FEDERATION_DEFECTS.json"
check "run refuses a release the manifest does not pin" "pins no member whose seal is" \
  bash -c "$X/run $SNAP contacts.verify --caller 'member domain' --data $TMP/federation_refused --evidence $INTO/evidence --fuel $FUEL --federation $FM current_email=x 2>&1; true"
# one registration across the pair: the request, the ask for the address, the send on the stand-in
# mail server, and the reply that completes the registration. Then serve takes both members and the manifest
federation_probe() {
  local d=$TMP/federation fd=$INTO/data/federations/web pid spid port=7994 code
  # the scenario writes each member's store and views where people read them, beside the other domains
  rm -rf "$fd"
  mkdir -p "$d"
  mkdir -p "$fd/platform/secrets"
  # every member's secret: a holding is keyed by the member's own reference for the person
  for m in web_contacts web_mail_client web_wallet web_shop; do cp "$INTO/data/platform/secrets/$m.secret" "$fd/platform/secrets/"; done
  printf '%s\n' '{"inbox": []}' > "$d/mailbox.json"
  "$X/stand-in" "$d/mailbox.json" --secrets "$fd/web_mail_client/mailbox.secrets" > "$d/stand-in.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do [ -s "$fd/web_mail_client/mailbox.secrets" ] && break; sleep 0.1; done
  "$X/run-federation-scenario" "$FM" "$F/verification/SCENARIO_WEB.json" --data "$fd" --evidence "$INTO/evidence" --fuel $FUEL 2>&1
  code=$?
  kill $pid
  [ $code -eq 0 ] || return $code
  "$X/serve" "$WC1" "$MC1" --data "$fd" --evidence "$INTO/evidence" --fuel $FUEL --port $port --federation "$FM" > "$d/serve.log" 2>&1 &
  spid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "http://127.0.0.1:$port/" && break; sleep 0.1; done
  local n=0
  grep -q "asking under the federation manifest" "$d/serve.log" && n=$((n + 1))
  # a person who claims a domain's name gains no member's permission (SF-11)
  curl -s -X POST "http://127.0.0.1:$port/signin" --data-urlencode name=web_contacts | grep -q "names a domain" && n=$((n + 1))
  # a browser that names itself in a cookie names no one: only a session a sign-in link started does
  curl -s -H "Cookie: who=web_mail_client" "http://127.0.0.1:$port/domain?ns=web_mail_client" | grep -q "Email address" && n=$((n + 1))
  kill $spid
  [ $n = 3 ] && echo "serve takes both members, asks under the manifest, refuses a person who claims a domain's name, and ignores a cookie that names one"
}
check "web_mail_client asks web_contacts for the address under the manifest, and the notice's reply completes the registration (SF-11)" \
  "^serve takes both members" federation_probe
# the recovery and privacy cases, each on a store of its own; SF-10 starts from release 0's scenario store
# SF-08 and SF-09 start on manifest version 0 and upgrade to the head manifest. SF-20 accepts KYC, and
# web_wallet enrolls the person, opens their three wallets, and the wallet notice makes them a wallet
# holder. SF-21 rejects KYC, and nothing opens. SF-22 forgets a wallet holder at every member the
# constitution binds
check "the members' recovery, privacy, enrollment and role cases hold, and each open case says why (SF)" "cases, 0 failed" \
  python3 -I "$T/evidence/run_federation_cases.py" "$FM" "$F/verification/CASES_WEB.json" --store "$INTO/snapshots" \
  --work "$TMP/federation_cases" --evidence "$INTO/evidence" --fuel $FUEL --workspace "$W" --token "$INTO/data/platform/operator.token" \
  --secrets "$INTO/data/platform/secrets" --seed "$INTO/data" --earlier "$FM0"
# the link: each member in a serve process of its own, with its own store and link key, over HTTP.
# SF-01 to SF-04 hold as on one platform, and each member refuses a forged post (SF-13, SF-18)
check "the pair runs as two serve processes over the link: SF-01 to SF-04 hold as on one platform, and each member refuses a forged post (SF-13, SF-18)" "cases, 0 failed" \
  python3 -I "$T/evidence/run_federation_link.py" "$FM" "$F/verification/CASES_WEB.json" --store "$INTO/snapshots" \
  --work "$TMP/federation_link" --evidence "$INTO/evidence" --fuel $FUEL --workspace "$W" --token "$INTO/data/platform/operator.token" \
  --secrets "$INTO/data/platform/secrets" --port 7980
# one serve process runs all four members under the manifest: it relays and delivers between
# requests (D139), and a person who signed in once sees their own wallets under web_contacts'
# reference for them, which is all web_wallet learns (D138). The same sign-in lets a wallet holder
# join web_shop and reach their own orders, and nobody else's (D147)
front_door() {
  local d=$TMP/front_door port=7995 n=0 pid sp
  local U=http://127.0.0.1:$port P Q A O K H
  mkdir -p "$d/data/platform/secrets"
  cp "$INTO"/data/platform/secrets/*.secret "$d/data/platform/secrets/"
  printf '%s\n' '{"inbox": []}' > "$d/mailbox.json"
  "$X/stand-in" "$d/mailbox.json" --secrets "$d/data/web_mail_client/mailbox.secrets" > "$d/stand-in.log" 2>&1 &
  sp=$!
  for _ in $(seq 1 50); do [ -s "$d/data/web_mail_client/mailbox.secrets" ] && break; sleep 0.1; done
  for r in "$WC1" "$MC1" "$WW1" "$WS1"; do "$X/activate" "$r" --data "$d/data" > /dev/null 2>&1; done
  give() { "$X/roles" assign "$1" --data "$d/data" --evidence "$INTO/evidence" --by bachipeachy@gmail.com "$2" "$3" > /dev/null; }
  give "$WC1" bachipeachy@gmail.com "contacts administrator"
  give "$WW1" gomer.adams@omnibachi.org "wallet operator"
  give "$WS1" isha.adams@omnibachi.org shopkeeper
  give "$WS1" liam.adams@omnibachi.org warehouse
  signin_door "$d/door"
  "$X/serve" "$WC1" "$MC1" "$WW1" "$WS1" --data "$d/data" --evidence "$INTO/evidence" --fuel $FUEL --port $port --federation "$FM" \
    --signin-mail "$d/door/signin.secrets" > "$d/serve.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "$U/" && break; sleep 0.1; done
  # each person signs in by a link the door mails them; staff then act in the roles the owner gave them
  P=$(signin "$U" "$d/door/signin_sent.json" fakepeachy@gmail.com)
  Q=$(signin "$U" "$d/door/signin_sent.json" centristuprising@gmail.com)
  A=$(signin "$U" "$d/door/signin_sent.json" bachipeachy@gmail.com)
  O=$(signin "$U" "$d/door/signin_sent.json" gomer.adams@omnibachi.org)
  K=$(signin "$U" "$d/door/signin_sent.json" isha.adams@omnibachi.org)
  H=$(signin "$U" "$d/door/signin_sent.json" liam.adams@omnibachi.org)
  txt() { sed 's/<[^>]*>/ /g' | tr -s ' \n' ' '; }
  curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=fakepeachy@gmail.com --data-urlencode in.web_wallet=true | txt | grep -q "Thank you for registering" && n=$((n + 1)) && echo "a person registers through the one server"
  curl -s -H "$Q" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=centristuprising@gmail.com --data-urlencode in.web_wallet=true > /dev/null
  for _ in $(seq 1 100); do [ "$(grep -c 'DBWF_COMPLETE_REGISTRATION: registration_completed' "$d/serve.log")" -ge 2 ] && break; sleep 0.2; done
  [ "$(grep -c 'DBWF_COMPLETE_REGISTRATION: registration_completed' "$d/serve.log")" -ge 2 ] && n=$((n + 1)) && echo "the one server relays the notices and completes both registrations"
  curl -s -H "$A" -X POST "$U/op" --data-urlencode operation=contacts.accept_kyc --data-urlencode in.contact=fakepeachy@gmail.com \
    --data-urlencode "in.kyc_grounds=passport checked" | txt | grep -q "Acting as contacts administrator.*KYC is accepted" && n=$((n + 1)) && echo "Bhash, acting as the contacts administrator, accepts KYC for the first person"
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
  # each holding sits under the member's own reference for the person, never their sign-in name
  python3 -I "$T/evidence/show_store.py" "$d"/data/*/ | grep -Eq "bachipeachy|gomer|isha|liam" || { n=$((n + 1)); echo "no store keeps a staff member's sign-in name"; }
  # the owner manages every holding on one page, and the platform still checks each change (D154)
  people() { local who=$1; shift; curl -s -H "$who" -X POST "$U/people" "$@" | txt; }
  curl -s -H "$A" "$U/" | grep -q 'href="/people">People and roles<' && n=$((n + 1)) && echo "the owner's pages link to People and roles"
  people "$A" --data-urlencode domain=web_shop --data-urlencode principal=isha.adams@omnibachi.org --data-urlencode role=warehouse --data-urlencode do=assign \
    | grep -q "keeps apart from warehouse" && n=$((n + 1)) && echo "the page refuses Isha the warehouse role, which web_shop keeps apart from the shopkeeper"
  people "$K" --data-urlencode domain=web_shop --data-urlencode principal=isha.adams@omnibachi.org --data-urlencode role=warehouse --data-urlencode do=assign \
    | grep -q "You own no domain web_shop" && n=$((n + 1)) && echo "a person who owns no domain changes no holding"
  people "$A" --data-urlencode domain=web_shop --data-urlencode principal=isha.adams@omnibachi.org --data-urlencode role=shopkeeper --data-urlencode do=revoke \
    | grep -q "shopkeeper is revoked" && ask "$K" shop.add_item --data-urlencode in.title=Kettle --data-urlencode in.price=1800 | grep -q "Not authorized" \
    && n=$((n + 1)) && echo "once the owner revokes Isha's shopkeeper role on the page, her next request is refused"
  kill $pid $sp $DOOR
  echo "front door: $n of 20"
}
check "one server runs the four members, and a person who signed in once sees only their own wallets and orders, under web_contacts' reference for them (D138, D139, D147)" "^front door: 20 of 20$" front_door

}

stream_web() {
section "the web interface"
# a person and the administrator use the system as people do: through its pages, on a fresh store
web_probe() {
  local d=$TMP/web port=7993 n=0 pid P A
  local U=http://127.0.0.1:$port C="domain?ns=web_contacts" R=$INTO/snapshots/local_unsigned.0/web_contacts/releases/6/binding
  mkdir -p "$d/data/platform/secrets"
  cp "$INTO/data/platform/secrets/web_contacts.secret" "$d/data/platform/secrets/"
  # the server changes no store, so it refuses one that activation has not brought in line (decision 7)
  "$X/serve" "$R" --data "$d/data" --evidence "$d/evidence" --fuel $FUEL --port $port 2>&1 | grep -q "is not ready" && n=$((n + 1)) && echo "the server refuses a store no activation readied"
  "$X/activate" "$R" --data "$d/data" > "$d/activate.log" 2>&1
  "$X/roles" assign "$R" --data "$d/data" --evidence "$d/evidence" --by bachipeachy@gmail.com bachipeachy@gmail.com "contacts administrator" > /dev/null
  signin_door "$d/door"
  "$X/serve" "$R" --data "$d/data" --evidence "$d/evidence" --fuel $FUEL --port $port --signin-mail "$d/door/signin.secrets" > "$d/serve.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "$U/" && break; sleep 0.1; done
  P=$(signin "$U" "$d/door/signin_sent.json" centristuprising@gmail.com)
  A=$(signin "$U" "$d/door/signin_sent.json" bachipeachy@gmail.com)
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
  curl -s -H "$A" "$U/$C" | grep -q ">List<" && n=$((n + 1)) && echo "the administrator's page offers List, in the role the owner gave them"
  curl -s -H "$P" "$U/view?domain=web_contacts&file=contacts" | grep -q "may not read this view" && n=$((n + 1)) && echo "a person may not read the view"
  # a link works once, and a forged one signs no one in
  curl -s "$U/signin?token=forged" | grep -q "expired or was used" && n=$((n + 1)) && echo "a forged link signs no one in"
  kill $pid $DOOR
  echo "web: $n of 11"
}
check "a person registers through the pages, and only the administrator reads the contacts database" "^web: 11 of 11$" web_probe

}

stream_release() {
section "the release test: TEST_CR_1 and TEST_CR_2 on a copy of web_contacts"
# the test change requests stay out of web_contacts' history: a copy that holds CR_0 alone takes
# them as its CR_1 and CR_2, and builds into a store of its own
RT=$TMP/release_test
cr_copy "$RT" web_contacts 0
python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_0/CR_0_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" > /dev/null
cp -R "$D/verification/release_tests/cr_1" "$RT/web_contacts/dossier/change_requests/"
python3 -I "$T/build.py" platform "$PL" --workspace "$W" --into "$RT/into" > /dev/null
check "release 0 of the copy packages" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$RT/web_contacts" --platform "$PL" --workspace "$W" --into "$RT/into" --package "$RT/releases"
R0=$RT/releases/$(ls "$RT/releases" | head -1)
HEAD=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["head"])' "$R0/release.json" 2>/dev/null)
check "TEST_CR_1 projects onto release 0, and changes C-1" "changes .*C-1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_1/CR_1_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --baseline "$HEAD"
check "the owner approves TEST_CR_1's package" "approves change request 1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_1/CR_1_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --approve "the web_contacts domain owner"
BEFORE=$(ls "$RT/releases")
check "TEST_CR_1 builds release 1 on release 0, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$RT/web_contacts" --platform "$PL" --workspace "$W" --into "$RT/into" --package "$RT/releases" \
  --change "$RT/web_contacts/dossier/CR_1_DIFF_WEB_CONTACTS.md" --predecessor "$R0"
RS=$RT/into/snapshots/local_unsigned.0/web_contacts/releases
R1S=""
for l in binding behavior policy; do if [ -d "$RS/1/$l" ]; then R1S=$RS/1/$l; break; fi; done
VERIFY=(contacts.verify --caller "member domain" --data "$RT/data" --evidence "$RT/evidence" --fuel $FUEL current_email=liam@omnibachi.org)
check "the scenario fills release 0's store" "every operation exercised" "$X/run-scenario" "$RS/0/binding" "$D/verification/SCENARIO_WEB_CONTACTS.json" --data "$RT/data" --evidence "$RT/evidence" --fuel $FUEL
check "release 1 refuses the store until activation migrates it" "runs UPDATE_RECORD_TYPE first" "$X/run" "$R1S" "${VERIFY[@]}"
STORE=$RT/data/web_contacts
check "readiness at release 1 reports UPDATE_RECORD_TYPE on the contact, and changes nothing (SW-12)" "^unchanged: .*contact: activation gives updated" bash -c \
  "b=\$(cat $STORE/*.db | shasum -a 256); r=\$($X/ready $R1S --data $RT/data); a=\$(cat $STORE/*.db | shasum -a 256); [ \"\$b\" = \"\$a\" ] && echo \"unchanged: \$(echo \$r)\""
EXPECT=$("$X/ready" "$R1S" --data "$RT/data" | sed -n 's/^activate with //p')
check "activation refuses a revision the operator did not approve" "the operator approved revision 0" bash -c "$X/activate $R1S --data $RT/data --expect web_contacts=0 2>&1; true"
check "activation at the approved revision calls UPDATE_RECORD_TYPE on the contact" "PBSW_UPDATE_RECORD_TYPE web_contacts contact: updated" "$X/activate" "$R1S" --data "$RT/data" $EXPECT
check "every contact holds the new phone field, and the type is at revision 2" "^migrated 5 of 5, type revision 2$" \
  bash -c "python3 -I $T/evidence/show_store.py $RT/data/web_contacts | python3 -I -c 'import json,sys; d=json.load(sys.stdin); r=d[\"records\"][\"contact\"]; n=sum(1 for v in r.values() if v.get(\"phone\")==\"\"); print(\"migrated %d of %d, type revision %d\" % (n, len(r), d[\"types\"][\"contact\"][\"revision\"]))'"
check "READ_RECORD_TYPE answers the contact's definition at revision 2" "PBSW_READ_RECORD_TYPE web_contacts contact: found" "$X/ready" "$R1S" --data "$RT/data" --type web_contacts.contact --revision 2
check "READ_RECORD_TYPE finds no revision 1, which the store no longer holds" "PBSW_READ_RECORD_TYPE web_contacts contact: not_found" "$X/ready" "$R1S" --data "$RT/data" --type web_contacts.contact --revision 1
check "release 1 serves the migrated store" "person_verified" "$X/run" "$R1S" "${VERIFY[@]}"
check "release 0 refuses the migrated store" "runs UPDATE_RECORD_TYPE first" "$X/run" "$RS/0/binding" "${VERIFY[@]}"
check "readiness refuses to take the store back to release 0" "does not succeed the release that established it" bash -c "$X/ready $RS/0/binding --data $RT/data 2>&1; true"
# TEST_CR_2 removes the note that TEST_CR_1 added, so release 2 retires a record type
R1=$RT/releases/$(comm -13 <(echo "$BEFORE") <(ls "$RT/releases") | head -1)
HEAD1=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["head"])' "$R1/release.json" 2>/dev/null)
cp -R "$D/verification/release_tests/cr_2" "$RT/web_contacts/dossier/change_requests/"
check "TEST_CR_2 removes the note's elements from release 1, and changes C-1" "changes .*C-1" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_2/CR_2_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --baseline "$HEAD1"
check "the owner approves TEST_CR_2's package" "approves change request 2" \
  python3 -I "$T/change_request/package_to_ledger.py" "$RT/web_contacts/dossier/change_requests/cr_2/CR_2_PARENT_WEB_CONTACTS.md" "$W/pgc-ri2-transformation" --approve "the web_contacts domain owner"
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
# release 1 listens to web_wallet's event, and release 2 drops the listener
RGEN=$(python3 -I -c 'import json,sys; print(next(n["identity"] for n in json.load(open(sys.argv[1])) if n["name"] == "local_unsigned.0:binding"))' "$RT/into/snapshots/names.json")
check "construction refuses a manifest that lists release 1 and no subscription for the event it takes (F4)" "cases, 0 failed" \
  python3 -I "$T/tests/change_cases.py" "$W/pgc-ri2-construction/target/release/construct" "$C/web/registry" "$RT/into/snapshots" "$RGEN" "$C/web/verification/defects/MEMBER_EVENT_DEFECTS.json"

}

section_end
SECT=""
spawn contacts stream_contacts
spawn mail stream_mail
spawn wallet stream_wallet
spawn shop stream_shop
spawn fun stream_fun
join_streams contacts mail wallet shop fun
spawn federation stream_federation
spawn defects stream_defects
spawn web stream_web
spawn release stream_release
join_streams federation defects web release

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
  --run-cases "$D/verification/RUN_CASES_WEB_CONTACTS.json" "$C/web_mail_client/verification/RUN_CASES_WEB_MAIL_CLIENT.json" "$C/web_wallet/verification/RUN_CASES_WEB_WALLET.json" "$C/web_shop/verification/RUN_CASES_WEB_SHOP.json" "$C/web_fun/verification/RUN_CASES_WEB_FUN.json" \
  --defects "$D/verification/defects/BUILD_DEFECTS.json" "$WD/verification/defects/BUILD_DEFECTS.json" "$SD/verification/defects/BUILD_DEFECTS.json" "$FD/verification/defects/BUILD_DEFECTS.json" "$D/verification/defects/CR_DEFECTS.json" "$WD/verification/defects/CR_DEFECTS.json" "$FD/verification/defects/CR_DEFECTS.json" "$F/verification/defects/FEDERATION_DEFECTS.json" "$F/verification/defects/MEMBER_EVENT_DEFECTS.json" "$D/verification/defects/RUNTIME_DEFECTS.json"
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
