# Verified N-day reproductions: CVE -> "<id> <url> <ref> <lang> <pack> <rule> <subdir>|<sink suffix> <line> <entry>"
# rule "-" means the engine's example rule config for that language.
# Sourced by repro_all.sh and shoot.sh.
declare -A ARGS
GVA=https://github.com/flipped-aurora/gin-vue-admin
ARGS[CVE-2021-43857]="gerapy https://github.com/Gerapy/Gerapy v0.9.7 python taint-flow-python-default - gerapy/server/core|views.py 259 project_configure"
ARGS[CVE-2021-32849]="gerapy https://github.com/Gerapy/Gerapy v0.9.7 python taint-flow-python-default - gerapy/server/core|views.py 339 project_clone"
ARGS[CVE-2025-54802]="pyload https://github.com/pyload/pyload df094db67ec6e25294a9ac0ddb4375fd7fb9ba00 python taint-flow-python-default - src/pyload/webui|cnl_blueprint.py 93 addcrypted"
ARGS[CVE-2024-31457]="gin-vue-admin $GVA 7bc7c30510672efbd3db215844b53c52122ab757 golang taint-flow-golang-default - server|sys_auto_code.go 765 AutoPlug"
ARGS[CVE-2025-66410]="gin-vue-admin $GVA cf022f492c74a0d8a8f7e97e15d7c7efd2f6750a golang taint-flow-golang-default - server|breakpoint_continue.go 110 RemoveChunk"
ORDER=(CVE-2021-43857 CVE-2021-32849 CVE-2025-54802 CVE-2024-31457 CVE-2025-66410)

# Split one entry into shell variables: id url ref lang pack rule subdir suffix line entry
cve_args() {
  local target_args ev
  IFS='|' read -r target_args ev <<< "${ARGS[$1]}"
  read -r id url ref lang pack rule subdir <<< "$target_args"
  IFS=' ' read -r suffix line entry <<< "$ev"
  [ "$rule" = "-" ] && rule=""
  run="$ROOT/evidence/runs/${id}__$(echo "$ref" | tr '/' '_')${subdir:+__$(echo "$subdir" | tr '/' '_')}"
}
