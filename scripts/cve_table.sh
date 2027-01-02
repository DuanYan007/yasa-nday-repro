# Verified N-day reproductions: CVE -> "<id> <url> <ref> <lang> <pack> <rule> <subdir>|<sink suffix> <line> <entry>"
# rule "-" means the engine's example rule config for that language; any other value is a rule
# file under the vuln/ root. MODE[cve] (optional) is passed to YASA as --entrypointMode.
# VIA[cve] (optional) is a "<file suffix>:<line>" the displayed flow must pass through, used when
# several flows reach the same sink and the shortest is not the one the CVE is about.
# TMO[cve] (optional) is the scan timeout in seconds for the screenshot run (default 1200).
# Sourced by repro_all.sh and shoot.sh.
declare -A ARGS MODE VIA TMO VER TYPE FLOW HTTPONLY ATTR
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
# 2026-12-28 second batch (stock rule file only).
AS=https://github.com/modelscope/agentscope
ARGS[CVE-2024-8537]="agentscope $AS 6178c29bcbff044c5bab788c0eb364c0fe84baec python taint-flow-python-default - src/agentscope/studio|_app.py 772 _delete_workflow"
ARGS[CVE-2024-8551]="agentscope $AS d3fdc14870a5a0d22425833486be991810ef8e52 python taint-flow-python-default - src/agentscope/studio|_app.py 751 _save_workflow"
ARGS[CVE-2024-8524]="agentscope $AS d3fdc14870a5a0d22425833486be991810ef8e52 python taint-flow-python-default - src/agentscope/studio|_app.py 680 _read_examples"
ARGS[CVE-2025-6773]="lightrag https://github.com/HKUDS/LightRAG 44daf515016d30824179ef07b68bf0ad758c3e88 python taint-flow-python-default - lightrag/api|document_routes.py 1003 upload_to_input_dir"
# Two findings reach document_routes.py:1003 from upload_to_input_dir; pin the transcript to the one
# whose entry attribute is HTTP (it passes the f-string at line 992).
VIA[CVE-2025-6773]=document_routes.py:992
ARGS[CVE-2025-6854]="chatchat https://github.com/chatchat-space/Langchain-Chatchat v0.3.1 python taint-flow-python-default - libs/chatchat-server/chatchat/server|openai_routes.py 268 files"
# The whole package is 600 entrypoints, ~23 min, and needs a larger JS heap than Node's default
# (shoot with NODE_OPTIONS=--max-old-space-size=6144).
ARGS[CVE-2026-73498]="mcp-atlassian https://github.com/sooperset/mcp-atlassian 4067d1db4097755cc6add87f95fe3f0746c98c0b python taint-flow-python-default - src/mcp_atlassian|confluence/attachments.py 638 upload_attachment"
TMO[CVE-2026-73498]=3000
# Same package, same commit, same scan as CVE-2026-73498: the Jira side (update_issue -> jira/attachments.py:386).
ARGS[CVE-2026-77253]="mcp-atlassian https://github.com/sooperset/mcp-atlassian 4067d1db4097755cc6add87f95fe3f0746c98c0b python taint-flow-python-default - src/mcp_atlassian|jira/attachments.py 386 update_issue"
TMO[CVE-2026-77253]=3000
# 2026-12-28 fourth batch, Go line (goshs, net/http behind a custom mux wrapper). The stock Go pack
# collects no net/http routes and collects nothing at all without a `main` in the scanned tree, so
# the scan covers the whole repository (67 files, ~30 s) and rules/rule_config_goshs.json (the
# example rule file + 3 `entrypoints` items naming the handlers; sources and sinks unchanged)
# supplies the entries. Same version and scan for all three CVEs; only the printed finding differs.
GS=https://github.com/patrickhener/goshs
ARGS[CVE-2026-35471]="goshs $GS 1b130f28ce89780776b9392cdb633a1131b509df golang taint-flow-golang-default rules/rule_config_goshs.json |handler.go 691 deleteFile"
ARGS[CVE-2026-35392]="goshs $GS 1b130f28ce89780776b9392cdb633a1131b509df golang taint-flow-golang-default rules/rule_config_goshs.json |updown.go 49 put"
ARGS[CVE-2026-35393]="goshs $GS 1b130f28ce89780776b9392cdb633a1131b509df golang taint-flow-golang-default rules/rule_config_goshs.json |updown.go 113 upload"
# 2026-12-28 fifth batch, Go line: goshs v2 (module goshs.de/goshs/v2), same custom mux, one entrypoint.
ARGS[CVE-2026-66063]="goshs2 https://github.com/goshs-labs/goshs ddd2eb9470237e68f0d6c828dd75173708e60277 golang taint-flow-golang-default rules/rule_config_goshs_v2_66063.json |updown.go 149 upload"
# gin-vue-admin again, stock rule file only (v2.8.8 release commit added the `..` checks).
ARGS[CVE-2026-22786]="gin-vue-admin $GVA 567a8eb9bb89f30b6d5a2849c5270f89f155bff7 golang taint-flow-golang-default - server|breakpoint_continue.go 87 BreakpointContinueFinish"
# zoraxy: net/http handlers registered on a custom managed router -> one `entrypoints` item.
# Four flows reach sshprox.go:178 (ipaddr / port / username all come from the form); pin the transcript
# to the one that carries username into connAddr (line 169), i.e. the ssh command string.
ARGS[CVE-2024-52010]="zoraxy https://github.com/tobychui/zoraxy e79a70b7acfa45c2445aff9d60e4e7525c89fec8 golang taint-flow-golang-default rules/rule_config_zoraxy_52010.json src|sshprox.go 178 HandleCreateProxySession"
VIA[CVE-2024-52010]=sshprox.go:169
# 1Panel v1.4.2: gin entries are self-collected (364), but the full BOTH run did not finish in 1700 s (263/364,
# under concurrent load); the advisory names the endpoint, so ONLY_CUSTOM analyses just OperateIPRule (4 s).
ARGS[CVE-2023-37477]="1panel https://github.com/1Panel-dev/1Panel 1d6f1b0ef302dad2f6dd1e6bb23f6d5b86c74e59 golang taint-flow-golang-default rules/rule_config_1panel_37477.json |cmd.go 99 OperateIPRule"
MODE[CVE-2023-37477]=ONLY_CUSTOM
VIA[CVE-2023-37477]=firewalld.go:152
# 1Panel again (v1.10.10-lts-2): orderBy -> GORM Order through the WithOrderRuleBy closure; ONLY_CUSTOM as above.
ARGS[CVE-2024-39907]="1panel https://github.com/1Panel-dev/1Panel 034158771695b8dd696d37f7ca6b8bd77c05ba0a golang taint-flow-golang-default rules/rule_config_1panel_39907.json |common.go 116 SearchCommand"
MODE[CVE-2024-39907]=ONLY_CUSTOM
# 2026-12-28 sixth batch, Go line. go-fastdfs v1.4.4: net/http handler reached through a channel
# consumer (queueUpload) -> one `entrypoints` item, default entrypoint mode (29 files, 3 min; the
# same scan with ONLY_CUSTOM takes 5 s). Five flows reach http_upload.go:388 (path / filename /
# rename params of the same form); pin the transcript to the one that carries the custom `path`
# into `folder` (line 366), which is what the fix strips `.` from.
GFD=https://github.com/sjqzhang/go-fastdfs
ARGS[CVE-2023-1800]="go-fastdfs $GFD 47e903905cb11348a0789a04ebd68029f329af32 golang taint-flow-golang-default rules/rule_config_go-fastdfs_1800.json |http_upload.go 388 upload"
VIA[CVE-2023-1800]=http_upload.go:366
# CHAOS v5.0.1 (master before the fix merge): gin routes are self-collected, stock rule file only.
# Three flows reach client_service.go:97 (the whole bound form / the same via handleFilename); the
# filename advisory is pinned to the flow through handleFilename (line 95), the BuildClient one
# prints the shortest flow (c.ShouldBindWith -> BuildClient -> fmt.Sprintf -> exec.Command).
CHAOS=https://github.com/tiagorlampert/CHAOS
ARGS[CVE-2024-30850]="chaos $CHAOS 8963de253a5b329f352c7a84f1ad450b55071c58 golang taint-flow-golang-default - |client_service.go 97 generateBinaryPostHandler"
ARGS[CVE-2024-33434]="chaos $CHAOS 8963de253a5b329f352c7a84f1ad450b55071c58 golang taint-flow-golang-default - |client_service.go 97 generateBinaryPostHandler"
VIA[CVE-2024-33434]=client_service.go:95
# casdoor v1.103.0 (beego routes self-collected, stock rule file only). Scanned on the tagged
# release instead of the fix parent 3128e68d: that commit had moved to the `github.com/beego/beego`
# import path, which the stock beego collector does not recognise (1 entrypoint, 0 sources).
ARGS[CVE-2022-44942]="casdoor https://github.com/casdoor/casdoor v1.103.0 golang taint-flow-golang-default - |local_file_system.go 87 DeleteResource"
# 2026-12-29 seventh batch, PHP / JavaScript lines, stock rule files only. Pimcore v10.3.1+ (fix
# parent of 28945649): Symfony controllers are `*Controller` classes, the PHP pack collects their
# public methods with parameters (CustomMvcController); the scanned directory is the whole
# AdminBundle controller tree (59 files, 6 s). Two flows reach TranslationController.php:96
# (the entry parameter and the `importFile` read); the transcript prints the shorter one.
PIM=https://github.com/pimcore/pimcore
ARGS[CVE-2022-0665]="pimcore $PIM fe155c8f10af898381cc9898e7064040507cd7f6 php taint-flow-php-default - bundles/AdminBundle/Controller|TranslationController.php 96 importAction"
# Pimcore v5.7.0+ (fix parent of 38a29e2f): DataObject controllers only (6 files, 2 s).
# NOT in ORDER / not submitted (author, 2026-12-29: only fully compliant ones): YASA reports the
# `filename -> file_get_contents` flow of the same action, not the advisory's `unserialize` sink
# (a third if/elseif branch after two `return` branches is never analysed). Kept for a later claim.
ARGS[CVE-2019-10867]="pimcore $PIM ac8a3644f02ba609447e7f7806ae13fe9dd5c244 php taint-flow-php-default - bundles/AdminBundle/Controller/Admin/DataObject|ClassController.php 1410 bulkCommitAction"
# n8n 0.216.1 pre-release (fix parent of fb07d771): the cli package (292 files, 28 s). The route
# handler is an arrow function registered inside Server.configure(), so the entry is `configure`
# with the fullCallGraphMade attribute rather than an HTTP entrypoint.
ARGS[CVE-2023-27562]="n8n https://github.com/n8n-io/n8n 154d9bd045057de69d4bfb1d699cba00b8ed3392 javascript taint-flow-javascript-default - packages/cli/src|Server.ts 1177 configure"
# claude-code-templates 1.28.13 (fix parent of bc4618b0): the Studio server file only. The whole
# cli-tool/src tree does not finish (the engine sits on the minified analytics-web/_astro bundles
# for 20+ minutes); the findings have no entry function name, so the entry field is left empty.
ARGS[CVE-2026-73222]="cct https://github.com/davila7/claude-code-templates acdb5893412a81eaec9862ee24a4613bf296ab45 javascript taint-flow-javascript-default - cli-tool/src/sandbox-server.js|sandbox-server.js 214 "
# Claim-comment description (author, 2026-12-29): claim_and_submit.sh renders one table row per CVE
# from these three — VER = reproduction version (one phrase), TYPE = vulnerability type,
# FLOW = entry -> sink with the hit location. Required for every CVE that is submitted.
VER[CVE-2022-0665]="\`fe155c8f\`（修复提交 \`28945649\` 的父提交）"
TYPE[CVE-2022-0665]="路径穿越 → 任意文件删除"
FLOW[CVE-2022-0665]="\`POST /admin/translation/import\` 的 \`importFile\` 参数 → \`unlink\`（\`TranslationController.php:96\`）"
VER[CVE-2023-27562]="\`154d9bd0\`（修复提交 \`fb07d771\` 的父提交，0.216.1 发布前）"
TYPE[CVE-2023-27562]="路径穿越 → 任意文件读取"
FLOW[CVE-2023-27562]="\`GET /rest/data/:path\` 的路径参数 → \`res.sendFile\`（\`Server.ts:1177\`）"
VER[CVE-2026-73222]="1.28.13（\`acdb5893\`，修复提交 \`bc4618b0\` 的父提交）"
TYPE[CVE-2026-73222]="命令注入"
FLOW[CVE-2026-73222]="\`POST /api/install-agent\` 的请求体 \`agentName\` → \`child_process.spawn\`（\`sandbox-server.js:214\`）"
# 2026-12-29 eighth batch, JavaScript line: FUXA (plain express; every API module registers anonymous
# handlers inside init(), so the entries are `init` with the fullCallGraphMade attribute). Stock rule
# file only, scan scope server/api (16 files on disk; the engine also follows require('../runtime/utils')
# and reports 17 files / 52 entrypoints, 5 s; 12 files at v1.1.12). Scans at three commits: the two
# download CVEs are the same handler at different times (both claimed).
FUXA=https://github.com/frangoteam/FUXA
ARGS[CVE-2026-25951]="fuxa $FUXA aced6ad0b6089eea4e5cef51c0a88bf4f308d45f javascript taint-flow-javascript-default - server/api|command/index.js 48 init"
VER[CVE-2026-25951]="\`aced6ad0\`（修复提交 \`3ecce463\` 的父提交，1.2.10 之后）"
TYPE[CVE-2026-25951]="路径穿越 → 任意文件读取（净化绕过）"
FLOW[CVE-2026-25951]="\`GET /api/download\` 的 \`name\` 参数 → \`res.sendFile\`（\`command/index.js:48\`）"
ARGS[CVE-2023-31718]="fuxa $FUXA c8e8073a4ec528794d87c6bd622bcad5007adb78 javascript taint-flow-javascript-default - server/api|command/index.js 74 init"
VER[CVE-2023-31718]="v1.1.12（\`c8e8073a\`，advisory 标注的最后一个受影响版本）"
TYPE[CVE-2023-31718]="路径穿越 → 任意文件读取（LFI）"
FLOW[CVE-2023-31718]="\`GET /api/download\` 的 \`name\` 参数 → \`res.sendFile\`（\`command/index.js:74\`）"
# Partial, NOT in ORDER (same convention as CVE-2019-10867 above; draft kept in evidence/drafts/):
# the engine reports projects/index.js:223 only through req.body.resource (name / fullPath), not
# through the advisory's `destination` field, which reaches path.resolve inside a template literal
# (`_${destination}`) and loses its taint there. The fix (22c2192f) only hardens `destination`.
ARGS[CVE-2026-25895]="fuxa $FUXA c6c4cba1a62545e8e3ae0f43b2269e61209fbee8 javascript taint-flow-javascript-default - server/api|projects/index.js 223 init"
VER[CVE-2026-25895]="\`c6c4cba1\`（修复提交 \`22c2192f\` 的父提交，1.2.9 之后）"
TYPE[CVE-2026-25895]="路径穿越 → 任意文件写入（RCE）"
FLOW[CVE-2026-25895]="\`POST /api/upload\` 的请求体 → \`fs.writeFileSync\`（\`projects/index.js:223\`）"
# Five flows reach projects/index.js:223 (three from req.body, two from process.env); the transcript
# pins the one that goes through the filePath join at line 210 (the 11-step content flow omits the path).
VIA[CVE-2026-25895]=projects/index.js:210
# 2026-12-29 ninth batch, Python line: whoogle-search (Flask; both handlers are collected as HTTP
# entrypoints and ALSO run as no-caller functions, so every flow appears twice in the SARIF — one
# per entrypoint attribute). Stock rule file only, scan scope app (17 files, 13 s). One scan at the
# parent of fix 3a2e0b26 covers four advisories: CVE-2024-22203 (/element) is already claimed by
# another participant and CVE-2024-22417's sink is send_file (not in the rule), so only these two.
WHOO=https://github.com/benbusby/whoogle-search
ARGS[CVE-2024-22205]="whoogle $WHOO 8830615abcf17e0cd3991fbf963debfb161784cd python taint-flow-python-default - app|request.py 339 window"
VER[CVE-2024-22205]="\`8830615a\`（修复提交 \`3a2e0b26\` 的父提交，v0.8.3 之后）"
TYPE[CVE-2024-22205]="服务端请求伪造（SSRF）"
FLOW[CVE-2024-22205]="\`GET /window\` 的 \`location\` 参数 → \`send(base_url)\` → \`requests.get\`（\`request.py:339\`）"
ARGS[CVE-2024-22204]="whoogle $WHOO 8830615abcf17e0cd3991fbf963debfb161784cd python taint-flow-python-default - app|routes.py 445 config"
VER[CVE-2024-22204]="\`8830615a\`（修复提交 \`3a2e0b26\` 的父提交，v0.8.3 之后）"
TYPE[CVE-2024-22204]="路径穿越 → 任意文件写入（内容受限）"
FLOW[CVE-2024-22204]="\`POST /config\` 的 \`name\` 参数 → \`os.path.join\` → \`open(…, 'wb')\`（\`routes.py:445\`）"
HTTPONLY[CVE-2024-22205]=1; HTTPONLY[CVE-2024-22204]=1   # transcript pins the HTTP-attribute result
# 2026-12-29 tenth batch, Python/FastAPI: LLaMA-Factory. `app = FastAPI()` + `@app.post` inside
# create_app() is collected as an HTTP entry and the body-model parameter (`request`) is a source.
# Stock rule file only, scan scope src/llamafactory/api (5 files, 2 s); 48 results = 24 flows x 2
# entrypoint attributes, image/video/audio branches at chat.py:124/126/137/148. The transcript pins
# the image-branch SSRF sink (the advisory's title) and, with --via chat.py:120, the 7-step flow that
# goes through `image_url = input_item.image_url.url` (the shortest HTTP flow records its SOURCE step
# on the sink call itself); the LFI `open` at 124 is one step different.
LLAMAF=https://github.com/hiyouga/LLaMA-Factory
ARGS[CVE-2025-61784]="llama $LLAMAF d5bb4e6394409394c4a892571a5bc94fadd874c7 python taint-flow-python-default - src/llamafactory/api|chat.py 126 create_chat_completion"
VER[CVE-2025-61784]="\`d5bb4e63\`（v0.9.3 与 v0.9.4 之间）"
TYPE[CVE-2025-61784]="服务端请求伪造（SSRF）/ 本地文件包含（LFI）"
FLOW[CVE-2025-61784]="\`POST /v1/chat/completions\` 请求体的 \`image_url\` → \`requests.get\`（\`chat.py:126\`）"
HTTPONLY[CVE-2025-61784]=1
VIA[CVE-2025-61784]=chat.py:120
# Upsonic (same batch): the markdown upload endpoint's package only — the whole src/upsonic scan
# hits the 2 GB memory guard on client/base.run and still times out. `app` is imported from the
# sibling server/api.py and the route is still collected as an HTTP entry; UploadFile is a source.
UPSONIC=https://github.com/Upsonic/Upsonic
ARGS[CVE-2025-6278]="upsonic $UPSONIC f5dd5df1c69f2e3ce056cd06e03ca1c5983f9b5a python taint-flow-python-default - src/upsonic/server/markdown|server.py 40 upload_file"
VER[CVE-2025-6278]="\`f5dd5df1\`（0.55.6 与 0.56.0 之间）"
TYPE[CVE-2025-6278]="路径穿越 → 任意文件写入 / 删除"
FLOW[CVE-2025-6278]="\`POST /markdown/upload\` 的 \`file.filename\` → \`os.path.join\` → \`open(…, 'wb')\`（\`server.py:40\`）"
HTTPONLY[CVE-2025-6278]=1
# ---- eleventh batch (2026-12-29): DB-GPT + twelve mcp-atlassian CVE IDs that share the batch-2 fix commit
# b0417334 (their parent is 4067d1db, the commit already scanned for CVE-2026-73498 / CVE-2026-77253).
# Each CVE keeps its own shot run (whole-package scan, ~22 min, 600 entries -> Node heap raised).
DBGPT=https://github.com/eosphoros-ai/DB-GPT
ARGS[CVE-2024-10833]="dbgpt $DBGPT b392d51adfbfe84364b83c83b463b7c6fa4312bc python taint-flow-python-default - dbgpt/app/knowledge|api.py 351 document_upload"
VER[CVE-2024-10833]="\`b392d51a\`（影响 < 0.6.2）"
TYPE[CVE-2024-10833]="路径穿越 → 任意文件写入"
FLOW[CVE-2024-10833]="\`POST /knowledge/{space_name}/document/upload\` 的 \`space_name\` / \`doc_file.filename\` → \`shutil.move\`（\`api.py:351\`）"
HTTPONLY[CVE-2024-10833]=1
VIA[CVE-2024-10833]=api.py:335
MCPA=https://github.com/sooperset/mcp-atlassian
MCPA_REF=4067d1db4097755cc6add87f95fe3f0746c98c0b
MCPA_UP="mcp-atlassian $MCPA $MCPA_REF python taint-flow-python-default - src/mcp_atlassian|confluence/attachments.py 638"
MCPA_TYPE="路径穿越 → 任意文件读取并外传（MCP 工具）"
MCPA_VER="\`4067d1db\`（影响 < 0.22.0）"
MCPA_FLOW="\`confluence_upload_attachment\` 的 \`file_path\` → \`open(file_path, \"rb\")\`（\`confluence/attachments.py:638\`）"
MCPA_FLOW_BOTH="Confluence / Jira 附件上传工具的 \`file_path\` → \`open(file_path, \"rb\")\`（\`confluence/attachments.py:638\`）"
for _b11 in CVE-2026-77246 CVE-2026-77247 CVE-2026-77248 CVE-2026-77257 CVE-2026-77258 CVE-2026-77259 CVE-2026-77260 CVE-2026-77262 CVE-2026-77266 CVE-2026-77270; do
  ARGS[$_b11]="$MCPA_UP upload_attachment"
  VER[$_b11]="$MCPA_VER"; TYPE[$_b11]="$MCPA_TYPE"; TMO[$_b11]=3000
