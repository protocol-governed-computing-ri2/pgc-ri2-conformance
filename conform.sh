#!/usr/bin/env bash
# Build RI-2 from what people write, and run every conformance case.
#
#   bash pgc-ri2-conformance/conform.sh           build into a scratch folder; the workspace stays as it is
#   bash pgc-ri2-conformance/conform.sh --clean   move the workspace's snapshots/, evidence/ and data/ aside,
#                                                 then build them fresh in the workspace
#   add --verbose to either                       print a line for every check, not one for each section
#   add --serial to either                        run the streams one after another, to read a failure in order
#
# After the platforms seal, the platform's own checks run and the five members build at once, each in
# a stream of its own. Then the federation, the planted mistakes, the web interface,
# the release test and the other store format run at once. Last come the regenerated files, the
# inspector over every release, and the measures. Each stream prints its lines whole, in a fixed order. One run holds the workspace at a
# time: a second run refuses to start.
#
# The suite covers every member of the web federation, and web_fun on its own. Each change is a
# parent and one child per workflow.
#
# The script builds and tests the three machine workspaces and seals the genesis of `signed_federated`,
# the platform every member runs on. It runs
# the platform's planted defects through both readers, and checks that each proof a constitution cites
# is a test that exists.
#
# Every domain builds from the rules in its change requests
# (pgc-ri2-transformation/tools/rules/). Their owners must have approved the rules, and their
# registries and cases must equal what the rules give. Every case runs, and the store must then hold what the
# rules leave there. Each mistake planted in the rules or the artifacts must be noticed.
# web_contacts seals its two releases one on the other. It also runs the refusals of a stale sentence and of
# a missing, wrong or outdated approval, the state cases (SW) and the scenario.
# web_contacts and web_fun also become release packages, and each package runs, traces and builds again on its own.
#
# The web federation then seals its two manifest versions on those releases, and runs its planted
# defects, its recovery, privacy, enrollment and forgetting cases (SF), the same cases over the
# link, and one server that runs the four members. After the federation's story, web_wallet must owe nobody a wallet.
#
# The platform declares the format of its stores (C3-4), and every check above uses that one. So the
# script also builds web_contacts on a copy of the platform that declares the other format, and runs
# its cases, its planted stops and its scenario there.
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
# detection and unplanned escapes. A check passes when its command exits 0 and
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
PL=$W/pgc-ri2-platforms/platforms/signed_federated
D=$C/web_contacts
CRS_WC=$D/dossier/change_requests
RULES=$T/rules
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

# the identity that the store keeps under a name
seal_named() { python3 -I -c 'import json,sys; print(next(n["identity"] for n in json.load(open(sys.argv[1])) if n["name"] == sys.argv[2]))' "$INTO/snapshots/names.json" "$1"; }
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

section "the platform"
check "signed_federated's genesis seals" "^genesis [0-9a-f]{64}" python3 -I "$T/build.py" platform "$PL" --workspace "$W" --into "$INTO"
check "signed_federated's genesis proposal checks clean" " 0 refused" bash -c "cd $PL && python3 -I $T/lanes/check_lanes.py construction_proposals/GENESIS_SIGNED_FEDERATED.yaml"
# the build made the operator's key, or kept it. A release package holds none, so its reader names one
TRUSTED=$INTO/data/keys/signed_federated.pub

# the streams: after the platforms, their own checks run and the five members build at once; then the
# federation, the web interface and the release test run at once. Each stream keeps its own counts, log and outputs, and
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
SNAP=$INTO/snapshots/signed_federated.0/web_contacts/releases/0/binding
MD=$C/web_mail_client
WD=$C/web_wallet
WCR=$WD/dossier/change_requests/cr_0
SD=$C/web_shop
SCR=$SD/dossier/change_requests/cr_0
FD=$C/web_fun
FCR=$FD/dossier/change_requests/cr_0
F=$C/web

# the platform's own checks read the sealed genesis' proposal, the shared registry and the planted
# defects beside the platform, and write only to scratch folders
constitution_rows() {
  local c p n=0
  for c in "$2"/platform-policy/PLATFORM_CONSTITUTION/*.md; do
    p=$(grep -m1 '^  restates:' "$c" | awk '{print $2}')
    [ "$p" = model ] && continue
    python3 -I "$T/lanes/check_rows.py" "$c" "$1/${p}"_*.md || return 1
    n=$((n + 1))
  done
  echo "$n constitutions agree"
}

stream_platform() {
section "the platform's rules"
local R=$W/pgc-ri2-platforms/registry B=$W/pgc-ri2-construction/target/release/construct K=$W/pgc-ri2-transformation/catalogs
local G=construction_proposals/GENESIS_SIGNED_FEDERATED.yaml Q=verification/defects S=dossier/seeds
cd "$PL" || return 1
check "both readers write one report for the genesis and for every planted defect, and each defect is refused under its rule" "^[0-9]+ cases, 0 failed" \
  python3 -I "$T/evidence/check_parity.py" "$B" "registry:$R" $G $Q/PARITY_CASES.json
check "construction admits or refuses each change against a sealed snapshot as the baseline rules say" "^[0-9]+ cases, 0 failed" \
  python3 -I "$T/tests/baseline_cases.py" "$B" "registry:$R" $G $Q/BASELINE_CASES.json --components "$W/component_cache"
check "what holds by construction's own code holds" "^[0-9]+ cases, 0 failed" \
  python3 -I "$T/tests/construction_cases.py" "$B" $G --components "$W/component_cache"
check "acceptance refuses each forged snapshot" "^[0-9]+ cases, 0 failed" \
  python3 -I "$T/tests/acceptance_cases.py" "$B" $G $Q/ACCEPTANCE_CASES.json --components "$W/component_cache"
check "every condition has a planted defect that it refuses" "^([0-9]+) of \\1 conditions have a planted defect" \
  python3 -I "$T/tests/refusal_coverage.py" "$R/platform-policy/PLATFORM_CONSTITUTION" "$R/platform-policy/KIND_DEFINITION/PPKD_KIND_DEFINITION.md" \
  --defects $Q/PARITY_CASES.json $Q/BASELINE_CASES.json $Q/LEDGER_DEFECTS.json "$C"/*/verification/defects/*.json "$C"/*/verification/defects/*.yaml
check "one plain sentence and one refused example explain each condition of the platform as it stands" "^[0-9]+ conditions explained, 0 findings$" \
  python3 -I "$T/lanes/check_explained.py" "$R" "$W/pgc-ri2-platforms/CONDITIONS.md"
check "the platform map shows every artifact of the genesis under one concern, as the catalog places it" "^PLATFORM_MAP.md is what the platform holds$" \
  python3 -I "$T/lanes/draw_platform_map.py" "$W/pgc-ri2-transformation/catalogs/PLATFORM_CONCERNS.md" "$K/CAPABILITY_MAP.md" $G "$W/pgc-ri2-platforms/PLATFORM_MAP.md" --check
check "every proof a constitution cites is a test that exists" "^[0-9]+ proofs cited, 0 name no test" \
  python3 -I "$T/lanes/check_proofs.py" "$W" "$R/platform-policy/PLATFORM_CONSTITUTION"
# the standard stands beside RI-2 where its people work on both. PGC_STANDARD names its folder elsewhere
local STD=${PGC_STANDARD:-$HOME/protocol-governed-computing-standards/standards/spec}
if [ -d "$STD" ]; then
  check "every requirement of the standard belongs to exactly one place" "^every requirement belongs to exactly one place" python3 -I "$T/lanes/check_census.py" "$STD" $G
  check "each constitution holds one row for each requirement of the part it restates" "^26 constitutions agree$" constitution_rows "$STD" "$R"
else
  echo "the standard is not at $STD, so its census does not run"
fi
check "each premise of the uniqueness proof stands on a law or a test, and Lean checked the proof as it is" "premises of [0-9]+ proofs, 0 misses" \
  python3 -I "$T/lanes/check_premises.py" "$W" "$K/COHERENCE_LAWS.md"
check "the platform ledger's checker finds each planted ledger defect" "^[0-9]+ cases, 0 failed" \
  python3 -I "$T/tests/ledger_cases.py" "$K/PLATFORM_LEDGER_TEMPLATE.md" dossier/CR_0_FULL_PLATFORM_LEDGER_SIGNED_FEDERATED.md dossier/PLATFORM_DECISIONS_SIGNED_FEDERATED.md $Q/LEDGER_DEFECTS.json
check "every artifact the platform's answers can give fits its kind definition" "^0 findings" \
  python3 -I "$T/lanes/check_lane_map.py" "$K/PLATFORM_LEDGER_TEMPLATE.md" "$K/PLATFORM_LANE_MAP.md" $S/SEED_POLICY_SIGNED_FEDERATED.yaml $S/SEED_BEHAVIOR_SIGNED_FEDERATED.yaml \
  $S/SEED_BINDING_SIGNED_FEDERATED.yaml "$R"/platform-policy/*/*.md $(find registry -name '*.md' | sort)
}

# the operator names the owner of a fresh store, and the owner takes the place of a domain's stakeholder too
seat() {
  local snap=$1 auth=$2::DPAU_$(printf %s "$2" | tr a-z A-Z) who=owner@omnibachi.org; shift 2
  "$X/roles" appoint "$snap" --data "$1" --evidence "$2" platform::PPAU_OWNER "$who" > /dev/null &&
    "$X/roles" appoint "$snap" --data "$1" --evidence "$2" --by "$who" "$auth" "$who" > /dev/null
}

