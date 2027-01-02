#!/usr/bin/env bash
# Run one reproduction live in this terminal, print a transcript, then hold silently until a
# screenshot marker appears (so the window can be captured before it closes).
# Usage: bash scripts/shoot.sh <CVE>      (expects ROOT and cve_table.sh; see shoot_all.sh)
set -uo pipefail
cve=$1
ROOT="${ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
source "$ROOT/scripts/cve_table.sh"
cve_args "$cve"
cd "$ROOT"
mkdir -p evidence/shots
rm -f "evidence/shots/$cve.done" "evidence/shots/$cve.captured"
log="evidence/shots/$cve.run.log"
relrun="evidence/runs/${run##*/runs/}"

say() { printf '\033[1;36m%s\033[0m\n' "$*"; }
printf '\033]0;YASA N-day repro %s\007' "$cve"
clear
printf '\033[1mYASA-Engine v0.3.3  ·  N-day vulnerability reproduction  ·  %s\033[0m\n' "$cve"
printf 'dir ~/YASA/vuln  ·  %s\n\n' "$(date '+%Y-%m-%d %H:%M:%S')"

say "\$ git -C targets/$id/src checkout --detach $ref && git -C targets/$id/src rev-parse HEAD"
git -C "targets/$id/src" checkout -q --detach "$ref" && git -C "targets/$id/src" rev-parse HEAD
printf '\n'

say "\$ ${NODE_OPTIONS:+NODE_OPTIONS=$NODE_OPTIONS }${MODE[$cve]:+YASA_ENTRYPOINT_MODE=${MODE[$cve]} }YASA_TIMEOUT=${TMO[$cve]:-1200} bash scripts/run_target.sh $id $url $ref \\"
say "      $lang $pack $rule_disp $subdir"
start=$(date +%s)
export YASA_ENTRYPOINT_MODE="${MODE[$cve]:-}"
# TMO[cve] (cve_table.sh) raises the timeout for targets whose scan takes longer than 20 minutes.
YASA_TIMEOUT="${TMO[$cve]:-1200}" bash scripts/run_target.sh "$id" "$url" "$ref" "$lang" "$pack" "$rule" "$subdir" > "$log" 2>&1
status=$?
# Keep this run's outputs next to its screenshot: evidence/shot_runs/<CVE>/ is exactly the run
# shown in screenshots/<CVE>.png (several CVEs share one evidence/runs/ dir and would overwrite).
snap="$ROOT/evidence/shot_runs/$cve"
rm -rf "$snap"; mkdir -p "$snap/report"
for f in meta.txt yasa.log findings.tsv exit_code.txt; do cp "$run/$f" "$snap/" 2>/dev/null; done
cp "$run/report/report.sarif" "$run/report/scan_summary.json" "$snap/report/" 2>/dev/null
printf 'exit=%d  ·  elapsed %ds  ·  YASA console output, Analysis Overview section:\n' "$status" "$(( $(date +%s) - start ))"
awk '/Analysis Overview/{f=1} f{print} f&&/^=+$/{exit}' "$run/yasa.log"
printf '\n'

via_arg=(); [ -n "${VIA[$cve]:-}" ] && via_arg=(--via "${VIA[$cve]}")
# HTTPONLY[cve] (cve_table.sh): pin the route-collected `HTTP` result when the same flow is also
# reported under a fullCallGraphMade entry (Python Flask handlers; see show_evidence.py --http).
http_arg=(); [ -n "${HTTPONLY[$cve]:-}" ] && http_arg=(--http)
# ATTR[cve] (cve_table.sh): pin one entrypoint attribute other than HTTP (e.g. MCPTool), see show_evidence.py --attr.
[ -z "${ATTR[$cve]:-}" ] || http_arg=(--attr "${ATTR[$cve]}")
say "\$ python3 -I scripts/show_evidence.py $relrun $suffix $line $entry${via_arg[1]:+ --via ${VIA[$cve]}}${HTTPONLY[$cve]:+ --http}${ATTR[$cve]:+ --attr ${ATTR[$cve]}} --sarif-only"
python3 -I scripts/show_evidence.py "$run" "$suffix" "$line" "$entry" "${via_arg[@]}" "${http_arg[@]}" --sarif-only | sed '$d'
touch "$ROOT/evidence/shots/$cve.done"
while [ ! -f "$ROOT/evidence/shots/$cve.captured" ]; do sleep 0.2; done
