#!/usr/bin/env bash
# Build RI-2 from what people write, and run every conformance case.
#
#   bash pgc-ri2-conformance/conform.sh           build into a scratch folder; the workspace stays as it is
#   bash pgc-ri2-conformance/conform.sh --clean   move the workspace's snapshots/, evidence/ and data/ aside,
#                                                 then build them fresh in the workspace
#   add --verbose to either                       print a line for every check, not one for each section
#
# The suite covers the domains its CRs have reached, one at a time, in dependency order. It now
# holds web_contacts, web_mail_client, web_wallet, web_shop and web_fun, each standalone. Each change is a parent contract,
# one child contract per workflow and their translation
# (pgc-ri2-transformation/catalogs/CR_AUTHORING_GUIDELINES.md).
#
# The script builds and tests the three machine workspaces and seals both platforms' genesis. Then
# it checks web_contacts' contracts: they read clean, every name survives edits to them, and the
# check report finds no problem. It builds release 0 (pgc-ri2-transformation/tools/build.py), which
# regenerates every generated file in place, seals each proposal and runs the run cases. Then it runs
# the checks the build leaves out: the planted build defects, the refusals of a stale projection and
# of a missing, wrong or outdated approval, the state cases (SW) and the scenario. web_mail_client
# then checks and builds the same way, and its run cases run against the stand-in mail server.
# web_wallet checks and builds the same way, and its enrollment opens three wallets. web_shop
# follows, and only a recorded customer, who holds a wallet, may order.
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

usage() { echo "usage: conform.sh [--clean] [--verbose]"; exit 2; }
MODE=scratch
VERBOSE=0
for a in "$@"; do
  case "$a" in
    --clean) MODE=clean ;;
    --verbose) VERBOSE=1 ;;
    *) usage ;;
  esac
done

W=$(cd "$(dirname "$0")/.." && pwd)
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
check "release 3 builds on release 2 from CR_3, the shop path, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$D" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/releases3" \
  --change "$D/dossier/CR_3_DIFF_WEB_CONTACTS.md" --predecessor "$R2"
check "construction refuses each planted build defect" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $DC0 $PL $W $D/verification/defects/BUILD_DEFECTS.json"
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
check "web_mail_client's release 1 builds on release 0 from CR_1, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$MD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/mail_releases" \
  --change "$MD/dossier/CR_1_DIFF_WEB_MAIL_CLIENT.md" --predecessor "$MR0"

section "web_wallet"
WD=$C/web_wallet
CRW=$WD/dossier/change_requests/cr_0/CR_0_PARENT_WEB_WALLET.md
check "web_wallet's CR_0 contracts read clean: every clause carries a permanent name" "clauses in 9 contracts" \
  python3 -I "$T/change_request/contract.py" "$CRW"
check "every web_wallet name survives a new note, heading, message and refusal" "contract cases: 7 run, 0 failed" \
  python3 -I "$T/tests/contract_cases.py" "$WD" open_wallet rule.valid_kind
check "web_wallet's CR_0 checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CRW" "$W" "$TMP/carry_wallet"
check "web_wallet's release 0 builds from CR_0: enrollment opens one ETH, one BTC and one USD wallet, a person lists their own, and a forget deletes the user" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$WD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/wallet_releases"
check "construction refuses a request or event path with no grant, and a grant whose condition its constitution lacks" "cases, 0 failed" \
  bash -c "cd $W/pgc-ri2-transformation && python3 -I tools/tests/build_cases.py $WD $PL $W $WD/verification/defects/BUILD_DEFECTS.json"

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
SR0=$TMP/shop_releases/$(ls "$TMP/shop_releases" | head -1)
check "web_shop's release 1 builds on release 0 from CR_1: a wallet holder joins and owns their orders, the same as a build from scratch" "from scratch: the same executable snapshot" \
  python3 -I "$T/build.py" domain "$SD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/shop_releases1" \
  --change "$SD/dossier/CR_1_DIFF_WEB_SHOP.md" --predecessor "$SR0"

section "web_fun"
FD=$C/web_fun
CRF=$FD/dossier/change_requests/cr_0/CR_0_PARENT_WEB_FUN.md
check "web_fun's CR_0 contracts read clean: every clause carries a permanent name" "clauses in 2 contracts" \
  python3 -I "$T/change_request/contract.py" "$CRF"
check "every web_fun name survives a new note, heading, message and refusal" "contract cases: 7 run, 0 failed" \
  python3 -I "$T/tests/contract_cases.py" "$FD" compute_sequence rule.valid_start
check "web_fun's CR_0 checks clean" " 0 problems" \
  python3 -I "$T/change_request/check_cr.py" "$CRF" "$W" "$TMP/carry_fun"
check "web_fun's release 0 builds from CR_0: the Collatz game runs its 28 cases, the planted loop included" "^release [0-9a-f]{64}" \
  python3 -I "$T/build.py" domain "$FD" --platform "$PL" --workspace "$W" --into "$INTO" --package "$TMP/fun_releases"
check "the game's failed append, second request and request identity cases pass on the sealed binding" "^OK" \
  python3 -I "$FD/verification/check_game.py" "$X" "$INTO/snapshots/local_unsigned.0/web_fun/releases/0/binding"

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
  --defects "$D/verification/defects/BUILD_DEFECTS.json" "$WD/verification/defects/BUILD_DEFECTS.json"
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