stream_contacts() {
section "web_contacts"
WC=$TMP/contacts
check "the catalog of rules and the generator hold the same patterns and words" "^the code and the catalog agree" \
  python3 -I "$RULES/checks/check_catalog.py"
check "release 0 builds from the rules of CR_0, which their owner approved: the mail path" "^[0-9]+ artifacts and [0-9]+ cases" \
  python3 -I "$RULES/generate.py" build "$CRS_WC/cr_0" --ri2 "$W" --into "$WC/0"
check "release 1 builds on release 0 from the rules of CR_1: the wallet and shop paths" "^[0-9]+ artifacts and [0-9]+ cases" \
  python3 -I "$RULES/generate.py" build "$CRS_WC/cr_1" --ri2 "$W" --into "$WC/1"
check "web_contacts' registry and cases are what its rules give" "^the same$" bash -c \
  "diff -r -x .DS_Store '$WC/1/registry' '$D/registry' && for f in RUN STORE; do diff '$WC/1/verification/'\$f'_CASES_WEB_CONTACTS.json' '$D/verification/' || exit 1; done; echo the same"
check "each release seals on the one before it, every case runs as its rules say, and each store then holds what the rules leave" "^sealed [0-9a-f]{64}" \
  python3 -I "$RULES/checks/seal_and_run.py" "$W" "$WC/sealed" "$WC/0" "$WC/1" --store "$INTO" --package "$TMP/packages/web_contacts" --dossier "$D/dossier"
cp "$WC"/sealed/web_contacts/construction_proposals/WEB_CONTACTS_1_*.yaml "$D/construction_proposals/"
# a copy of the dossier, with one edit
copy_build() {
  local c=$TMP/copies/$1 m f; mkdir -p "$c"; cp -R "$D/dossier" "$c/"
  m=$c/dossier/MANIFEST_WEB_CONTACTS.yaml f=$c/dossier/change_requests/cr_0/CR_0_FORGET_CONTACT.md
  case $1 in
    stale) sed -i.bak 's/^# They see "The contact is deleted\."/# They see "The contact is gone."/' "$f" ;;
    missing) sed -i.bak '/approval:/,/signature:/d' "$m" ;;
    signer) python3 -I "$RULES/generate.py" key "$c/other.key" --ri2 "$W" > /dev/null
      sed -i.bak "s/^key: .*/key: $("$W/pgc-ri2-construction/target/release/construct" --public-key "$c/other.key")/" "$m" ;;
    forged) python3 -I "$RULES/generate.py" key "$c/other.key" --ri2 "$W" > /dev/null
      sed -i.bak "s/^      signature: .*/      signature: $("$W/pgc-ri2-construction/target/release/construct" --sign-statement "$c/other.key" "approve web_contacts CR_0 $(sed -n 's/^      rules: //p' "$m" | head -1)")/" "$m" ;;
    changed) sed -i.bak 's/The contact is deleted\./The contact is gone./' "$f" ;;
    open) python3 -I - "$f" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
