#!/usr/bin/env bash
# Run the web federation for people to use through their browser.
#
#   pgc-ri2-conformance/testdrive.sh                   start on the stores the last drive left
#   pgc-ri2-conformance/testdrive.sh --fresh           start again on the seed
#   pgc-ri2-conformance/testdrive.sh --empty           start on empty stores
#   pgc-ri2-conformance/testdrive.sh --gmail [--fresh] use a real Gmail mailbox in place of the stand-in
#
# The first drive starts on the seed: the stores the federation's scenario left in
# data/federations/web/, with the ten people of the cast registered, their KYC decided, wallets
# opened, shop stock and orders. A drive keeps every change people make, until --fresh or --empty.
#
# One node runs the four members manifest version 1 pins, at http://127.0.0.1:7879/, as the default
# deployment file, web/deployment/ONE_NODE.json, says (D202). Between requests it relays and delivers,
# so a registration completes and KYC opens the wallets on their own. The stores live in data/drive/. Ctrl-C stops everything.
#
# Mail. By default a stand-in mail server serves the mailbox owner's inbox, which starts with three
# letters from the cast. Mail sent to the mailbox's own address lands in its inbox, and every
# message it sends, each notice and wallet announcement included, goes to data/drive/mail_sent.json.
# With --gmail, web_mail_client reaches a real Gmail mailbox: the inbox is real, and each notice
# reaches the person's real address. The first --gmail drive asks for your name, Gmail address and
# app password, and keeps them in data/platform/gmail.secrets, readable by you alone. Delete that
# file to set the mailbox up again.
#
# A person signs in once, by email address. web_wallet sees them only under web_contacts' reference
# for them (D138), so it shows them their own wallets and never learns who they are. web_shop does the same for a
# person who holds a wallet (D147).
#
# It reads the store conform.sh --clean writes, so run that first. STORE, EVIDENCE and DATA override
# the workspace's snapshots/, evidence/ and data/drive.
set -u
W=$(cd "$(dirname "$0")/.." && pwd)
X=$W/pgc-ri2-execution/target/release
STORE=${STORE:-$W/snapshots}
EVIDENCE=${EVIDENCE:-$W/evidence}
DATA=${DATA:-$W/data/drive}
SECRETS=${SECRETS:-$W/data/platform/secrets}
GUIDE=$W/pgc-ri2-conformance/testdrive.txt
PORT=7879
FM=$STORE/federations/web/releases/1/manifest
RELEASES=(
  "$STORE/signed_federated.0/web_contacts/releases/1/binding"
  "$STORE/signed_federated.0/web_mail_client/releases/0/binding"
  "$STORE/signed_federated.0/web_wallet/releases/0/binding"
  "$STORE/signed_federated.0/web_shop/releases/0/binding"
)

SEED=$W/data/federations/web
GMAIL=no SEEDED=yes
for a in "$@"; do
  case "$a" in
    --fresh) rm -rf "$DATA" ;;
    --empty) rm -rf "$DATA"; SEEDED=no ;;
    --gmail) GMAIL=yes ;;
    *) echo "usage: testdrive.sh [--gmail] [--fresh | --empty]"; exit 2 ;;
  esac
done
GMAIL_SECRETS=$W/data/platform/gmail.secrets
for r in "$FM" "${RELEASES[@]}"; do
  [ -d "$r" ] || { echo "testdrive.sh: $r is missing; run conform.sh --clean first"; exit 1; }