done
for _b11 in CVE-2026-77247 CVE-2026-77260 CVE-2026-77270; do FLOW[$_b11]="$MCPA_FLOW_BOTH"; done
for _b11 in CVE-2026-77246 CVE-2026-77248 CVE-2026-77257 CVE-2026-77258 CVE-2026-77259 CVE-2026-77262 CVE-2026-77266; do FLOW[$_b11]="$MCPA_FLOW"; done
# 77269 names both tools; the transcript shows the batch tool (same sink, 14-step flow).
ARGS[CVE-2026-77269]="$MCPA_UP upload_attachments"
VER[CVE-2026-77269]="$MCPA_VER"; TYPE[CVE-2026-77269]="$MCPA_TYPE"; TMO[CVE-2026-77269]=3000
FLOW[CVE-2026-77269]="\`confluence_upload_attachments\`（批量，内部逐个调用 \`confluence_upload_attachment\`）的 \`file_path\` → \`open(file_path, \"rb\")\`（\`confluence/attachments.py:638\`）"
# 77255 is the Jira side (update_issue attachments), the flow already reported for CVE-2026-77253.
ARGS[CVE-2026-77255]="mcp-atlassian $MCPA $MCPA_REF python taint-flow-python-default - src/mcp_atlassian|jira/attachments.py 386 update_issue"
VER[CVE-2026-77255]="$MCPA_VER"; TYPE[CVE-2026-77255]="$MCPA_TYPE"; TMO[CVE-2026-77255]=3000
FLOW[CVE-2026-77255]="Jira \`update_issue\` 的 \`attachments\` 路径 → \`open(file_path, \"rb\")\`（\`jira/attachments.py:386\`）"
# ---- twelfth batch (2026-12-29, vuln-line branch session): lotus SQL injection, surfaced by the
# trusted-list 0day campaign and recognised as known by the prior-art check. Stock rules only; the
# 0.10.2 tag is the last version the advisory names, `main` (9c4fe5da, 2026-12-18) is still unpatched.
# Scanning just the aggregation package (6 files, 3 s) gives the same flows as the whole backend
# (356 files, 7 min). CVE-2026-115331 (property_name / categorical filters) shares the sink of
# CVE-2026-115332 but the flow the engine shows passes through the `group_by` entry of the same
# dict, not through property_name -- left out of ORDER for that reason (draft in evidence/drafts).
LOTUS=https://github.com/uselotus/lotus
LOTUS_AGG="backend/metering_billing/aggregation|billable_metrics.py"
ARGS[CVE-2026-115332]="lotus-115331 $LOTUS 0.10.2 python taint-flow-python-default - $LOTUS_AGG 603 create_metric"
VIA[CVE-2026-115332]=billable_metrics.py:564
VER[CVE-2026-115332]="\`f908380b\`（影响 <= 0.10.2，\`main\` 仍未修复）"
TYPE[CVE-2026-115332]="SQL 注入（\`subscription_filter_keys\` 作为未加引号的 group-by 标识符拼入聚合查询 → \`cursor.execute\`）"
FLOW[CVE-2026-115332]="组织设置 \`subscription_filter_keys\` → \`groupby\` → \`Template(COUNTER_CAGG_QUERY).render()\` → \`cursor.execute(day_query)\`（\`billable_metrics.py:603\`）"
ARGS[CVE-2026-115330]="lotus-115331 $LOTUS 0.10.2 python taint-flow-python-default - $LOTUS_AGG 654 validate_data"
VIA[CVE-2026-115330]=billable_metrics.py:738
VER[CVE-2026-115330]="\`f908380b\`（影响 <= 0.10.2，\`main\` 仍未修复）"
TYPE[CVE-2026-115330]="SQL 注入（自定义 SQL 的堆叠语句 → \`cursor.execute\`）"
FLOW[CVE-2026-115330]="\`POST /app/metrics/\` 的 \`custom_sql\` → \`Template(combined_query).render()\` → \`cursor.execute(query)\`（\`billable_metrics.py:654\`）"
# ---- thirteenth batch (2027-01-02): DB-GPT huntr family at tag v0.6.0 + whoogle-search pickle.
# The two DB-GPT advisories name v0.6.0 only (OSV: introduced = last_affected = b3429556); 10902 was fixed by
# ad1e8e27a5 (2025-01-03, "fix path traversal vulnerability (CVE-2024-10834)"), 10831 by the same 780ce803
# as CVE-2024-10833 (flow B there: doc_file.filename). The whoogle cookie pickle was fixed by 223f00c3 (json).
ARGS[CVE-2024-10902]="dbgpt-v060 $DBGPT v0.6.0 python taint-flow-python-default - dbgpt/serve/agent|plugin_hub.py 176 personal_agent_upload"
HTTPONLY[CVE-2024-10902]=1
VER[CVE-2024-10902]="\`b3429556\`（影响 <= 0.6.0）"
TYPE[CVE-2024-10902]="路径穿越 → 任意文件写入（插件目录，可写入 \`__init__.py\` 导致 RCE）"
FLOW[CVE-2024-10902]="\`POST /v1/personal/agent/upload\` 的 \`doc_file.filename\` → \`os.path.join(self.plugin_dir, …)\` → \`shutil.move\` / \`os.remove\`（\`plugin_hub.py:176\` / \`:172\`）"
ARGS[CVE-2024-10831]="dbgpt-v060 $DBGPT v0.6.0 python taint-flow-python-default - dbgpt/app/knowledge|api.py 351 document_upload"
VIA[CVE-2024-10831]=api.py:338
HTTPONLY[CVE-2024-10831]=1
VER[CVE-2024-10831]="\`b3429556\`（影响 <= 0.6.0）"
TYPE[CVE-2024-10831]="路径穿越 → 任意文件写入（上传文件名 \`doc_file.filename\` 未校验）"
FLOW[CVE-2024-10831]="\`POST /knowledge/{space_name}/document/upload\` 的 \`doc_file.filename\` → \`os.path.join(…, doc_file.filename)\` → \`shutil.move\`（\`api.py:351\`）"
# CVE-2024-53305 (whoogle-search 466cb63d, app|models/config.py 265 before_request_func) is a partial: the
# pickle.loads sink and call chain are reported, but the SOURCE is os.getenv (line 64), not the `preferences`
# request parameter -- left out of ORDER on the author's call (2027-01-02); draft in evidence/drafts.
# ---- fourteenth batch (2027-01-02): mkdocs dev server + crawl4ai Docker API hooks. Stock rules only.
# mkdocs 1.2.2 (package `mkdocs`, 61 files): the WSGI handler `_serve_request` is reached from the CLI entry
# `serve_command` (fullCallGraphMade, __main__.py -> serve() -> LiveReloadServer.__init__ -> set_app ->
# serve_request -> _serve_request); `path` = environ["PATH_INFO"] (line 167) is a rule identifier source and
# the flow ends at open(file_path, "rb") (line 202). Several 10-step flows reach 202 from this entry (sources
# at livereload/__init__.py:179, config/base.py:62); pin the transcript to the one whose SOURCE is line 167.
ARGS[CVE-2021-40978]="mkdocs-40978 https://github.com/mkdocs/mkdocs 1.2.2 python taint-flow-python-default - mkdocs|livereload/__init__.py 202 serve_command"
VIA[CVE-2021-40978]=livereload/__init__.py:167
VER[CVE-2021-40978]="\`52ed45a5\`（影响 1.2.2）"
TYPE[CVE-2021-40978]="路径穿越 → 任意文件读取（内置开发服务器 \`mkdocs serve\`）"
FLOW[CVE-2021-40978]="请求行 \`environ[\"PATH_INFO\"]\` → \`path\` → \`rel_file_path = path[…].lstrip(\"/\")\` → \`os.path.join(self.root, rel_file_path)\` → \`open(file_path, \"rb\")\`（\`livereload/__init__.py:202\`）"
# crawl4ai v0.7.8 (Docker API, deploy/docker): POST /crawl body -> hooks_config -> handle_crawl_request ->
# attach_user_hooks_to_crawler -> process_user_hooks_with_manager -> compile_hook -> exec(hook_code, namespace).
# Several HTTP flows reach hook_manager.py:150 from `crawl` (stream / non-stream paths, three SOURCE marks);
# pin the non-stream one that starts at the `crawl_request` parameter (server.py:593) and builds hooks_config
# from crawl_request.hooks (server.py:611).
ARGS[CVE-2026-26216]="crawl4ai-26216 https://github.com/unclecode/crawl4ai v0.7.8 python taint-flow-python-default - deploy/docker|hook_manager.py 150 crawl"
VIA[CVE-2026-26216]=server.py:611
HTTPONLY[CVE-2026-26216]=1
VER[CVE-2026-26216]="\`60d61739\`（影响 < 0.8.0）"
TYPE[CVE-2026-26216]="代码执行（\`/crawl\` 的 \`hooks.code\` 被 \`exec\`，沙箱允许 \`__import__\`）"
FLOW[CVE-2026-26216]="\`POST /crawl\` 的 \`crawl_request.hooks.code\` → \`hooks_config\` → \`handle_crawl_request\` → \`attach_user_hooks_to_crawler\` → \`compile_hook\` → \`exec(hook_code, namespace)\`（\`hook_manager.py:150\`）"
# CVE-2026-56266 (crawl4ai, same Docker API at ec560f13 / v0.8.6): the /screenshot and /pdf file writes
# (server.py:508 / :546 open(abs_path, "wb")) are NOT reported by the stock engine -- the parameter is named
# `body`, which the example rule also lists as a global identifier source, so PYTHON_INPUT is dropped at the
# first read (the PR-8 defect); with the PR-8 patch both flows are reported. Draft in evidence/drafts.
# mcp-context-forge v1.0.1 (python_sandbox_server, 2 files): the `execute_code` MCP tool's `code` parameter
# -> sandbox.execute -> compile_restricted_exec -> exec(compiled.code, ...). The same flow is reported under
# the MCPTool, FunctionTool and fullCallGraphMade attributes (and at three more eval/exec lines); pin the
# transcript to the MCPTool result at the compile_restricted_exec exec (server_fastmcp.py:566).
ARGS[CVE-2026-53710]="mcforge-53710 https://github.com/IBM/mcp-context-forge v1.0.1 python taint-flow-python-default - mcp-servers/python/python_sandbox_server/src|server_fastmcp.py 566 execute_code"
ATTR[CVE-2026-53710]=MCPTool
VER[CVE-2026-53710]="\`03531fc9\`（影响 <= 1.0.1）"
TYPE[CVE-2026-53710]="代码执行（MCP 工具 \`execute_code\` 的 \`code\` 经 RestrictedPython 编译后 \`exec\`，沙箱可用 \`getattr\` 绕过）"
FLOW[CVE-2026-53710]="MCP 工具 \`execute_code(code)\` → \`sandbox.execute(code)\` → \`compile_restricted_exec(code, \"<sandbox>\")\` → \`exec(compiled.code, safe_globals, local_vars)\`（\`server_fastmcp.py:566\`）"
# CVE-2026-51886 (Langflow 1.8.3, /api/v1/validate/code -> exec, found with a 5-file sibling-layout tree under
# targets/langflow-183/src/pv_validate) was already claimed in #57 by wpd623 on 2026-12-29 -- caught by the
# pre-push duplicate check (2027-01-02 18:59 CST), never posted. Draft: evidence/drafts/CVE-2026-51886_langflow_python.md.
# 2027-01-02 fifteenth batch (stock rule file only). meta-ads-mcp 1.0.113 (23 files, ~2 min): the `upload_ad_image`
# MCP tool's `image_url` parameter -> try_multiple_download_methods -> download_image -> httpx
# `client.get(url)` (core/utils.py:168). The same flow is also reported under fullCallGraphMade and from other
# tools that download ad images (get_ad_image etc.); pin the transcript to the MCPTool result.
ARGS[CVE-2026-54549]="metaads-54549 https://github.com/pipeboard-co/meta-ads-mcp 1.0.113 python taint-flow-python-default - meta_ads_mcp|core/utils.py 168 upload_ad_image"
ATTR[CVE-2026-54549]=MCPTool
VER[CVE-2026-54549]="\`e4f872bb\`（影响 < 1.0.115）"
TYPE[CVE-2026-54549]="SSRF（MCP 工具 \`upload_ad_image\` 的 \`image_url\` 被服务端直接请求：跟随重定向，不校验目标地址）"
FLOW[CVE-2026-54549]="MCP 工具 \`upload_ad_image(account_id, …, image_url)\` → \`try_multiple_download_methods(image_url)\` → \`download_image(url)\` → \`httpx.AsyncClient(follow_redirects=True, …).get(url)\`（\`core/utils.py:168\`）"
# 2027-01-02 sixteenth batch (stock rule file only), JavaScript line. The route is an anonymous handler registered
# inside the module code (fastify.get), so the entry attribute is fullCallGraphMade rather than HTTP and the
# transcript is pinned by sink line. vrite 0.2.1 (apps/backend/app/src, 2 files, <1 s): GET /proxy* reads
# request.query.url and passes it to axios.get (app.ts:87); the same flow is also reported under
# fullfileManagerMade, hence ATTR=fullCallGraphMade.
# CVE-2023-34238 (gatsby@5.9.0, packages/gatsby/src/utils, start-server.ts:417 fs.readFileSync <- req.query.moduleId,
# entry startServer) is PARTIAL and left out: the advisory lists two paths and the example rules only cover
# __original-stack-frame; __file-code-frame's sink fs.readFile (:543) has no rule. Report in evidence/drafts/, raw
# capture in evidence/shots/raw/, transcript run in evidence/shot_runs/CVE-2023-34238/ (author, 2027-01-02 22:5x:
# "提交可提交的" -> only the full reproduction goes). The entry is kept below, commented, in case it is submitted later.
ARGS[CVE-2023-5572]="vrite-5572 https://github.com/vriteio/vrite 09b1832223 javascript taint-flow-javascript-default - apps/backend/app/src|app.ts 87 "
ATTR[CVE-2023-5572]=fullCallGraphMade
VER[CVE-2023-5572]="\`09b18322\`（影响 < 0.3.0）"
TYPE[CVE-2023-5572]="SSRF（\`GET /proxy*\` 的 \`url\` 参数被服务端用 \`axios.get\` 直接请求：只拦 localhost 和点分十进制 IPv4，可绕过，响应回显）"
FLOW[CVE-2023-5572]="\`GET /proxy*\` 的 \`url\` 参数（\`request.query.url\`）→ \`axios.get(targetURL, …)\`（\`apps/backend/app/src/app.ts:87\`）"
# ARGS[CVE-2023-34238]="gatsby-34238 https://github.com/gatsbyjs/gatsby gatsby@5.9.0 javascript taint-flow-javascript-default - packages/gatsby/src/utils|start-server.ts 417 startServer"
# VER[CVE-2023-34238]="\`e95b10ae\`（tag gatsby@5.9.0，影响 <= 5.9.0）"
# TYPE[CVE-2023-34238]="路径穿越 → 本地文件包含 / 任意文件读取（开发服务器 \`__original-stack-frame\` 接口；advisory 另一条 \`__file-code-frame\` 的 sink \`fs.readFile\` 不在示例规则里）"
# FLOW[CVE-2023-34238]="\`GET /__original-stack-frame\` 的 \`moduleId\` 参数（\`req.query.moduleId\`）→ \`path.resolve(项目目录, …)\` → \`fs.readFileSync\`（\`packages/gatsby/src/utils/start-server.ts:417\`）"
ORDER=(CVE-2021-43857 CVE-2021-32849 CVE-2025-54802 CVE-2024-31457 CVE-2025-66410 CVE-2025-7404 CVE-2024-8537 CVE-2024-8551 CVE-2024-8524 CVE-2025-6773 CVE-2025-6854 CVE-2026-73498 CVE-2026-77253 CVE-2026-35471 CVE-2026-35392 CVE-2026-35393 CVE-2026-66063 CVE-2026-22786 CVE-2024-52010 CVE-2023-37477 CVE-2024-39907 CVE-2023-1800 CVE-2024-30850 CVE-2024-33434 CVE-2022-44942 CVE-2022-0665 CVE-2023-27562 CVE-2026-73222 CVE-2026-25951 CVE-2023-31718 CVE-2024-22205 CVE-2024-22204 CVE-2025-61784 CVE-2025-6278 CVE-2024-10833 CVE-2026-77246 CVE-2026-77247 CVE-2026-77248 CVE-2026-77255 CVE-2026-77257 CVE-2026-77258 CVE-2026-77259 CVE-2026-77260 CVE-2026-77262 CVE-2026-77266 CVE-2026-77269 CVE-2026-77270 CVE-2026-115332 CVE-2026-115330 CVE-2024-10902 CVE-2024-10831 CVE-2021-40978 CVE-2026-26216 CVE-2026-53710 CVE-2026-54549 CVE-2023-5572)   # 56 (sixteen batches); CVE-2026-25895, CVE-2019-10867, CVE-2026-115331, CVE-2024-53305, CVE-2026-56266, CVE-2025-2945 and CVE-2023-34238 are partial and left out

# VER[cve] (comment table, "项目 · 复现版本" column) names ONE version since the tenth batch — the author
# asked (2026-12-29) not to mention both the reproduction commit and the fix commit there; the fix
# commit stays in the report (sections 1 and 3.5). Earlier VER entries keep the old two-SHA wording.
# The author then asked (2026-12-29) that it be clear exactly WHICH versions are affected: reports/README.md
# got separate 影响版本 / 复现版本 columns, and from the eleventh batch on VER is written as
#   `<short sha>（影响 <advisory range>）`   e.g.  `d5bb4e63`（影响 <= 0.9.3）
# — one commit, plus the advisory's affected range; no fix commit.
# Never use a top-level variable named `cve`/`id`/`run` here: callers source this file and keep using their own.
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