text = p.read_text()
line = '    words: "The contact is deleted."\n'
assert text.count(line) == 1
p.write_text(text.replace(line, line + "  question: Do they also get a letter?\n"))
PY
    ;;
  esac
  rm -f "$f.bak"
  python3 -I "$RULES/generate.py" build "$c/dossier/change_requests/cr_0" --ri2 "$W" --into "$c/into" 2>&1; true
}
# somebody with a key of their own approves in a copy: refused until the owner of that workspace appoints the key. Their own appointment counts nowhere
new_key() {
  local c=$TMP/copies/new_key cr; mkdir -p "$c"; cp -R "$D/dossier" "$c/"
  local R0=$c/dossier/change_requests/cr_0 w=$c/workspace who public construct=$W/pgc-ri2-construction/target/release/construct
  for who in person owner; do python3 -I "$RULES/generate.py" key "$c/$who.key" --ri2 "$W" > /dev/null || return 1; done
  public=$("$construct" --public-key "$c/person.key")
  python3 -I "$RULES/generate.py" approve "$R0" --ri2 "$W" --key "$c/person.key" 2>&1 | grep -q "the owner appointed another key" || return 1
  python3 -I "$RULES/generate.py" appoint "$R0" "$public" --ri2 "$W" --key "$c/person.key" 2>&1 | grep -q "only the owner appoints" || return 1
  # a workspace whose owner holds a key made here
  mkdir -p "$w/pgc-ri2-platforms"; ln -s "$W"/pgc-ri2-{construction,conformance} "$w/"; ln -s "$W"/pgc-ri2-platforms/{platforms,registry} "$w/pgc-ri2-platforms/"
  "$construct" --public-key "$c/owner.key" > "$w/pgc-ri2-platforms/OWNER.pub"
  python3 -I "$RULES/generate.py" appoint "$R0" "$public" --ri2 "$w" --key "$c/owner.key" > /dev/null || return 1
  python3 -I "$RULES/generate.py" build "$R0" --ri2 "$w" --into "$c/into" 2>&1 | grep -q "has not approved its rules" || return 1
  for cr in cr_0 cr_1; do python3 -I "$RULES/generate.py" approve "$c/dossier/change_requests/$cr" --ri2 "$w" --key "$c/person.key" > /dev/null || return 1; done
  python3 -I "$RULES/generate.py" build "$c/dossier/change_requests/cr_1" --ri2 "$w" --into "$c/into" > /dev/null || return 1
  python3 -I "$RULES/generate.py" build "$c/dossier/change_requests/cr_1" --ri2 "$W" --into "$c/into" 2>&1 | grep -q "the owner did not appoint the key" && echo "refused, then built, and refused under another owner"
}
check "the build refuses a sentence that its rule no longer says" "its sentences are out of date" copy_build stale
check "the build refuses rules with an open question" "1 open question. The first, in CR_0_FORGET_CONTACT.md, They see: Do they also get a letter\?" copy_build open
check "the build refuses a change the owner has not approved: its rules carry no approval" "the web_contacts owner has not approved its rules" copy_build missing
check "the build refuses a manifest that names a key the owner did not appoint" "the owner did not appoint the key that its manifest names: the signature does not hold" copy_build signer
check "the build refuses an approval that the appointed key did not sign" "its approval is not from the key that the owner appointed: the signature does not hold" copy_build forged
check "only the owner appoints who approves, only that key approves, and a new key starts every approval again" "^refused, then built, and refused under another owner$" new_key
check "the build refuses rules that changed after the owner approved them" "its rules changed after the web_contacts owner approved them" copy_build changed
check "the state cases pass on release 0 (SW)" "cases run, 0 failed" "$X/run-state-cases" "$SNAP" "$D/verification/STATE_CASES_WEB_CONTACTS.json" --evidence "$INTO/evidence" --fuel $FUEL
check "the scenario runs every operation of release 0" "every operation exercised" "$X/run-scenario" "$SNAP" "$D/verification/SCENARIO_WEB_CONTACTS.json" --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL
check "every record and every event that the scenario left carries the envelope that the platform declares" "^[1-9][0-9]* records, [1-9][0-9]* events, 0 problems" \
  python3 -I "$T/evidence/check_envelopes.py" "$INTO/data/web_contacts" web_contacts "$(seal_named web_contacts.0@signed_federated.0:binding)" "$PL"/registry/platform-behavior/OPERATING_MODEL/*.yaml
check "each execution record of the scenario names the one before it, back to the first" "execution records chained, none missing" \
  python3 -I "$T/evidence/check_chain.py" "$INTO/data" web_contacts.contacts "$INTO/evidence"
}

stream_mail() {
section "web_mail_client"
MC=$TMP/mail
MCR=$MD/dossier/change_requests/cr_0
check "web_mail_client builds from its rules, which their owner approved" "^[0-9]+ artifacts and [0-9]+ cases" \
  python3 -I "$RULES/generate.py" build "$MCR" --ri2 "$W" --into "$MC/0"
check "it seals: each component builds and passes its check, and every case runs as its rules say on the stand-in mail server, with its words, its event and the message it shows" "^sealed [0-9a-f]{64}" \
  python3 -I "$RULES/checks/seal_and_run.py" "$W" "$MC/sealed" "$MC/0" --store "$INTO"
check "web_mail_client's registry, components and cases are what its rules give" "^the same$" bash -c \
  "diff -r -x .DS_Store '$MC/sealed/web_mail_client/registry' '$MD/registry' && diff -r -x target -x Cargo.lock -x .DS_Store '$MC/0/implementation' '$MD/implementation' && diff '$MC/0/verification/RUN_CASES_WEB_MAIL_CLIENT.json' '$MD/verification/' && echo the same"
cp "$MC"/sealed/web_mail_client/construction_proposals/*.yaml "$MD/construction_proposals/"
check "each mistake planted in web_mail_client's rules stops the build, and each fault in its artifacts is noticed" "^([0-9]+) of \\1 planted mistakes are noticed" \
  python3 -I "$RULES/checks/check_planted.py" "$MCR" "$MD/verification/defects/RULE_DEFECTS_CR_0.yaml" --ri2 "$W" --scratch "$TMP/planted_mail"
check "the inspector gives the fuel each component of web_mail_client used, with the workflow and the step it serves" '"step":"send_message","workflow":"web_mail_client::DBWF_SEND_MESSAGE"' \
  "$W/pgc-ri2-snapshot/target/release/inspect" "$INTO/snapshots/signed_federated.0/web_mail_client/releases/0/binding" \
  --evidence "$INTO/evidence" --token "$INTO/data/platform/operator.token" platform::PBRO_PROFILE system=web_mail_client
}

stream_wallet() {
section "web_wallet"
WAL=$TMP/wallet
check "web_wallet builds from its rules, which their owner approved: enrollment opens one ETH, one BTC and one USD wallet, a person lists their own, and a forgotten user keeps no link to the person while one run closes their wallets" "^[0-9]+ artifacts and [0-9]+ cases" \
  python3 -I "$RULES/generate.py" build "$WCR" --ri2 "$W" --into "$WAL/0"
check "web_wallet's registry and cases are what its rules give" "^the same$" bash -c \
  "diff -r -x .DS_Store '$WAL/0/registry' '$WD/registry' && for f in RUN STORE; do diff '$WAL/0/verification/'\$f'_CASES_WEB_WALLET.json' '$WD/verification/' || exit 1; done; echo the same"
check "it seals, every case runs as its rules say, and each store then holds what the rules leave" "^sealed [0-9a-f]{64}" \
  python3 -I "$RULES/checks/seal_and_run.py" "$W" "$WAL/sealed" "$WAL/0" --store "$INTO"
cp "$WAL"/sealed/web_wallet/construction_proposals/*.yaml "$WD/construction_proposals/"
# the owner assigns and revokes the role in a store of its own; only the owner may, and only a role
# the domain declares (`3g` §5)
WW=$INTO/snapshots/signed_federated.0/web_wallet/releases/0/binding
RD=$TMP/wallet_roles
mkdir -p "$RD/platform/secrets" && cp "$INTO/data/platform/secrets/web_wallet.secret" "$RD/platform/secrets/" && "$X/activate" "$WW" --data "$RD" > /dev/null 2>&1
check "the inspector answers what web_wallet's release declares, refuses every other question, shows each explanation of a platform condition beside that condition, and shows the whole platform by its concerns" "^[0-9]+ cases, 0 failed" \
  python3 -I "$T/tests/inspector_cases.py" "$W/pgc-ri2-snapshot/target/release/inspect" "$WW" "$W/pgc-ri2-platforms/CONDITIONS.md" "$W/pgc-ri2-transformation/catalogs/PLATFORM_CONCERNS.md"
OWNER=owner@omnibachi.org
GOMER=gomer.adams@omnibachi.org
held_run() { "$X/run" "$WW" wallet.list --signed-in "$GOMER" --role "wallet operator" --data "$RD" --evidence "$INTO/evidence" --fuel $FUEL; }
seat "$WW" web_wallet "$RD" "$INTO/evidence"
check "only the owner appoints web_wallet's stakeholder" "Only the owner of platform::PPAU_OWNER appoints or ends the stakeholder of web_wallet::DPAU_WEB_WALLET" \
  bash -c "'$X/roles' appoint '$WW' --data '$RD' --evidence '$INTO/evidence' --by '$GOMER' web_wallet::DPAU_WEB_WALLET '$GOMER'; [ \$? -eq 1 ]"
check "only web_wallet's owner assigns a role" "Only the stakeholder of web_wallet assigns or revokes its roles" \
  bash -c "'$X/roles' assign '$WW' --data '$RD' --evidence '$INTO/evidence' --by '$GOMER' '$GOMER' 'wallet operator'; [ \$? -eq 1 ]"
check "the owner assigns only a role web_wallet declares" "web_wallet declares no role shopkeeper" \
  bash -c "'$X/roles' assign '$WW' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' '$GOMER' shopkeeper; [ \$? -eq 1 ]"
check "a caller who only states a name starts nothing, whatever role they name" "#GS/command/needs: Not authorized" \
  "$X/run" "$WW" wallet.list --caller "$GOMER" --role "wallet operator" --data "$RD" --evidence "$INTO/evidence" --fuel $FUEL
check "a person who holds no role is refused acting in it" "#GS/command/role: You do not hold the role wallet operator" held_run
check "the owner assigns the role, and the person then lists the wallets as the wallet operator" "wallets_listed \\(accepted\\)" \
  bash -c "'$X/roles' assign '$WW' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' '$GOMER' 'wallet operator' > /dev/null && '$X/run' '$WW' wallet.list --signed-in '$GOMER' --role 'wallet operator' --data '$RD' --evidence '$INTO/evidence' --fuel $FUEL"
check "the owner revokes the role, and the next request is refused" "#GS/command/role: You do not hold the role wallet operator" \
  bash -c "'$X/roles' revoke '$WW' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' '$GOMER' 'wallet operator' > /dev/null && '$X/run' '$WW' wallet.list --signed-in '$GOMER' --role 'wallet operator' --data '$RD' --evidence '$INTO/evidence' --fuel $FUEL"
check "an ended appointment assigns nothing" "Only the stakeholder of web_wallet assigns or revokes its roles" \
  bash -c "'$X/roles' end '$WW' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' web_wallet::DPAU_WEB_WALLET > /dev/null && '$X/roles' assign '$WW' --data '$RD' --evidence '$INTO/evidence' --by '$OWNER' '$GOMER' 'wallet operator'; [ \$? -eq 1 ]"
check "web_wallet's store keeps each holding under a keyed reference, and no sign-in name" "^keyed$" \
  bash -c "grep -rq gomer '$RD' && echo plain || echo keyed"
check "the runtime refuses a wallet operator who opens a wallet for themselves (G8), and lets them open one for somebody else" "cases, 0 failed" \
  python3 -I "$T/tests/runtime_cases.py" "$X/run-state-cases" "$WW" "$WD/verification/defects/RUNTIME_DEFECTS.json" --evidence "$INTO/evidence" --fuel $FUEL
check "web_wallet's state cases pass: whose wallets a list shows, in which order and how many, and what a request leaves that arrives twice, stops halfway or meets a forgotten user (SW)" "cases run, 0 failed" \
  "$X/run-state-cases" "$WW" "$WD/verification/STATE_CASES_WEB_WALLET.json" --evidence "$INTO/evidence" --fuel $FUEL
}

stream_shop() {
section "web_shop"
SHP=$TMP/shop
check "web_shop builds from its rules, which their owner approved: a wallet holder joins and owns their orders, a cancelled order stays and frees its unit, and a forgotten customer's orders stay" "^[0-9]+ artifacts and [0-9]+ cases" \
  python3 -I "$RULES/generate.py" build "$SCR" --ri2 "$W" --into "$SHP/0"
check "web_shop's registry and cases are what its rules give" "^the same$" bash -c \
  "diff -r -x .DS_Store '$SHP/0/registry' '$SD/registry' && for f in RUN STORE; do diff '$SHP/0/verification/'\$f'_CASES_WEB_SHOP.json' '$SD/verification/' || exit 1; done; echo the same"
check "it seals, every case runs as its rules say, and each store then holds what the rules leave" "^sealed [0-9a-f]{64}" \
  python3 -I "$RULES/checks/seal_and_run.py" "$W" "$SHP/sealed" "$SHP/0" --store "$INTO"
cp "$SHP"/sealed/web_shop/construction_proposals/*.yaml "$SD/construction_proposals/"
# each view writes an evidence record, and the tool that judges records again reads none about one artifact. So they get a folder of their own
mkdir -p "$TMP/shop_views"
check "the inspector draws each reading view of web_shop as the authoring tool does" "^[0-9]+ views, 0 failed" \
  python3 -I "$T/tests/view_cases.py" "$W/pgc-ri2-snapshot/target/release/inspect" "$INTO/snapshots/signed_federated.0/web_shop/releases/0/binding" "$TMP/shop_views" "$INTO/data/platform/operator.token"
# the owner gives Isha the shopkeeper role; the warehouse role is kept apart from it, so the owner
# cannot give her that too, and gives it to Liam (`3g` §5)
WS=$INTO/snapshots/signed_federated.0/web_shop/releases/0/binding
SRD=$TMP/shop_roles
mkdir -p "$SRD/platform/secrets" && cp "$INTO/data/platform/secrets/web_shop.secret" "$SRD/platform/secrets/" && "$X/activate" "$WS" --data "$SRD" > /dev/null 2>&1
shop_role() { "$X/roles" "$1" "$WS" --data "$SRD" --evidence "$INTO/evidence" --by owner@omnibachi.org "$2" "$3"; }
seat "$WS" web_shop "$SRD" "$INTO/evidence"
check "the owner gives Isha the shopkeeper role" "shopkeeper is assigned" shop_role assign isha.adams@omnibachi.org shopkeeper
check "the owner cannot give Isha the warehouse role, which web_shop keeps apart from the shopkeeper" "keeps apart from warehouse" \
  bash -c "'$X/roles' assign '$WS' --data '$SRD' --evidence '$INTO/evidence' --by owner@omnibachi.org isha.adams@omnibachi.org warehouse; [ \$? -eq 1 ]"
check "the owner gives Liam the warehouse role" "warehouse is assigned" shop_role assign liam.adams@omnibachi.org warehouse
check "the owner cannot give one person both roles web_shop keeps apart, and that person commands nothing in the second (G9)" "cases, 0 failed" \
  python3 -I "$T/tests/runtime_cases.py" "$X/run-state-cases" "$WS" "$SD/verification/defects/RUNTIME_DEFECTS.json" --evidence "$INTO/evidence" --fuel $FUEL
check "web_shop's state cases pass: whose orders a list shows and in which order, and what a request leaves that arrives twice, stops halfway or meets another for the same unit or order (SW)" "cases run, 0 failed" \
  "$X/run-state-cases" "$WS" "$SD/verification/STATE_CASES_WEB_SHOP.json" --evidence "$INTO/evidence" --fuel $FUEL
check "the shop's scenario runs every operation of release 0, and an hour expires each unpaid order" "every operation exercised" \
  "$X/run-scenario" "$WS" "$SD/verification/SCENARIO_WEB_SHOP.json" --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL
}

stream_fun() {
section "web_fun"
FUN=$TMP/fun
GAME=$INTO/snapshots/signed_federated.0/web_fun/releases/0/binding
check "web_fun builds from its rules, which their owner approved: the Collatz game, its two components, and only a person who holds the collatz user role plays" "^[0-9]+ artifacts and [0-9]+ cases" \
  python3 -I "$RULES/generate.py" build "$FCR" --ri2 "$W" --into "$FUN/0"
check "it seals: each component builds and passes its check, and every case runs as its rules say, with the sequence that the rules give" "^sealed [0-9a-f]{64}" \
  python3 -I "$RULES/checks/seal_and_run.py" "$W" "$FUN/sealed" "$FUN/0" --store "$INTO" --package "$TMP/packages/web_fun" --dossier "$FD/dossier"
check "web_fun's registry, components and cases are what its rules give" "^the same$" bash -c \
  "diff -r -x .DS_Store '$FUN/sealed/web_fun/registry' '$FD/registry' && diff -r -x target -x Cargo.lock -x .DS_Store '$FUN/0/implementation' '$FD/implementation' && diff '$FUN/0/verification/RUN_CASES_WEB_FUN.json' '$FD/verification/' && echo the same"
cp "$FUN"/sealed/web_fun/construction_proposals/*.yaml "$FD/construction_proposals/"
check "construction refuses each fault planted in web_fun's artifacts, under the condition it breaks" "^([0-9]+) of \\1 planted mistakes are noticed" \
  python3 -I "$RULES/checks/check_planted.py" "$FCR" "$FD/verification/defects/CONSTRUCTION_DEFECTS_CR_0.yaml" --ri2 "$W" --scratch "$TMP/planted_fun_construction"
check "each mistake planted in web_fun's rules stops the build, and each fault in its components and artifacts is noticed" "^([0-9]+) of \\1 planted mistakes are noticed" \
  python3 -I "$RULES/checks/check_planted.py" "$FCR" "$FD/verification/defects/RULE_DEFECTS_CR_0.yaml" --ri2 "$W" --scratch "$TMP/planted_fun_rules"
check "the game's failed append, second request and request identity cases pass on the sealed binding" "^OK" \
  python3 -I "$FD/verification/check_game.py" "$X" "$GAME"
check "the game's scenario leaves its trail and its result log in data/web_fun" "every operation exercised" \
  "$X/run-scenario" "$GAME" "$FD/verification/SCENARIO_WEB_FUN.json" --data "$INTO/data" --evidence "$INTO/evidence" --fuel $FUEL
}

# the planted mistakes run beside the federation: they read only the change requests, and write
# only to scratch folders
stream_defects() {
section "the planted mistakes of web_contacts, web_wallet and web_shop"
planted() { python3 -I "$RULES/checks/check_planted.py" "$C/$1/dossier/change_requests/$2" "$C/$1/verification/defects/$3.yaml" --ri2 "$W" --scratch "$TMP/planted_$1_$3"; }
check "construction refuses each fault planted in web_contacts' artifacts, under the condition it breaks" "^([0-9]+) of \\1 planted mistakes are noticed" planted web_contacts cr_0 CONSTRUCTION_DEFECTS_CR_0
check "each mistake planted in web_contacts' CR_0 stops the build, and each other fault in its artifacts fails a case or shows in a store" "^([0-9]+) of \\1 planted mistakes are noticed" planted web_contacts cr_0 RULE_DEFECTS_CR_0
check "each mistake planted in web_contacts' CR_1 is noticed the same way" "^([0-9]+) of \\1 planted mistakes are noticed" planted web_contacts cr_1 RULE_DEFECTS_CR_1
check "construction refuses a start path with no trigger, and each other fault planted in web_wallet's artifacts, under the condition it breaks" "^([0-9]+) of \\1 planted mistakes are noticed" planted web_wallet cr_0 CONSTRUCTION_DEFECTS_CR_0
check "each mistake planted in web_wallet's rules stops the build, each other fault in its artifacts is noticed, and a wallet that failed to open stays owed" "^([0-9]+) of \\1 planted mistakes are noticed" planted web_wallet cr_0 RULE_DEFECTS_CR_0
check "construction refuses each planted breach of an event path, a join or a deadline, and each unit that no order may hold" "^([0-9]+) of \\1 planted mistakes are noticed" planted web_shop cr_0 CONSTRUCTION_DEFECTS_CR_0
check "each mistake planted in web_shop's rules stops the build, and each other fault in its artifacts is noticed" "^([0-9]+) of \\1 planted mistakes are noticed" planted web_shop cr_0 RULE_DEFECTS_CR_0
check "the runtime refuses a caller who names another person's record (G3) and a caller who only states their name (G6), and a run that stops halfway leaves nothing (K6)" "cases, 0 failed" \
  python3 -I "$T/tests/runtime_cases.py" "$X/run-state-cases" "$SNAP" "$D/verification/defects/RUNTIME_DEFECTS.json" --evidence "$INTO/evidence" --fuel $FUEL
}

stream_federation() {
section "the web federation"
# the members compose under one manifest in two versions, one for each release of web_contacts:
# version 0 is the mail path, web_contacts' release 0 and web_mail_client; version 1 pins web_contacts'
# release 1, adds web_wallet and web_shop, and states the duty to forget in the federation's
# constitution. The manifest feeds run, deliver and serve an asker
F=$C/web
FM=$INTO/snapshots/federations/web/releases/1/manifest
FM0=$INTO/snapshots/federations/web/releases/0/manifest
WC1=$INTO/snapshots/signed_federated.0/web_contacts/releases/1/binding
MC1=$INTO/snapshots/signed_federated.0/web_mail_client/releases/0/binding
WW1=$INTO/snapshots/signed_federated.0/web_wallet/releases/0/binding
WS1=$INTO/snapshots/signed_federated.0/web_shop/releases/0/binding
check "the federation's ledger checks clean" "ledger: 5 of 5 questions answered" \
  python3 -I "$T/ledger/check_ledger.py" check "$W/pgc-ri2-transformation/catalogs/FEDERATION_LEDGER_TEMPLATE.md" \
  "$F/dossier/CR_1_FULL_FEDERATION_LEDGER_WEB.md" "$F/dossier/FEDERATION_DECISIONS_WEB.md"
check "manifest version 0 seals on the mail path, and version 1 adds the wallet and shop paths and the duty to forget, under four authorities, so it is a federation (SF-14)" "under 4 authorities, so it is a federation" \
  python3 -I "$T/build.py" federation "$F" --workspace "$W" --into "$INTO"
GEN=$(python3 -I -c 'import json,sys; print(next(n["identity"] for n in json.load(open(sys.argv[1])) if n["name"] == "signed_federated.0:binding"))' "$INTO/snapshots/names.json")
check "construction refuses each planted federation defect (F1 to F3, F5 to F10)" "cases, 0 failed" \
  python3 -I "$T/tests/change_cases.py" "$W/pgc-ri2-construction/target/release/construct" "$F/registry" "$INTO/snapshots" "$GEN" "$F/verification/defects/FEDERATION_DEFECTS.json"
check "each start refuses a breach of a promise the platform makes about its roles: the signing key, evidence, connections and links" "^[0-9]+ cases, 0 failed" \
  python3 -I "$T/tests/promise_cases.py" "$X" "$SNAP" "$FM0" --data "$INTO/data"
check "run refuses a release the manifest does not pin" "pins no member whose seal is" \
  bash -c "$X/run $SNAP contacts.list --signed-in owner@omnibachi.org --role 'contacts administrator' --data $TMP/federation_refused --evidence $INTO/evidence --fuel $FUEL --federation $FM 2>&1; true"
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
  grep -q "asking under the manifest" "$d/serve.log" && n=$((n + 1))
  # a person who claims a domain's name gains no member's permission (SF-11)
  curl -s -X POST "http://127.0.0.1:$port/signin" --data-urlencode name=web_contacts | grep -q "names a domain" && n=$((n + 1))
  # a browser that names itself in a cookie names no one: only a session a sign-in link started does
  curl -s -H "Cookie: who=web_mail_client" "http://127.0.0.1:$port/domain?ns=web_mail_client" | grep -q "Email address" && n=$((n + 1))
  kill $spid
  [ $n = 3 ] && echo "serve takes both members, asks under the manifest, refuses a person who claims a domain's name, and ignores a cookie that names one"
}
check "web_mail_client asks web_contacts for the address under the manifest, and the notice's reply completes the registration (SF-11)" \
  "^serve takes both members" federation_probe
# each member's part in the story: a run names who began it and its correlation, across members too
federation_envelopes() {
  local m seals
  for m in web_contacts web_mail_client web_wallet web_shop; do
    seals=$(seal_named "$m.0@signed_federated.0:binding")
    [ $m = web_contacts ] && seals=$seals,$(seal_named "$m.1@signed_federated.0:binding")
    python3 -I "$T/evidence/check_envelopes.py" "$INTO/data/federations/web/$m" $m "$seals" "$PL"/registry/platform-behavior/OPERATING_MODEL/*.yaml || return 1
  done
  echo "4 members keep whole envelopes"
}
check "after the federation's story, each event names who began its run and what correlates it, across the members too" "^4 members keep whole envelopes$" federation_envelopes
check "after the federation's story, web_wallet owes nobody a wallet: every person it enrolled got one of each kind" "^[1-9][0-9]* met, 0 owed, 0 over$" \
  python3 -I "$RULES/duties.py" "$WCR" --ri2 "$W" --data "$INTO/data/federations/web/web_wallet"
# the runtime chooses in which order members take deliveries, how often it relays, and when it notices a
# deadline. The same story has to leave the same records whatever it chooses
varied_probe() {
  local way at pids=''
  one_way() {
    local d=$TMP/varied/$1 m pid
    mkdir -p "$d/data/platform/secrets"
    for m in web_contacts web_mail_client web_wallet web_shop; do cp "$INTO/data/platform/secrets/$m.secret" "$d/data/platform/secrets/"; done
    printf '%s\n' '{"inbox": []}' > "$d/mailbox.json"
    "$X/stand-in" "$d/mailbox.json" --secrets "$d/data/web_mail_client/mailbox.secrets" > "$d/stand-in.log" 2>&1 &
    pid=$!
    for _ in $(seq 1 50); do [ -s "$d/data/web_mail_client/mailbox.secrets" ] && break; sleep 0.1; done
    "$X/run-federation-scenario" "$FM" "$F/verification/SCENARIO_WEB.json" --data "$d/data" --evidence "$INTO/evidence" --fuel $FUEL --vary "$1" > "$d/out.txt" 2>&1
    kill $pid
  }
  for way in plain turned repeated late; do one_way $way & pids="$pids $!"; done
  wait $pids
  for way in plain turned repeated late; do sed "s/^/$way: /" "$TMP/varied/$way/out.txt"; done
  at=$(cat "$TMP"/varied/*/out.txt | grep '^final records: ')
  [ "$(echo "$at" | wc -l | tr -d ' ')" = 4 ] && [ "$(echo "$at" | sort -u | wc -l | tr -d ' ')" = 1 ] && echo "four ways, one result"
}
check "the federation's story leaves the same records when members deliver in another order, twice or late, and a deadline is noticed days later (RT-5)" \
  "^four ways, one result$" varied_probe
