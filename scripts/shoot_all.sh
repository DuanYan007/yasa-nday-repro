#!/usr/bin/env bash
# For each CVE: open a real xterm window, run the live reproduction there, capture that
# window only (never the whole screen), then let the window close.
# Usage: bash scripts/shoot_all.sh [CVE ...]        (default: every CVE in ORDER)
#        NODE_OPTIONS / YASA_WORKERS etc. are inherited by the window; TMO[cve] in cve_table.sh
#        raises the scan timeout for long targets.
set -uo pipefail
export DISPLAY="${DISPLAY:-:1}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/scripts/cve_table.sh"
list=("${ORDER[@]}")
[ $# -gt 0 ] && list=("$@")
GEOM="${GEOM:-175x50}"
FS="${FS:-8}"          # xterm font size in points; 8pt at 192 dpi gives ~50 rows on a 1440px screen
mkdir -p "$ROOT/evidence/shots"

wid_of() { xwininfo -root -tree 2>/dev/null | awk -v t="$1" 'index($0,t){print $1; exit}'; }

for cve in "${list[@]}"; do
  rm -f "$ROOT/evidence/shots/$cve".{done,captured,png}
  echo "[$(date +%T)] $cve: opening xterm"
  xterm -class yasa-shoot -title "YASA N-day repro $cve" -geometry "$GEOM" \
        -fa "Ubuntu Sans Mono" -fs "$FS" -bg '#1c1c1e' -fg '#e8e8e8' -cr '#e8e8e8' \
        -e bash "$ROOT/scripts/shoot.sh" "$cve" >/dev/null 2>&1 &
  n=0; wid=""
  # wait up to twice the scan timeout (TMO, default 1200 s) plus a margin, in 0.5 s ticks
  limit=$(( 2 * ${TMO[$cve]:-1200} + 120 ))
  until wid=$(wid_of "YASA N-day repro $cve"); [ -n "$wid" ] && [ -f "$ROOT/evidence/shots/$cve.done" ]; do
    sleep 0.5; n=$((n+1))
    if [ $n -ge $limit ]; then echo "  timeout waiting for run"; break; fi
  done
  [ -n "$wid" ] || { echo "  window not found"; continue; }
  sleep 2   # let the final lines repaint
  if import -window "$wid" "$ROOT/evidence/shots/$cve.png" 2>/dev/null; then
    echo "  captured window $wid -> $(identify -format '%wx%h' "$ROOT/evidence/shots/$cve.png")"
  else
    echo "  capture FAILED for window $wid"
  fi
  touch "$ROOT/evidence/shots/$cve.captured"
  n=0; while xwininfo -id "$wid" >/dev/null 2>&1 && [ $n -lt 40 ]; do sleep 0.25; n=$((n+1)); done
  xwininfo -id "$wid" >/dev/null 2>&1 && echo "  window still open" || echo "  window closed"
done
echo "[$(date +%T)] all done"
