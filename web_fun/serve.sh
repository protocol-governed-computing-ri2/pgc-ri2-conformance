#!/usr/bin/env bash
# Serve just web_fun. The web federation can run separately on 7879.
#
# The collatz user is a role, so a person signs in first, by a link the server mails them. A
# stand-in mail server carries each link to the outbox page. The owner gives the role to each person
# the cast names as a collatz user, once. A restart keeps every holding the owner changed since.
set -eu
W=$(cd "$(dirname "$0")/../.." && pwd)
X=$W/pgc-ri2-execution/target/release
B=$W/snapshots/signed_federated.0/web_fun/releases/0/binding
OWNER=owner@omnibachi.org
PORT=${PORT:-7880}
if [ ! -f "$B/root.json" ] || [ ! -x "$X/serve" ] || [ ! -x "$X/ready" ] || [ ! -x "$X/activate" ] || [ ! -x "$X/roles" ] || [ ! -x "$X/stand-in" ]; then
  echo "Build web_fun first. See pgc-ri2-conformance/web_fun/README.md." >&2
  exit 1
fi
# A restart reuses the active store. Activation without --expect assumes revision 0.
readiness=$("$X/ready" "$B" --data "$W/data")
case "$readiness" in
  *"ready: nothing to activate") ;;
  *"activate with --expect web_fun="*)
    "$X/activate" "$B" --data "$W/data" --expect "${readiness##*--expect }" ;;
  *)
    printf 'Unexpected readiness report\n%s\n' "$readiness" >&2
    exit 1 ;;
esac
"$X/roles" appoint "$B" --data "$W/data" --evidence "$W/evidence" platform::PPAU_OWNER "$OWNER" > /dev/null || [ $? -eq 1 ]
"$X/roles" appoint "$B" --data "$W/data" --evidence "$W/evidence" --by "$OWNER" web_fun::DPAU_WEB_FUN "$OWNER" > /dev/null || [ $? -eq 1 ]
if [ ! -f "$W/data/web_fun/roles.given" ]; then
  for who in $(python3 -I -c 'import json,sys; [print(p["email_address"]) for p in json.load(open(sys.argv[1]))["people"] if "collatz user" in p["roles"]]' "$W/pgc-ri2-conformance/cast/CAST.json"); do
    "$X/roles" assign "$B" --data "$W/data" --evidence "$W/evidence" --by "$OWNER" "$who" "collatz user" > /dev/null
  done
  touch "$W/data/web_fun/roles.given"
fi
DOOR=$W/data/platform/web_fun_signin
mkdir -p "$DOOR"
rm -f "$DOOR/door.secrets"
printf '%s\n' '{"inbox": []}' > "$DOOR/mailbox.json"
"$X/stand-in" "$DOOR/mailbox.json" --secrets "$DOOR/door.secrets" --sent "$DOOR/sent.json" > "$DOOR/door.log" 2>&1 &
trap 'kill $! 2>/dev/null' EXIT
for _ in $(seq 1 50); do [ -s "$DOOR/door.secrets" ] && break; sleep 0.1; done
echo "Open http://127.0.0.1:$PORT/domain?ns=web_fun and sign in as $OWNER. The sign-in link waits at http://127.0.0.1:$PORT/outbox. Then choose Compute sequence."
"$X/serve" "$B" --data "$W/data" --evidence "$W/evidence" --fuel 100000000 --port "$PORT" --signin-mail "$DOOR/door.secrets" --outbox "$DOOR/sent.json"