# the recovery and privacy cases, each on a store of its own. SF-08, SF-09, SF-10 and SF-27 start on
# manifest version 0 and upgrade to the head manifest. SF-20 accepts KYC, and
# web_wallet enrolls the person, opens their three wallets, and the wallet notice makes them a wallet
# holder. SF-21 rejects KYC, and nothing opens. SF-22 forgets a wallet holder at every member the
# constitution binds, and SF-28 refuses a wallet operator their own wallets
check "the members' recovery, privacy, enrollment and role cases hold, and each open case says why (SF)" "cases, 0 failed" \
  python3 -I "$T/evidence/run_federation_cases.py" "$FM" "$F/verification/CASES_WEB.json" --store "$INTO/snapshots" \
  --work "$TMP/federation_cases" --evidence "$INTO/evidence" --fuel $FUEL --workspace "$W" --token "$INTO/data/platform/operator.token" \
  --secrets "$INTO/data/platform/secrets" --earlier "$FM0"
# one command starts each node from a deployment file. The federation's story runs through the pages, first with
# every member on one node and then on two, and only the deployment file differs (D202)
check "the federation's story leaves the same records on one node and on two, with only the deployment file changed" \
  "^2 deployments, 0 failed" \
  python3 -I "$T/evidence/run_deployment.py" "$F/verification/SCENARIO_WEB.json" "$F/deployment/ONE_NODE.json" "$F/deployment/TWO_NODES.json" \
  --store "$INTO/snapshots" --work "$TMP/deployment" --workspace "$W" --secrets "$INTO/data/platform/secrets" --same-as "$INTO/data/federations/web" --port 7940