done
if [ ! -d "$DATA" ]; then
  mkdir -p "$DATA/platform/secrets"
  # the seed: the stores the federation's scenario left, ten people with their contacts, KYC
  # decisions, wallets, shop stock and orders, and the roles the scenario assigned
  if [ $SEEDED = yes ]; then
    [ -f "$SEED/SCENARIO_REPORT.md" ] || { echo "testdrive.sh: $SEED holds no scenario's stores; run conform.sh --clean first"; exit 1; }
    for m in platform web_contacts web_mail_client web_wallet web_shop; do cp -R "$SEED/$m" "$DATA/"; done
    for m in web_contacts web_mail_client web_wallet web_shop; do touch "$DATA/$m/roles.given"; done
  fi
  cat > "$DATA/mailbox.json" <<'MAIL'
{"inbox": [
 {"from": "Gomer Adams <gomer.adams@omnibachi.org>", "to": "owner@example.org", "date": "Mon, 21 Dec 2026 09:00:00 +0000", "subject": "KYC review this week", "text": "Three wallet requests wait for review. Can you look at them before Friday?"},
 {"from": "Isha Adams <isha.adams@omnibachi.org>", "to": "owner@example.org", "date": "Tue, 22 Dec 2026 14:30:00 +0000", "subject": "New stock in the shop", "text": "I added two items and four units. The first order is welcome.", "attachment": true},
 {"from": "Liam Adams <liam.adams@omnibachi.org>", "to": "owner@example.org", "date": "Wed, 23 Dec 2026 08:15:00 +0000", "subject": "Collatz high score", "text": "27 took 111 steps. Beat that.", "seen": true}
]}
MAIL
fi
# each member's secret, also for one that joined since the last drive
for m in web_contacts web_mail_client web_wallet web_shop; do
  [ -f "$DATA/platform/secrets/$m.secret" ] || cp "$SECRETS/$m.secret" "$DATA/platform/secrets/"
done

# Resume an already activated drive without approving a migration on the operator's behalf.
for r in "${RELEASES[@]}"; do
  status=$("$X/ready" "$r" --data "$DATA") || exit 1
  if ! grep -qx 'ready: nothing to activate' <<< "$status"; then
    "$X/activate" "$r" --data "$DATA" >> "$DATA/activate.log" 2>&1 || {
      printf '%s\n' "$status" "testdrive.sh: activation refused $r; see $DATA/activate.log" >&2
      exit 1
    }
  fi
done

# the operator names the owner, Bhash Ganti, who takes the place of each domain's stakeholder too, and gives each
# cast person the roles the cast lists, once per domain: a drive that resumes keeps every holding changed since.
# A role belongs to the domain that declares it
OWNER=owner@omnibachi.org
for r in "${RELEASES[@]}"; do
  ns=$(basename "$(dirname "$(dirname "$(dirname "$r")")")")
  # an appointment somebody made since stays: the program then refuses this one, and gives 1
  "$X/roles" appoint "$r" --data "$DATA" --evidence "$EVIDENCE" platform::PPAU_OWNER "$OWNER" > /dev/null || [ $? -eq 1 ] || exit 1
  "$X/roles" appoint "$r" --data "$DATA" --evidence "$EVIDENCE" --by "$OWNER" "$ns::DPAU_$(printf %s "$ns" | tr a-z A-Z)" "$OWNER" > /dev/null || [ $? -eq 1 ] || exit 1
  [ -f "$DATA/$ns/roles.given" ] && continue
  python3 -I -c 'import json,sys; [print(p["email_address"] + "\t" + w) for p in json.load(open(sys.argv[1]))["people"] for w in p["roles"]]' \
    "$W/pgc-ri2-conformance/cast/CAST.json" | while IFS=$'\t' read -r who role; do
    out=$("$X/roles" assign "$r" --data "$DATA" --evidence "$EVIDENCE" --by "$OWNER" "$who" "$role" 2>&1)
    case "$out" in *"declares no role"*|*"is assigned"*) ;; *) echo "testdrive.sh: $ns: $out" >&2 ;; esac
  done
  touch "$DATA/$ns/roles.given"
done

PIDS=()
stop() { kill "${PIDS[@]}" 2>/dev/null; wait 2>/dev/null; echo; echo "stopped; the stores stay in $DATA"; exit "${1:-0}"; }
trap stop INT TERM

MAILBOX_SECRETS=$DATA/web_mail_client/mailbox.secrets
rm -f "$MAILBOX_SECRETS"
if [ $GMAIL = yes ]; then
  if [ ! -s "$GMAIL_SECRETS" ]; then
    echo "Set up the Gmail mailbox web_mail_client reaches. The values stay in $GMAIL_SECRETS, readable by you alone."
    echo "Gmail takes an app password from https://myaccount.google.com/apppasswords, with 2-Step Verification and IMAP on."
    read -r -p "Your name: " name
    read -r -p "Gmail address: " address
    read -r -s -p "App password: " password; echo
    password=$(printf '%s' "$password" | tr -d '[:space:]')
    if [ -z "$name" ] || [[ "$address" != *@* ]] || ! [[ "$password" =~ ^[A-Za-z]{16}$ ]]; then
      echo "testdrive.sh: give a name, a Gmail address and an app password of 16 letters; your regular Gmail password does not work" >&2
      exit 1
    fi
    mkdir -p "$(dirname "$GMAIL_SECRETS")"
    ( umask 077; printf 'name = %s\naddress = %s\npassword = %s\nimap = imap.gmail.com:993\nsmtp = smtp.gmail.com:465\ntls = yes\nsent = [Gmail]/Sent Mail\n' "$name" "$address" "$password" > "$GMAIL_SECRETS" )
    unset password
  fi
  mkdir -p "$(dirname "$MAILBOX_SECRETS")"
  ( umask 077; cp "$GMAIL_SECRETS" "$MAILBOX_SECRETS" )
  MAIL_NOTE="Mail reaches the Gmail mailbox $(awk -F' = ' '$1 == "address" {print $2}' "$GMAIL_SECRETS"), and each notice goes to the person's real address."
