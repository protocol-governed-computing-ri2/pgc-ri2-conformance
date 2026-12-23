#!/usr/bin/env bash
# Serve just web_fun. The conformance federation can run separately on 7879.
set -eu
W=$(cd "$(dirname "$0")/../.." && pwd)
X=$W/pgc-ri2-execution/target/release
B=$W/snapshots/local_unsigned.0/web_fun/releases/0/binding
if [ ! -f "$B/root.json" ] || [ ! -x "$X/serve" ] || [ ! -x "$X/ready" ] || [ ! -x "$X/activate" ]; then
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
echo "Sign in as collatz user, then open Web fun and choose Compute sequence."
exec "$X/serve" "$B" --data "$W/data" --evidence "$W/evidence" --fuel 100000000 --port "${PORT:-7880}"