# the link: each member on a node of its own, with its own store and key pair, over the encrypted link.
# SF-01 to SF-04 hold as on one platform, and each member refuses a forged post (SF-13, SF-18)
check "each member runs on its own node over the encrypted link: SF-01 to SF-04 hold as on one platform, and each member refuses a forged post (SF-13, SF-18)" "cases, 0 failed" \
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
  give() { "$X/roles" assign "$1" --data "$d/data" --evidence "$INTO/evidence" --by owner@omnibachi.org "$2" "$3" > /dev/null; }
  seat "$WC1" web_contacts "$d/data" "$INTO/evidence" && seat "$WW1" web_wallet "$d/data" "$INTO/evidence" && seat "$WS1" web_shop "$d/data" "$INTO/evidence"
  give "$WC1" owner@omnibachi.org "contacts administrator"
  give "$WW1" gomer.adams@omnibachi.org "wallet operator"
  give "$WS1" isha.adams@omnibachi.org shopkeeper
  give "$WS1" liam.adams@omnibachi.org warehouse
  signin_door "$d/door"
  "$X/serve" "$WC1" "$MC1" "$WW1" "$WS1" --data "$d/data" --evidence "$INTO/evidence" --fuel $FUEL --port $port --federation "$FM" \
    --signin-mail "$d/door/signin.secrets" > "$d/serve.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "$U/" && break; sleep 0.1; done
  # each person signs in by a link the door mails them; staff then act in the roles the owner gave them
  P=$(signin "$U" "$d/door/signin_sent.json" bachi.peachy@omnibachi.org)
  Q=$(signin "$U" "$d/door/signin_sent.json" bachi@omnibachi.org)
  A=$(signin "$U" "$d/door/signin_sent.json" owner@omnibachi.org)
  O=$(signin "$U" "$d/door/signin_sent.json" gomer.adams@omnibachi.org)
  K=$(signin "$U" "$d/door/signin_sent.json" isha.adams@omnibachi.org)
  H=$(signin "$U" "$d/door/signin_sent.json" liam.adams@omnibachi.org)
  txt() { sed 's/<[^>]*>/ /g' | tr -s ' \n' ' '; }
  curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=bachi.peachy@omnibachi.org --data-urlencode in.web_wallet=true | txt | grep -q "Thank you for registering" && n=$((n + 1)) && echo "a person registers through the one server"
  curl -s -H "$Q" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=bachi@omnibachi.org --data-urlencode in.web_wallet=true > /dev/null
  for _ in $(seq 1 100); do [ "$(grep -c 'DBWF_COMPLETE_REGISTRATION: registration_completed' "$d/serve.log")" -ge 2 ] && break; sleep 0.2; done
  [ "$(grep -c 'DBWF_COMPLETE_REGISTRATION: registration_completed' "$d/serve.log")" -ge 2 ] && n=$((n + 1)) && echo "the one server relays the notices and completes both registrations"
  curl -s -H "$A" -X POST "$U/op" --data-urlencode operation=contacts.accept_kyc --data-urlencode in.contact=bachi.peachy@omnibachi.org \
    --data-urlencode "in.kyc_grounds=passport checked" | txt | grep -q "Acting as contacts administrator.*KYC is accepted" && n=$((n + 1)) && echo "Bhash, acting as the contacts administrator, accepts KYC for the first person"
  for _ in $(seq 1 100); do grep -q usd_wallet_opened "$d/serve.log" && grep -q btc_wallet_opened "$d/serve.log" && grep -q eth_wallet_opened "$d/serve.log" && break; sleep 0.2; done
  grep -q usd_wallet_opened "$d/serve.log" && grep -q btc_wallet_opened "$d/serve.log" && grep -q eth_wallet_opened "$d/serve.log" && n=$((n + 1)) && echo "web_wallet enrolls the person and opens three wallets"
  local mine
  mine=$(curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=wallet.my_wallets | txt)
  echo "$mine" | grep -q "Records 3" && echo "$mine" | grep -q ETH && echo "$mine" | grep -q BTC && echo "$mine" | grep -q USD && n=$((n + 1)) && echo "the person sees their own three wallets"
  curl -s -H "$Q" -X POST "$U/op" --data-urlencode operation=wallet.my_wallets | txt | grep -q "Not authorized" && n=$((n + 1)) && echo "a person with no wallet is refused"
  curl -s -H "$P" "$U/domain?ns=web_wallet" | txt | grep -q "My wallets" && n=$((n + 1)) && echo "web_wallet's page offers the person My wallets"
  curl -s -H "$O" -X POST "$U/op" --data-urlencode operation=wallet.list | txt | grep -q "Records 3" && n=$((n + 1)) && echo "the wallet operator sees every wallet"
  grep -rq bachi.peachy "$d/data/web_wallet" || { n=$((n + 1)); echo "web_wallet's store holds no email address"; }
  ask() { local who=$1 op=$2; shift 2; curl -s -H "$who" -X POST "$U/op" --data-urlencode "operation=$op" "$@" | txt; }
  for _ in $(seq 1 100); do grep -q 'DBWF_COMPLETE_WALLET_NOTICE: wallet_notice_sent' "$d/serve.log" && break; sleep 0.2; done
  ask "$K" shop.add_item --data-urlencode in.title=Teapot --data-urlencode in.price=2400 | grep -q "The item is listed" &&
    ask "$K" shop.add_unit --data-urlencode in.item=1 --data-urlencode in.barcode=T-001 | grep -q "The unit is on the shelf" && n=$((n + 1)) && echo "the shopkeeper lists an item and shelves a unit"
  ask "$P" shop.join_shop | grep -q "Welcome to the shop" && n=$((n + 1)) && echo "a wallet holder joins the shop"
  ask "$Q" shop.join_shop | grep -q "Only a person who holds a wallet may join" && n=$((n + 1)) && echo "a person with no wallet cannot join the shop"
  # a person moves to a new address: it counts once they sign in with it and confirm it (D209)
  local old=bachi@omnibachi.org new=bachi+new@omnibachi.org N
  ask "$Q" contacts.change_email --data-urlencode in.contact=$old --data-urlencode in.waiting_email=$new | grep -q "Until then, nothing changes" &&
    ask "$Q" contacts.view --data-urlencode in.contact=$old | grep -qF "$new" && n=$((n + 1)) && echo "a person asks for a new address, and sees it wait on their contact's page"
  N=$(signin "$U" "$d/door/signin_sent.json" $new)
  ask "$N" contacts.view --data-urlencode in.contact=$old | grep -q "Not authorized" &&
    ask "$H" contacts.confirm_email --data-urlencode in.contact=$old | grep -q "Not authorized" &&
    ask "$N" contacts.confirm_email --data-urlencode in.contact=$old | grep -q "Your email address is changed" &&
    ask "$N" contacts.view --data-urlencode in.contact=$new | grep -q "Contact viewed" && n=$((n + 1)) && echo "only whoever signed in with the new address confirms it, and only then does it open the contact"
  same() { ask "$N" "$@" | sed -E 's/[0-9a-f]{64}//g'; }
  [ -n "$(same contacts.view --data-urlencode in.contact=bachi.peachy@omnibachi.org)" ] &&
    [ "$(same contacts.view --data-urlencode in.contact=bachi.peachy@omnibachi.org)" = "$(same contacts.view --data-urlencode in.contact=nobody@omnibachi.org)" ] &&
    [ "$(same contacts.forget --data-urlencode in.contact=bachi.peachy@omnibachi.org)" = "$(same contacts.forget --data-urlencode in.contact=nobody@omnibachi.org)" ] && n=$((n + 1)) && echo "the page about another person's contact and the page about no contact are the same"
  ask "$P" shop.place_order --data-urlencode in.unit=1 | grep -q "The unit is ordered for you" &&
    ask "$P" shop.pay_order --data-urlencode in.order=1 | grep -q "The order is paid" &&
    ask "$H" shop.pick_order --data-urlencode in.order=1 | grep -q "The order is picked" && n=$((n + 1)) && echo "the person orders and pays, and the warehouse picks"
  for _ in $(seq 1 50); do ask "$P" shop.my_orders | grep -q shipped && break; sleep 0.2; done
  ask "$P" shop.my_orders | grep -q shipped && n=$((n + 1)) && echo "the shop ships the order, and the person sees it in My orders"
  grep -rq bachi.peachy "$d/data/web_shop" || { n=$((n + 1)); echo "web_shop's store holds no email address"; }
  # each holding sits under the member's own reference for the person, never their sign-in name
  python3 -I "$T/evidence/show_store.py" "$d"/data/*/ | grep -Eq "owner@omnibachi|gomer|isha|liam" || { n=$((n + 1)); echo "no store keeps a staff member's sign-in name"; }
  # the owner manages every holding on one page, and the platform still checks each change (D154)
  people() { local who=$1; shift; curl -s -H "$who" -X POST "$U/people" "$@" | txt; }
  curl -s -H "$A" "$U/" | grep -q 'href="/people">People and roles<' && n=$((n + 1)) && echo "the owner's pages link to People and roles"
  people "$A" --data-urlencode domain=web_shop --data-urlencode principal=isha.adams@omnibachi.org --data-urlencode role=warehouse --data-urlencode do=assign \
    | grep -q "keeps apart from warehouse" && n=$((n + 1)) && echo "the page refuses Isha the warehouse role, which web_shop keeps apart from the shopkeeper"
  people "$K" --data-urlencode domain=web_shop --data-urlencode principal=isha.adams@omnibachi.org --data-urlencode role=warehouse --data-urlencode do=assign \
    | grep -q "You are not the stakeholder of web_shop" && n=$((n + 1)) && echo "a person who owns no domain changes no holding"
  people "$A" --data-urlencode domain=web_shop --data-urlencode principal=isha.adams@omnibachi.org --data-urlencode role=shopkeeper --data-urlencode do=revoke \
    | grep -q "shopkeeper is revoked" && ask "$K" shop.add_item --data-urlencode in.title=Kettle --data-urlencode in.price=1800 | grep -q "Not authorized" \
    && n=$((n + 1)) && echo "once the owner revokes Isha's shopkeeper role on the page, her next request is refused"
  kill $pid $sp $DOOR
  echo "front door: $n of 23"
}
check "one server runs the four members, and a person who signed in once sees only their own wallets and orders, under web_contacts' reference for them (D138, D139, D147). A new address counts once its owner proves it (D209)" "^front door: 23 of 23$" front_door

}

stream_web() {
section "the web interface"
# a person and the administrator use the system as people do: through its pages, on a fresh store
web_probe() {
  local d=$TMP/web port=7993 n=0 pid P A
  local U=http://127.0.0.1:$port C="domain?ns=web_contacts" R=$INTO/snapshots/signed_federated.0/web_contacts/releases/1/binding
  mkdir -p "$d/data/platform/secrets"
  cp "$INTO/data/platform/secrets/web_contacts.secret" "$d/data/platform/secrets/"
  # the server changes no store, so it refuses one that activation has not brought in line (decision 7)
  "$X/serve" "$R" --data "$d/data" --evidence "$d/evidence" --fuel $FUEL --port $port 2>&1 | grep -q "is not ready" && n=$((n + 1)) && echo "the server refuses a store no activation readied"
  "$X/activate" "$R" --data "$d/data" > "$d/activate.log" 2>&1
  seat "$R" web_contacts "$d/data" "$d/evidence"
  "$X/roles" assign "$R" --data "$d/data" --evidence "$d/evidence" --by owner@omnibachi.org owner@omnibachi.org "contacts administrator" > /dev/null
  signin_door "$d/door"
  "$X/serve" "$R" --data "$d/data" --evidence "$d/evidence" --fuel $FUEL --port $port --signin-mail "$d/door/signin.secrets" > "$d/serve.log" 2>&1 &
  pid=$!
  for _ in $(seq 1 50); do curl -s -o /dev/null "$U/" && break; sleep 0.1; done
  P=$(signin "$U" "$d/door/signin_sent.json" bachi@omnibachi.org)
  A=$(signin "$U" "$d/door/signin_sent.json" owner@omnibachi.org)
  curl -s "$U/" | grep -q 'href="/domain?ns=web_contacts">Web contacts<' && n=$((n + 1)) && echo "the splash page lists each domain the server serves"
  curl -s "$U/$C" | grep -q "Sign in" && n=$((n + 1)) && echo "a stranger is asked to sign in"
  curl -s -H "$P" "$U/$C" | grep -q ">Register<" && n=$((n + 1)) && echo "a person's page offers Register"
  curl -s -H "$P" "$U/$C" | grep -q ">List<" || { n=$((n + 1)); echo "a person's page offers no List"; }
  curl -s -H "$P" "$U/op?name=contacts.register" | grep -q '<select name="in.web_wallet"><option value="false" selected>No' && n=$((n + 1)) && echo "the web wallet entry is a Yes/No choice set to No"
  curl -s -H "$P" -X POST "$U/op" --data-urlencode operation=contacts.register --data-urlencode in.first_name=Bachi \
    --data-urlencode in.current_email=bachi@omnibachi.org --data-urlencode in.web_wallet=true \
    | grep -q "Thank you for registering. We will send another email after a wallet is set up." && n=$((n + 1)) && echo "the form registers Bachi, with the wallet message"
  curl -s -H "$A" "$U/view?domain=web_contacts&file=contacts" | grep -q "bachi@omnibachi.org" && n=$((n + 1)) && echo "the administrator's view holds Bachi"
  curl -s -H "$A" "$U/$C" | grep -q ">List<" && n=$((n + 1)) && echo "the administrator's page offers List, in the role the owner gave them"
  curl -s -H "$P" "$U/view?domain=web_contacts&file=contacts" | grep -q "may not read this view" && n=$((n + 1)) && echo "a person may not read the view"
  curl -s -H "$A" "$U/view?domain=web_contacts&file=contacts.store" | grep -q "may not read this view" && n=$((n + 1)) && echo "no page opens a file of the store, the administrator's neither"
  # a link works once, and a forged one signs no one in
  curl -s "$U/signin?token=forged" | grep -q "expired or was used" && n=$((n + 1)) && echo "a forged link signs no one in"
  # the page decides nothing: one request through the page, and the same request straight to the runtime,
  # leave the same decision. The person's page hides List, and the runtime alone refuses it
  same_decision() {
    local cookie=$1 who=$2 role=$3 before=$d/before.txt
    ls "$d/evidence" > "$before"
    curl -s -H "$cookie" -X POST "$U/op" --data-urlencode operation=contacts.list > /dev/null
    ls "$d/evidence" | grep -vxFf "$before" > "$d/new.txt"
    # the direct run adds to the same evidence, since a start refuses a chain with a record missing
    ls "$d/evidence" > "$before"
    "$X/run" "$R" contacts.list --signed-in "$who" ${role:+--role "$role"} --data "$d/data" --evidence "$d/evidence" --fuel $FUEL > "$d/direct.log" 2>&1
    ls "$d/evidence" | grep -vxFf "$before" > "$d/direct.txt"
    python3 -I -c 'import json, pathlib, sys
def decided(files):
    # a start first publishes again what an earlier commit owes, so only the decisions on this operation count
    out = [json.loads(f.read_text()).get("determinative") for f in files]
    return {json.dumps({k: v for k, v in d.items() if k != "run"}, sort_keys=True) for d in out
            if d and any(e["element"] == "web_contacts::DBWF_LIST_CONTACTS" for e in d["closure"])}
d = pathlib.Path(sys.argv[1])
page, direct = decided(d / "evidence" / n for n in (d / "new.txt").read_text().split()), decided(d / "evidence" / n for n in (d / "direct.txt").read_text().split())
sys.exit(0 if len(page) == 1 and page == direct and json.loads(*page)["consequence"] == sys.argv[2] else 1)' "$d" "$4"
  }
  same_decision "$P" bachi@omnibachi.org "" refused_by_rule && n=$((n + 1)) && echo "a request the page hides reaches the runtime, which refuses and records it as it does a direct one"
  same_decision "$A" owner@omnibachi.org "contacts administrator" admitted && n=$((n + 1)) && echo "a request the page offers leaves the decision a direct one leaves"
  kill $pid $DOOR
  echo "web: $n of 14"
}
check "a person registers through the pages, only the administrator reads the contacts view, and the page decides nothing the runtime does not" "^web: 14 of 14$" web_probe

}

stream_release() {
section "the release test: two test changes on web_contacts' CR_0"
# the test changes stay out of web_contacts' history. Each stands on a copy of CR_0. The first adds a phone
# number and a note, and the second only the phone number. Sealed one after the other in a store of
# their own, the second retires the note
RT=$TMP/release_test
python3 -I "$T/build.py" platform "$PL" --workspace "$W" --into "$RT/into" > /dev/null
test_change() {
  mkdir -p "$RT/$1"
  cp -R "$CRS_WC/cr_0" "$D/verification/release_tests/$1/cr_1" "$RT/$1/"
  python3 -I "$RULES/generate.py" build "$RT/$1/cr_1" --ri2 "$W" --into "$RT/built_$1" --trial
}
python3 -I "$RULES/generate.py" build "$CRS_WC/cr_0" --ri2 "$W" --into "$RT/built_0" --trial > /dev/null
check "the first test change builds: a phone number, and a note" "^[0-9]+ artifacts and [0-9]+ cases" test_change with_note
check "the second test change builds: the phone number alone" "^[0-9]+ artifacts and [0-9]+ cases" test_change without_note
# no rule of web_contacts can start on another member's event, so the event path of F4 stands in the artifact alone
python3 -I - "$RT/built_with_note/registry/domain-behavior/ATOMIC_WORKFLOW/DBWF_ADD_NOTE.yaml" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
text = p.read_text()
for before, path in (("  GS:\n", """    - path: event_wallet_opened
      event:
        event: "web_wallet::DBWF_OPEN_WALLET#EV/wallet_opened"
        inputs:
          - {input: text, value: A wallet opened.}
"""), ("  ST:\n", "    - {path: event_wallet_opened, reason: a note says that a wallet opened}\n")):
    assert text.count(before) == 1
    text = text.replace(before, path + before)
p.write_text(text)
PY
check "release 1 adds the phone number and the note, release 2 retires the note, and the cases of all three pass" "^sealed [0-9a-f]{64}" \
  python3 -I "$RULES/checks/seal_and_run.py" "$W" "$RT/sealed" "$RT/built_0" "$RT/built_with_note" "$RT/built_without_note" --store "$RT/into"
RS=$RT/into/snapshots/signed_federated.0/web_contacts/releases
R1S=$RS/1/binding
R2S=$RS/2/binding
LISTS=(contacts.list --signed-in owner@omnibachi.org --role "contacts administrator" --data "$RT/data" --evidence "$RT/evidence" --fuel $FUEL)
mkdir -p "$RT/data/platform/secrets"
cp "$RT/into/data/platform/secrets/web_contacts.secret" "$RT/data/platform/secrets/"
check "the scenario fills release 0's store" "every operation exercised" "$X/run-scenario" "$RS/0/binding" "$D/verification/SCENARIO_WEB_CONTACTS.json" --data "$RT/data" --evidence "$RT/evidence" --fuel $FUEL
check "release 1 refuses the store until activation migrates it" "runs UPDATE_RECORD_TYPE first" "$X/run" "$R1S" "${LISTS[@]}"
STORE=$RT/data/web_contacts
check "readiness at release 1 reports UPDATE_RECORD_TYPE on the contact, and changes nothing (SW-12)" "^unchanged: .*contact: activation gives updated" bash -c \
  "b=\$(cat $STORE/* | shasum -a 256); r=\$($X/ready $R1S --data $RT/data); a=\$(cat $STORE/* | shasum -a 256); [ \"\$b\" = \"\$a\" ] && echo \"unchanged: \$(echo \$r)\""
EXPECT=$("$X/ready" "$R1S" --data "$RT/data" | sed -n 's/^activate with //p')
check "activation refuses a revision the operator did not approve" "the operator approved revision 0" bash -c "$X/activate $R1S --data $RT/data --expect web_contacts=0 2>&1; true"
check "activation at the approved revision calls UPDATE_RECORD_TYPE on the contact" "PBSW_UPDATE_RECORD_TYPE web_contacts contact: updated" "$X/activate" "$R1S" --data "$RT/data" $EXPECT
check "every contact holds the new phone field, and the type is at revision 2" "^migrated 5 of 5, type revision 2$" \
  bash -c "python3 -I $T/evidence/show_store.py $RT/data/web_contacts | python3 -I -c 'import json,sys; d=json.load(sys.stdin); r=d[\"records\"][\"contact\"]; n=sum(1 for v in r.values() if v.get(\"phone\")==\"\"); print(\"migrated %d of %d, type revision %d\" % (n, len(r), d[\"types\"][\"contact\"][\"revision\"]))'"
check "READ_RECORD_TYPE answers the contact's definition at revision 2" "PBSW_READ_RECORD_TYPE web_contacts contact: found" "$X/ready" "$R1S" --data "$RT/data" --type web_contacts.contact --revision 2
check "READ_RECORD_TYPE finds no revision 1, which the store no longer holds" "PBSW_READ_RECORD_TYPE web_contacts contact: not_found" "$X/ready" "$R1S" --data "$RT/data" --type web_contacts.contact --revision 1
check "release 1 serves the migrated store" "contacts_listed" "$X/run" "$R1S" "${LISTS[@]}"
check "release 0 refuses the migrated store" "runs UPDATE_RECORD_TYPE first" "$X/run" "$RS/0/binding" "${LISTS[@]}"
check "readiness refuses to take the store back to release 0" "does not succeed the release that established it" bash -c "$X/ready $RS/0/binding --data $RT/data 2>&1; true"
cp -R "$RT/data" "$RT/noted"
check "the administrator adds a note at release 1, in a copy of the store" "note_added" \
  "$X/run" "$R1S" contacts.add_note --signed-in owner@omnibachi.org --role "contacts administrator" --data "$RT/noted" --evidence "$RT/evidence" --fuel $FUEL "text=Call back on Monday."
check "readiness at release 2 refuses to retire the note while one remains" "1 of its records remain" bash -c "$X/ready $R2S --data $RT/noted 2>&1; true"
check "readiness at release 2 reports DELETE_RECORD_TYPE on the note" "note: activation gives retired" "$X/ready" "$R2S" --data "$RT/data"
EXPECT2=$("$X/ready" "$R2S" --data "$RT/data" | sed -n 's/^activate with //p')
check "activation at release 2 retires the note" "PBSW_DELETE_RECORD_TYPE web_contacts note: retired" "$X/activate" "$R2S" --data "$RT/data" $EXPECT2
check "READ_RECORD_TYPE refuses the note, which release 2 does not seal" "seals no such record type" bash -c "$X/ready $R2S --data $RT/data --type web_contacts.note 2>&1; true"
check "release 2 serves the store" "contacts_listed" "$X/run" "$R2S" "${LISTS[@]}"
seal_of() { python3 -I -c 'import json,sys; print(next(n["identity"] for n in json.load(open(sys.argv[1])) if n["name"] == sys.argv[2]))' "$RT/into/snapshots/names.json" "$1"; }
RGEN=$(seal_of signed_federated.0:binding)
R0H=$(seal_of web_contacts.0@signed_federated.0:binding)
check "construction seals a proposal again as the same snapshot, and refuses a second head" "^2 cases, 0 failed" \
  python3 -I "$T/tests/head_cases.py" "$W/pgc-ri2-construction/target/release/construct" "$RT/sealed/web_contacts" "$RT/into/snapshots" "$W/component_cache" \
  WEB_CONTACTS_2_BINDING registry/domain-binding/DOMAIN_IDENTIFICATION/DEID_PERSON.yaml "within 15 minutes" "within 20 minutes"
check "construction refuses a manifest that lists release 1 and no subscription for the event it takes (F4)" "cases, 0 failed" \
  python3 -I "$T/tests/change_cases.py" "$W/pgc-ri2-construction/target/release/construct" "$C/web/registry" "$RT/into/snapshots" "$RGEN" "$C/web/verification/defects/MEMBER_EVENT_DEFECTS.json"
check "construction refuses a release that breaks stored records (S14), and a domain's change to the platform (P6)" "cases, 0 failed" \
  python3 -I "$T/tests/change_cases.py" "$W/pgc-ri2-construction/target/release/construct" "$RT/built_with_note/registry" "$RT/into/snapshots" "$R0H" "$D/verification/defects/RELEASE_DEFECTS.json"

}

stream_packages() {
section "the release packages of web_contacts and web_fun"
local d p pids=''
for d in web_contacts web_fun; do
  for p in "$TMP/packages/$d"/*/; do
    python3 -I "$T/tests/release_cases.py" "$W/pgc-ri2-snapshot/target/release/inspect" "$X/run-cases" "$p" --fuel 1000000000 --trust "$TRUSTED" --ri2 "$W" \
      > "$TMP/packages/$d.$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["name"].split("@")[0].rsplit(".")[-1])' "$p/release.json").txt" 2>&1 & pids="$pids $!"
  done