else
  "$X/stand-in" "$DATA/mailbox.json" --secrets "$MAILBOX_SECRETS" --sent "$DATA/mail_sent.json" > "$DATA/stand-in.log" 2>&1 &
  PIDS+=($!)
  for _ in $(seq 1 50); do [ -s "$MAILBOX_SECRETS" ] && break; sleep 0.1; done
  [ -s "$MAILBOX_SECRETS" ] || { echo "testdrive.sh: mail failed to start; see $DATA/stand-in.log" >&2; stop 1; }
  MAIL_NOTE="Mail reaches a stand-in mailbox, owner@example.org. Every message it sends goes to $DATA/mail_sent.json."
fi
# the sign-in door: a stand-in that carries each sign-in link, and writes every letter it sent where
# the server's outbox page shows it, so a cast address with no real mailbox still gets its link
[ -f "$DATA/signin_mailbox.json" ] || printf '%s\n' '{"inbox": []}' > "$DATA/signin_mailbox.json"
SIGNIN_SECRETS=$DATA/platform/signin.secrets
rm -f "$SIGNIN_SECRETS"
"$X/stand-in" "$DATA/signin_mailbox.json" --secrets "$SIGNIN_SECRETS" --sent "$DATA/signin_sent.json" > "$DATA/signin.log" 2>&1 &
PIDS+=($!)
for _ in $(seq 1 50); do [ -s "$SIGNIN_SECRETS" ] && break; sleep 0.1; done
[ -s "$SIGNIN_SECRETS" ] || { echo "testdrive.sh: the sign-in door failed to start; see $DATA/signin.log" >&2; stop 1; }
# the default deployment, with the folders this drive uses
python3 -I - "$W/pgc-ri2-conformance/web/deployment/ONE_NODE.json" "$DATA/deployment.json" "$STORE" "$DATA" "$EVIDENCE" "$GUIDE" <<'PLACE' || stop 1
import json, os, sys
given, placed, store, data, evidence, guide = sys.argv[1], sys.argv[2], *map(os.path.abspath, sys.argv[3:])
d = json.load(open(given))
node = d["nodes"]["home"]
node.update(store=store, data=data, evidence=evidence)
node["pages"].update(signin_mail=data + "/platform/signin.secrets", outbox=data + "/signin_sent.json", guide=guide)
json.dump(d, open(placed, "w"), indent=2)
PLACE
"$X/serve" --deployment "$DATA/deployment.json" --node home > "$DATA/serve.log" 2>&1 &
PIDS+=($!)
server=$!
started=no
for _ in $(seq 1 50); do
  kill -0 "$server" 2>/dev/null || break
  if grep -q "^at http://" "$DATA/serve.log" && curl -fs -o /dev/null "http://127.0.0.1:$PORT/"; then started=yes; break; fi
  sleep 0.1
done
if [ "$started" != yes ]; then
  echo "testdrive.sh: server failed to start; see $DATA/serve.log" >&2
  stop 1
fi

cat <<EOF

The web federation is up at http://127.0.0.1:$PORT/. Sign in with an email address: the server mails
a one-time link, and on this drive the link waits in the outbox, http://127.0.0.1:$PORT/outbox. Each person acts
in every role the owner gave them, as the cast lists them: owner@omnibachi.org holds every role
but the warehouse, which web_shop keeps apart from the shopkeeper and liam.adams@omnibachi.org holds.

$MAIL_NOTE

Open Guide on any page to follow these steps.
$(awk '{print NR ". " $0}' "$GUIDE")

The server's log, $DATA/serve.log, names every delivery. Ctrl-C stops everything.
EOF
wait
