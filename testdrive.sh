#!/usr/bin/env bash
# Run the conformance federation for people to use through their browser.
#
#   bash pgc-ri2-conformance/testdrive.sh           start the members on the store the last drive left
#   bash pgc-ri2-conformance/testdrive.sh --fresh   start them on empty stores
#
# The script serves the releases manifest version 3 pins, each member in a serve process of its own
# over the link (D135): web_contacts on 127.0.0.1:7879, web_mail_client on 7880 and web_wallet on
# 7881. A stand-in mail server takes web_mail_client's notices and keeps them in memory. Each member
# keeps its store in data/drive/<member>/. Ctrl-C stops everything.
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
FM=$STORE/federations/conformance/releases/3/manifest
MEMBERS=(web_contacts web_mail_client web_wallet)
PORTS=(7879 7880 7881)
RELEASES=(
  "$STORE/local_unsigned.0/web_contacts/releases/3/behavior"
  "$STORE/local_unsigned.0/web_mail_client/releases/2/binding"
  "$STORE/local_unsigned.0/web_wallet/releases/0/behavior"
)

case "${1:-}" in
  "") ;;
  --fresh) rm -rf "$DATA" ;;
  *) echo "usage: testdrive.sh [--fresh]"; exit 2 ;;
esac
for r in "$FM" "${RELEASES[@]}"; do
  [ -d "$r" ] || { echo "testdrive.sh: $r is missing; run conform.sh --clean first"; exit 1; }
done

# each member gets its own folder, its own secret, and one link key it shares with each peer
if [ ! -d "$DATA" ]; then
  key=$(python3 -I -c 'import secrets; print(secrets.token_hex(32))')
  for m in "${MEMBERS[@]}"; do
    mkdir -p "$DATA/$m/platform/secrets" "$DATA/$m/platform/links"
    cp "$SECRETS/$m.secret" "$DATA/$m/platform/secrets/"
    for p in "${MEMBERS[@]}"; do
      [ "$p" = "$m" ] || printf '%s\n' "$key" > "$DATA/$m/platform/links/$p.key"
    done
  done
  printf '%s\n' '{"inbox": []}' > "$DATA/mailbox.json"
fi

PIDS=()
stop() { kill "${PIDS[@]}" 2>/dev/null; wait 2>/dev/null; echo; echo "stopped; the stores stay in $DATA"; exit 0; }
trap stop INT TERM

MAILBOX_SECRETS=$DATA/web_mail_client/web_mail_client/mailbox.secrets
rm -f "$MAILBOX_SECRETS"
"$X/stand-in" "$DATA/mailbox.json" --secrets "$MAILBOX_SECRETS" > "$DATA/stand-in.log" 2>&1 &
PIDS+=($!)
for _ in $(seq 1 50); do [ -s "$MAILBOX_SECRETS" ] && break; sleep 0.1; done

for i in 0 1 2; do
  m=${MEMBERS[$i]}
  "$X/activate" "${RELEASES[$i]}" --data "$DATA/$m" > "$DATA/activate.$m.log" 2>&1 \
    || { echo "testdrive.sh: activation refused $m; see $DATA/activate.$m.log"; stop; }
done
for i in 0 1 2; do
  m=${MEMBERS[$i]} peers=""
  for j in 0 1 2; do [ $j = $i ] || peers="$peers${peers:+,}${MEMBERS[$j]}=${PORTS[$j]}"; done
  "$X/serve" "${RELEASES[$i]}" --data "$DATA/$m" --evidence "$EVIDENCE" --fuel 1000000 --port "${PORTS[$i]}" \
    --federation "$FM" --peers "$peers" > "$DATA/serve.$m.log" 2>&1 &
  PIDS+=($!)
done
for i in 0 1 2; do
  for _ in $(seq 1 50); do curl -s -o /dev/null "http://127.0.0.1:${PORTS[$i]}/" && break; sleep 0.1; done
done

cat <<EOF

The conformance federation is up. Sign in on each page by name:

  web_contacts     http://127.0.0.1:7879/   a person by email address, or "contacts administrator"
  web_mail_client  http://127.0.0.1:7880/   nothing to do by hand; it sends the notices
  web_wallet       http://127.0.0.1:7881/   "wallet operator"

A drive: register with web wallet Yes, wait a few seconds for the notice, then as the contacts
administrator accept KYC for the contact. As the wallet operator, list the wallets: three open,
ETH, BTC and USD. Each server's log, in $DATA/serve.<member>.log, names every delivery: the
notice web_mail_client sends, and the enrollment and wallets web_wallet opens. Ctrl-C stops
everything.
EOF
wait