done
wait $pids
check "web_contacts' release 0 verifies, runs from an empty folder and traces every artifact to its rules, its rules give it again, and each altered copy is refused" "^[1-9][0-9]* cases, 0 failed" cat "$TMP/packages/web_contacts.0.txt"
check "web_contacts' release 1 does the same beside release 0, and falls with it" "^[1-9][0-9]* cases, 0 failed" cat "$TMP/packages/web_contacts.1.txt"
check "web_fun's release 0 does the same with its two components" "^[1-9][0-9]* cases, 0 failed" cat "$TMP/packages/web_fun.0.txt"
}

stream_format() {
# the format the platform does not declare, the answer to C3-4 that picks it, and a file it keeps
local other=sqlite answer='SQLite databases' held=contacts.db
if grep -q '^  format: sqlite$' "$PL"/registry/platform-behavior/STORAGE/*.yaml; then other=json answer='JSON files' held=contacts.store.json; fi
section "the other store format: web_contacts on a platform that declares $other"
# a copy of the platform gives that answer, and seals into a store of its own. Each program reads the
# format from the release it runs, so nothing else changes
OF=$TMP/other_format
OP=$OF/pgc-ri2-platforms/platforms/signed_federated
mkdir -p "$OF/pgc-ri2-platforms"
cp -R "$W/pgc-ri2-platforms/platforms" "$W/pgc-ri2-platforms/registry" "$OF/pgc-ri2-platforms/"
rm -rf "$OP"/implementation/*/target
check "the runtime's tests, which ran on JSON files above, pass on SQLite databases too" "test result: ok" bash -c "cd $W/pgc-ri2-execution && PGC_RI2_TEST_STORE=sqlite cargo test --release -q -p pgc-ri2-runtime"
printf '%s\n' "$answer" > "$OF/answer.yaml"
python3 -I "$T/tests/answer.py" set "$OP/dossier/CR_0_FULL_PLATFORM_LEDGER_SIGNED_FEDERATED.md" "$OP/dossier/PLATFORM_DECISIONS_SIGNED_FEDERATED.md" C3-4 "$OF/answer.yaml" > /dev/null
check "the platform seals with the other answer to C3-4" "^genesis [0-9a-f]{64}" python3 -I "$T/build.py" platform "$OP" --workspace "$W" --into "$OF/into"
check "release 0 seals there, every case passes, and each store holds what the rules leave" "^sealed [0-9a-f]{64}" \
  python3 -I "$RULES/checks/seal_and_run.py" "$W" "$OF/sealed" "$TMP/contacts/0" --store "$OF/into"
OB=$OF/into/snapshots/signed_federated.0/web_contacts/releases/0/binding
check "the state cases pass there (SW)" "cases run, 0 failed" "$X/run-state-cases" "$OB" "$D/verification/STATE_CASES_WEB_CONTACTS.json" --evidence "$OF/into/evidence" --fuel $FUEL
check "a run that stops halfway leaves nothing there (K6)" "cases, 0 failed" \
  python3 -I "$T/tests/runtime_cases.py" "$X/run-state-cases" "$OB" "$D/verification/defects/RUNTIME_DEFECTS.json" --evidence "$OF/into/evidence" --fuel $FUEL
check "the scenario leaves its store in the other format, and it reads back whole" "^$other: [1-9][0-9]* records$" bash -c \
  "'$X/run-scenario' '$OB' '$D/verification/SCENARIO_WEB_CONTACTS.json' --data '$OF/into/data' --evidence '$OF/into/evidence' --fuel $FUEL > /dev/null && ls '$OF/into/data/web_contacts' | grep -q '^$held$' && python3 -I '$T/evidence/show_store.py' '$OF/into/data/web_contacts' | python3 -I -c 'import json,sys; print(\"$other: %d records\" % sum(map(len, json.load(sys.stdin)[\"records\"].values())))'"
check "one server refuses releases whose platforms keep their stores in different formats, and makes no store" "so one process cannot run both" bash -c \
  "! '$X/serve' '$OB' '$INTO/snapshots/signed_federated.0/web_fun/releases/0/binding' --data '$OF/both' --evidence '$OF/both/evidence' --fuel $FUEL && [ ! -e '$OF/both' ]"
}

