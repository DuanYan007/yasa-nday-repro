# Verified N-day reproductions: CVE -> "<id> <url> <ref> <lang> <pack> <rule> <subdir>|<sink suffix> <line> <entry>"
# rule "-" means the engine's example rule config for that language; any other value is a rule
# file under the vuln/ root. MODE[cve] (optional) is passed to YASA as --entrypointMode.
# VIA[cve] (optional) is a "<file suffix>:<line>" the displayed flow must pass through, used when
# several flows reach the same sink and the shortest is not the one the CVE is about.
# Sourced by repro_all.sh and shoot.sh.
declare -A ARGS MODE VIA
GVA=https://github.com/flipped-aurora/gin-vue-admin
ARGS[CVE-2021-43857]="gerapy https://github.com/Gerapy/Gerapy v0.9.7 python taint-flow-python-default - gerapy/server/core|views.py 259 project_configure"
ARGS[CVE-2021-32849]="gerapy https://github.com/Gerapy/Gerapy v0.9.7 python taint-flow-python-default - gerapy/server/core|views.py 339 project_clone"
ARGS[CVE-2025-54802]="pyload https://github.com/pyload/pyload df094db67ec6e25294a9ac0ddb4375fd7fb9ba00 python taint-flow-python-default - src/pyload/webui|cnl_blueprint.py 93 addcrypted"
ARGS[CVE-2024-31457]="gin-vue-admin $GVA 7bc7c30510672efbd3db215844b53c52122ab757 golang taint-flow-golang-default - server|sys_auto_code.go 765 AutoPlug"
ARGS[CVE-2025-66410]="gin-vue-admin $GVA cf022f492c74a0d8a8f7e97e15d7c7efd2f6750a golang taint-flow-golang-default - server|breakpoint_continue.go 110 RemoveChunk"
# The stock example rule file plus one `entrypoints` item (ajax_config); sources and sinks are
# unchanged. ONLY_CUSTOM spares the 826 self-collected entrypoints of cps/, which takes hours.
ARGS[CVE-2025-7404]="calibre-web-7404 https://github.com/janeczku/calibre-web 5f76bc3bad4ef8b2989739ce6d92386d1b745297 python taint-flow-python-default rules/rule_config_calibre-web_7404.json cps|subproc_wrapper.py 38 ajax_config"
MODE[CVE-2025-7404]=ONLY_CUSTOM
# Five of the nine flows at subproc_wrapper.py:38 go through check_unrar (the CVE); the shortest
# ones go through check_calibre, so the transcript pins the flow to helper.py:1001.
VIA[CVE-2025-7404]=helper.py:1001
ORDER=(CVE-2021-43857 CVE-2021-32849 CVE-2025-54802 CVE-2024-31457 CVE-2025-66410 CVE-2025-7404)

# Split one entry into shell variables: id url ref lang pack rule rule_disp subdir suffix line entry
#   rule      path passed to run_target.sh ("" = the engine's example rule config)
#   rule_disp the same rule as shown in the transcript (relative to the vuln/ root)
cve_args() {
  local target_args ev
  IFS='|' read -r target_args ev <<< "${ARGS[$1]}"
  read -r id url ref lang pack rule subdir <<< "$target_args"
  IFS=' ' read -r suffix line entry <<< "$ev"
  rule_disp="''"
  if [ "$rule" = "-" ]; then rule=""; else rule_disp=$rule; rule="$ROOT/$rule"; fi
  run="$ROOT/evidence/runs/${id}__$(echo "$ref" | tr '/' '_')${subdir:+__$(echo "$subdir" | tr '/' '_')}"
}
