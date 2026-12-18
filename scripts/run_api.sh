#!/usr/bin/env bash
# Reproduces the 6 DIN/TS 18599 benchmark buildings against the live Bauzertifikate HTTP API.
# Usage: BZ_API_KEY="eak_..." ./scripts/run_api.sh
set -euo pipefail

API_BASE="${BZ_API_BASE:-https://api.bauzertifikate.de/v1/kernel}"
if [[ -z "${BZ_API_KEY:-}" ]]; then
  echo "Fehler: Bitte BZ_API_KEY setzen (kostenloser Beta-Schlüssel unter https://bauzertifikate.de/docs/schnellstart)." >&2
  exit 1
fi

run_case() {
  local id="$1"
  local method="$2"
  local law="$3"
  local file="buildings/${id}/input.json"
  local payload
  payload="$(python3 -c 'import json,sys; d=json.load(open(sys.argv[1])); d["law"]=sys.argv[2]; print(json.dumps(d))' "$file" "$law")"
  echo "==> ${id} [${law}] (${method})"
  curl -fsS "${API_BASE}/${method}" \
    -H "Authorization: Bearer ${BZ_API_KEY}" \
    -H "Content-Type: application/json" \
    --data "$payload" \
  | python3 -c '
import json, sys
r = json.load(sys.stdin)
ok = r.get("ok", {})
if "rating" in ok:
    rat = ok["rating"]
    ver = r.get("basis", {}).get("version")
    print("    version=%s class=%s Qe=%.2f Qp=%.2f CO2=%.2f" % (ver, rat.get("class"), rat.get("finalEnergy", 0), rat.get("primaryEnergy", 0), rat.get("co2", 0)))
elif "building" in ok:
    b = ok["building"]
    ver = r.get("basis", {}).get("version")
    print("    version=%s class=%s Qe=%.2f Qp=%.2f Qp_ref=%.2f ratio=%.4f" % (ver, ok.get("class"), b.get("finalEnergy", 0), b.get("primaryEnergy", 0), ok.get("referencePrimaryEnergy", 0), ok.get("ratio", 0)))
else:
    print("    unexpected:", json.dumps(r)[:300])
'
}

for wg in 01-efh-1965-gas 02-efh-1998-oel 03-efh-2026-wp-pv 04-mfh-1978-fw-solar; do
  run_case "$wg" "din18599.run" "geg-2024"
  run_case "$wg" "din18599.run" "gmodg-2027"
done

for nwg in 05-nwg-buero-gas 06-nwg-buero-rlt-2z; do
  run_case "$nwg" "din18599.rate_non_residential" "gmodg-2027"
done