section_end
SECT=""
spawn platform stream_platform
spawn contacts stream_contacts
spawn mail stream_mail
spawn wallet stream_wallet
spawn shop stream_shop
spawn fun stream_fun
join_streams platform contacts mail wallet shop fun
spawn federation stream_federation
spawn defects stream_defects
spawn web stream_web
spawn release stream_release
spawn packages stream_packages
spawn format stream_format
join_streams federation defects web release packages format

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

section "the inspector over every release"
# the test opens the pages of all systems over the store that this run sealed, with a token and an evidence folder of its own
mkdir -p "$TMP/store_views"
check "the inspector's pages of all systems open over every release, and each shows what the releases hold" "^test result: ok\. 1 passed" \
  env RI2_STORE="$INTO/snapshots" RI2_TEMP="$TMP/store_views" bash -c "cd $W/pgc-ri2-snapshot && cargo test --release -q -p pgc-ri2-snapshot-inspector store_views -- --ignored"

section "the measures"
check "each rule of the model has its rows and laws, and holds, or names what it waits for" "^122 rules of the model: " \
  python3 -I "$T/lanes/check_model_rules.py" "$W/pgc-ri2-transformation/catalogs/MODEL_RULES.md" "$W/pgc-ri2-transformation/catalogs/COHERENCE_LAWS.md" "$W/pgc-ri2-platforms/registry/platform-policy/PLATFORM_CONSTITUTION" --view "$TMP/model_rules.md"
