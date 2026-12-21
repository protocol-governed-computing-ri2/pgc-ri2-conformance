#!/usr/bin/env bash
# Run the conformance federation for people to use through their browser.
#
#   pgc-ri2-conformance/testdrive.sh           start on the store the last drive left
#   pgc-ri2-conformance/testdrive.sh --fresh   start on empty stores
#
# One serve process runs the four members manifest version 6 pins, at http://127.0.0.1:7879/
# (D139). Between requests it relays and delivers, so a registration completes and KYC opens the
# wallets on their own. A stand-in mail server takes web_mail_client's notices and keeps them in
# memory. The stores live in data/drive/. Ctrl-C stops everything.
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
PORT=7879
FM=$STORE/federations/conformance/releases/6/manifest
RELEASES=(
  "$STORE/local_unsigned.0/web_contacts/releases/6/behavior"
  "$STORE/local_unsigned.0/web_mail_client/releases/3/binding"
  "$STORE/local_unsigned.0/web_wallet/releases/3/behavior"
  "$STORE/local_unsigned.0/web_shop/releases/1/behavior"
)

case "${1:-}" in
  "") ;;
  --fresh) rm -rf "$DATA" ;;
  *) echo "usage: testdrive.sh [--fresh]"; exit 2 ;;
esac
for r in "$FM" "${RELEASES[@]}"; do
  [ -d "$r" ] || { echo "testdrive.sh: $r is missing; run conform.sh --clean first"; exit 1; }
done
if [ ! -d "$DATA" ]; then
  mkdir -p "$DATA/platform/secrets"
  printf '%s\n' '{"inbox": []}' > "$DATA/mailbox.json"
fi
# each member's secret, also for one that joined since the last drive
for m in web_contacts web_mail_client web_wallet web_shop; do
  [ -f "$DATA/platform/secrets/$m.secret" ] || cp "$SECRETS/$m.secret" "$DATA/platform/secrets/"
done

PIDS=()
stop() { kill "${PIDS[@]}" 2>/dev/null; wait 2>/dev/null; echo; echo "stopped; the stores stay in $DATA"; exit 0; }
trap stop INT TERM

MAILBOX_SECRETS=$DATA/web_mail_client/mailbox.secrets
rm -f "$MAILBOX_SECRETS"
"$X/stand-in" "$DATA/mailbox.json" --secrets "$MAILBOX_SECRETS" > "$DATA/stand-in.log" 2>&1 &
PIDS+=($!)
for _ in $(seq 1 50); do [ -s "$MAILBOX_SECRETS" ] && break; sleep 0.1; done
for r in "${RELEASES[@]}"; do
  "$X/activate" "$r" --data "$DATA" >> "$DATA/activate.log" 2>&1 || { echo "testdrive.sh: activation refused $r; see $DATA/activate.log"; stop; }
done
"$X/serve" "${RELEASES[@]}" --data "$DATA" --evidence "$EVIDENCE" --fuel 1000000 --port $PORT --federation "$FM" > "$DATA/serve.log" 2>&1 &
PIDS+=($!)
for _ in $(seq 1 50); do curl -s -o /dev/null "http://127.0.0.1:$PORT/" && break; sleep 0.1; done

cat <<EOF

The conformance federation is up at http://127.0.0.1:$PORT/. Sign in by name:
a person by email address, "contacts administrator", "wallet operator", "shopkeeper" or "warehouse".

A drive:
  1. As a person, register in web_contacts with web wallet Yes. The notice completes it in seconds.
  2. As the contacts administrator, accept KYC for the contact (contact id 1 for the first person).
  3. As the same person, open web_wallet and choose My wallets: three wallets, ETH, BTC and USD.
  4. As another person, My wallets refuses you. As the wallet operator, List shows every wallet.
  5. As the shopkeeper, open web_shop: add an item, then a unit of it (item id 1 for the first item).
  6. As the person with the wallets, open web_shop: join the shop, order unit 1, and pay for order 1.
  7. As the warehouse, pick order 1. The shop ships it, and My orders shows the person it shipped.

The server's log, $DATA/serve.log, names every delivery. Ctrl-C stops everything.
EOF
wait
