#!/usr/bin/env bash
# Clone a target at a vulnerable ref and scan it with YASA.
# Usage: scripts/run_target.sh <id> <git-url> <ref> <language> [checker-pack] [rule-config-file] [subdir]
#   <id>        label used for targets/<id>/ and evidence/runs/<id>__<ref>[__subdir]/
#   <ref>       tag or commit to check out (the vulnerable version); tags are shallow-cloned
#   checker-pack defaults to the "<language>-default" taint pack
#   rule-config  defaults to the engine's example rule config for that language
#   subdir       optional path inside the repo; restricts the scan to that directory
# Env: YASA_TIMEOUT (seconds, default 3600), YASA_WORKERS (default 8),
#      YASA_ENTRYPOINT_MODE (BOTH default / ONLY_CUSTOM / SELF_COLLECT),
#      RUN_TAG (optional suffix for the evidence/runs/<label> directory, e.g. "ext2" for a re-scan
#      of the same checkout with another rule file)
set -euo pipefail
id=$1; url=$2; ref=$3; lang=$4
root="$(cd "$(dirname "$0")/.." && pwd)"
case "$lang" in
  python)      pack=${5:-taint-flow-python-default};      rule=${6:-$root/YASA-Engine/resource/example-rule-config/rule_config_python.json} ;;
  java)        pack=${5:-taint-flow-java-default};        rule=${6:-$root/YASA-Engine/resource/example-rule-config/rule_config_java.json} ;;
  javascript)  pack=${5:-taint-flow-javascript-default};  rule=${6:-$root/YASA-Engine/resource/example-rule-config/rule_config_js.json} ;;
  golang|go)   lang=golang; pack=${5:-taint-flow-golang-default}; rule=${6:-$root/YASA-Engine/resource/example-rule-config/rule_config_go.json} ;;
  php)         pack=${5:-taint-flow-php-default};        rule=${6:-$root/YASA-Engine/resource/example-rule-config/rule_config_php.json} ;;
  *) echo "unsupported language: $lang" >&2; exit 2 ;;
esac
subdir=${7:-}

src="$root/targets/$id/src"
if [ ! -d "$src/.git" ]; then
  mkdir -p "$root/targets/$id"
  if git ls-remote --exit-code "$url" --tags --heads "$ref" >/dev/null 2>&1; then
    git clone -q --depth 1 --branch "$ref" "$url" "$src"    # a tag or branch: a shallow clone is enough
  else
    git clone -q "$url" "$src"                               # a commit SHA (short or full): needs the history
  fi
fi
git -C "$src" checkout -q --detach "$ref"
sha=$(git -C "$src" rev-parse HEAD)

label="${id}__$(echo "$ref" | tr '/' '_')${subdir:+__$(echo "$subdir" | tr '/' '_')}${RUN_TAG:+.$RUN_TAG}"
run="$root/evidence/runs/$label"
mkdir -p "$run"
scan_path="$src${subdir:+/$subdir}"
{
  echo "id=$id"
  echo "url=$url"
  echo "ref=$ref"
  echo "sha=$sha"
  echo "language=$lang"
  echo "pack=$pack"
  echo "rule=$rule"
  echo "subdir=${subdir:-.}"
  echo "entrypointMode=${YASA_ENTRYPOINT_MODE:-BOTH}"
  echo "date=$(date -Is)"
} > "$run/meta.txt"
echo "[run_target] $id @ $ref ($sha) path=${subdir:-.} lang=$lang pack=$pack -> $run"

start=$(date +%s)
set +e
# YASA_ENTRYPOINT_MODE (optional) restricts or adds entrypoints: ONLY_CUSTOM takes them from the
# rule file's `entrypoints` list only.
timeout "${YASA_TIMEOUT:-3600}" "$root/scripts/yasa.sh" \
  --sourcePath "$scan_path" \
  --checkerPackIds "$pack" \
  --language "$lang" \
  --ruleConfigFile "$rule" \
  ${YASA_ENTRYPOINT_MODE:+--entrypointMode "$YASA_ENTRYPOINT_MODE"} \
  --report "$run/report" \
  --workerCount "${YASA_WORKERS:-8}" > "$run/yasa.log" 2>&1
status=$?
set -e
echo "$status" > "$run/exit_code.txt"
echo "[run_target] yasa exit=$status elapsed=$(( $(date +%s) - start ))s"
python3 -I "$root/scripts/sarif_dump.py" "$run/report/report.sarif" > "$run/findings.tsv" 2>/dev/null || true
echo "[run_target] findings: $( [ -s "$run/findings.tsv" ] && tail -n +2 "$run/findings.tsv" | wc -l || echo 'no sarif')"