sed 's/^/      /' "$TMP/out/$STREAM-$NCHK.txt"
check "every evidence record this regression wrote holds only the fields the evidence content rule lists (EV-5)" "^[1-9][0-9]* records, 0 misses" \
  python3 -I "$T/evidence/check_records.py" "$W/pgc-ri2-platforms/registry" "$INTO/evidence"
check "every decision this regression recorded follows again from its record and the sealed snapshot, and each planted alteration shows (SM-12)" "judged again, 0 misses; [1-9][0-9]* planted alterations, 0 escaped" \
  python3 -I "$T/evidence/rejudge_records.py" "$INTO/snapshots" "$INTO/evidence" --plant
check "every planted defect is refused and every removed rule noticed" "^escapes: 0 unplanned" \
  python3 -I "$T/tests/measures.py" "$W/pgc-ri2-transformation/catalogs/COHERENCE_LAWS.md" "$TMP/out" --repeats format \
  --defects "$F/verification/defects/FEDERATION_DEFECTS.json" "$F/verification/defects/MEMBER_EVENT_DEFECTS.json" "$D/verification/defects/RELEASE_DEFECTS.json" "$D/verification/defects/RUNTIME_DEFECTS.json" "$WD/verification/defects/RUNTIME_DEFECTS.json" "$SD/verification/defects/RUNTIME_DEFECTS.json"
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
