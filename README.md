# 使用 YASA 复现的 N-day 漏洞（Python / Go / PHP / JavaScript）

[antgroup/YASA-Engine](https://github.com/antgroup/YASA-Engine) 开源共建计划 [「YASA 漏洞复现实践」任务（#57）](https://github.com/antgroup/YASA-Engine/issues/57) 的提交材料。认领记录：[#57 评论（5 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8118496305)、[#57 评论（CVE-2025-7404）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8136195196)、[#57 评论（第二批 5 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8137661775)、[#57 评论（mcp-atlassian 2 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8138764358)、[#57 评论（goshs 3 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8142144018)、[#57 评论（第五批 5 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8143811124)、[#57 评论（第六批 4 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8154159988)、[#57 评论（第七批 3 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8171554077)、[#57 评论（第八批 2 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8172710894)、[#57 评论（第九批 2 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8174618159)、[#57 评论（第十批 2 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8175364817)、[#57 评论（第十一批 13 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8248136175)、[#57 评论（第十二批 2 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8248151958)、[#57 评论（第十三批 2 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8300917827)、[#57 评论（第十四批 3 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8306507863)、[#57 评论（第十五批 1 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8306870994)、[#57 评论（第十六批 1 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8308724184)。

| CVE | 目标项目（stars） | 语言 | 影响版本 | 复现版本 | 类型 | 入口 → sink | 报告 |
|---|---|---|---|---|---|---|---|
| CVE-2021-43857（CVSS 9.8） | [Gerapy](https://github.com/Gerapy/Gerapy)（3.5k+） | Python | Gerapy < 0.9.8 | `2a181adc`（tag v0.9.7） | 命令注入 | `project_configure` → `Popen(shell=True)` | [报告](CVE-2021-43857_gerapy_python.md) |
| CVE-2021-32849（CVSS 8.8） | [Gerapy](https://github.com/Gerapy/Gerapy)（3.5k+） | Python | Gerapy < 0.9.9（advisory 口径；代码层面 0.9.8 起已是 `shell=False`） | `2a181adc`（tag v0.9.7） | 命令注入 | `project_clone` → `Popen(shell=True)` | [报告](CVE-2021-32849_gerapy_python.md) |
| CVE-2025-54802（CVSS 9.8） | [pyload](https://github.com/pyload/pyload)（3.9k+） | Python | pyload-ng < 0.5.0b3.dev90 | `df094db6`（2025-07-16） | 路径穿越 → 任意文件写入 | `addcrypted` → `open(path, "wb")` | [报告](CVE-2025-54802_pyload_python.md) |
| CVE-2024-31457 | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin)（25k+） | Go | gin-vue-admin 2024-04-09 修复之前的全部版本 | `7bc7c305`（2024-04-07） | 路径穿越 → 任意文件覆盖 | `AutoPlug` → `os.OpenFile` | [报告](CVE-2024-31457_gin-vue-admin_go.md) |
| CVE-2025-66410 | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin)（25k+） | Go | gin-vue-admin 2025-12-01 修复之前的版本 | `cf022f49`（2025-12-01） | 路径穿越 → 任意文件删除 | `RemoveChunk` → `os.RemoveAll` | [报告](CVE-2025-66410_gin-vue-admin_go.md) |
| CVE-2025-7404（Medium） | [Calibre-Web](https://github.com/janeczku/calibre-web)（18.7k+） | Python | Calibre-Web 0.6.24（pip 包 `calibreweb <= 0.6.24`）、Autocaliweb 0.7.0（通告标注） | `5f76bc3b`（2026-08-01，相关代码与 0.6.24 相同） | OS 命令注入（CWE-78） | `ajax_config` → `check_unrar` → `subprocess.Popen` | [报告](CVE-2025-7404_calibre-web_python.md) |
| CVE-2024-8537（CVSS 9.1） | [AgentScope](https://github.com/modelscope/agentscope)（38k+） | Python | agentscope <= 0.1.1 | `6178c29b`（v0.1.1 之后 5 个提交） | 路径穿越 → 任意文件删除 | `_delete_workflow` → `os.remove` | [报告](CVE-2024-8537_agentscope_python.md) |
| CVE-2024-8551（CVSS 9.1） | [AgentScope](https://github.com/modelscope/agentscope)（38k+） | Python | agentscope <= 0.1.1（advisory 标注；实际到 2025-05 删除该模块前都没有路径校验） | `d3fdc148`（tag v0.1.5dev） | 路径穿越 → 工作流文件读写 | `_save_workflow` / `_load_workflow` → `open` | [报告](CVE-2024-8551_agentscope_python.md) |
| CVE-2024-8524（CVSS 7.5） | [AgentScope](https://github.com/modelscope/agentscope)（38k+） | Python | agentscope <= 0.1.1（advisory 标注；实际到 2025-05 删除该模块前都没有路径校验） | `d3fdc148`（tag v0.1.5dev） | 路径穿越 → 任意 JSON 文件读取 | `_read_examples` → `open` | [报告](CVE-2024-8524_agentscope_python.md) |
| CVE-2025-6773（CVSS 5.3） | [LightRAG](https://github.com/HKUDS/LightRAG)（41k+） | Python | lightrag-hku < 1.3.8 | `44daf515`（2025-06-27） | 路径穿越 → 任意文件写入 | `upload_to_input_dir` → `open(path, "wb")` | [报告](CVE-2025-6773_lightrag_python.md) |
| CVE-2025-6854（CVSS 4.3） | [Langchain-Chatchat](https://github.com/chatchat-space/Langchain-Chatchat)（38k+） | Python | langchain-chatchat <= 0.3.1（advisory 未标注修复版本） | `a6a9193b`（tag v0.3.1） | 路径穿越 → 任意文件写入 | `files`（`POST /v1/files`）→ `open(path, "wb")` | [报告](CVE-2025-6854_langchain-chatchat_python.md) |
| CVE-2026-73498（CVSS 7.7） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | `upload_attachment`（`confluence_upload_attachment`）→ `open(path, "rb")` | [报告](CVE-2026-73498_mcp-atlassian_python.md) |
| CVE-2026-77253（CVSS 7.1） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | `update_issue`（`attachments` 字段）→ `open(path, "rb")` | [报告](CVE-2026-77253_mcp-atlassian_python.md) |
| CVE-2026-35471（CVSS 9.8） | [goshs](https://github.com/patrickhener/goshs)（1k+） | Go | goshs 2026-04-01 修复之前的全部版本（Go 模块 `< 1.1.5-0.20260401172448-237f3af891a9`，v2 模块 `< 2.0.0`） | `1b130f28`（v2.0.0-beta.2 之后 2 个提交） | 路径穿越 → 任意文件/目录删除 | `deleteFile` → `os.RemoveAll` | [报告](CVE-2026-35471_goshs_go.md) |
| CVE-2026-35392（CVSS 9.8） | [goshs](https://github.com/patrickhener/goshs)（1k+） | Go | goshs 2026-04-01 修复之前的全部版本（Go 模块 `< 1.1.5-0.20260401172448-237f3af891a9`，v2 模块 `< 2.0.0`） | `1b130f28`（v2.0.0-beta.2 之后 2 个提交） | 路径穿越 → 任意文件写入 | `put`（PUT 上传）→ `os.Create` | [报告](CVE-2026-35392_goshs_go.md) |
| CVE-2026-35393（CVSS 9.8） | [goshs](https://github.com/patrickhener/goshs)（1k+） | Go | goshs 2026-04-01 修复之前的全部版本（Go 模块 `< 1.1.5-0.20260401172448-237f3af891a9`，v2 模块 `< 2.0.0`） | `1b130f28`（v2.0.0-beta.2 之后 2 个提交） | 路径穿越 → 任意文件写入 | `upload`（POST multipart 上传）→ `os.Create` | [报告](CVE-2026-35393_goshs_go.md) |
| CVE-2026-66063（CVSS 6.5） | [goshs](https://github.com/goshs-labs/goshs) v2（1k+） | Go | goshs v2 <= 2.1.4（修复版本 2.1.5） | `ddd2eb94`（v2.1.4 之后 43 个提交） | 路径穿越 → 共享目录之外的文件写入 | `upload`（multipart 文件名 `..`）→ `os.Create` | [报告](CVE-2026-66063_goshs_go.md) |
| CVE-2026-22786（High） | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin)（25k+） | Go | gin-vue-admin <= v2.8.7 | `567a8eb9`（v2.8.7 之后 12 个提交） | 路径穿越 → 任意文件写入 | `BreakpointContinueFinish` → `utils.MakeFile` → `os.OpenFile` | [报告](CVE-2026-22786_gin-vue-admin_go.md) |
| CVE-2024-52010（High） | [zoraxy](https://github.com/tobychui/zoraxy)（5.6k+） | Go | zoraxy >= 2.6.1，< 3.1.3 | `e79a70b7`（v3.1.2 之后 4 个提交） | 命令注入（CWE-78） | `HandleCreateProxySession` → `CreateNewConnection` → `exec.Command(… "bash", "-c", …)` | [报告](CVE-2024-52010_zoraxy_go.md) |
| CVE-2023-37477（CVSS 8.8） | [1Panel](https://github.com/1Panel-dev/1Panel)（37k+） | Go | 1Panel < 1.4.3 | `1d6f1b0e`（v1.4.2 之后 3 个提交） | 命令注入（CWE-78） | `OperateIPRule` → `OperateAddressRule` → firewalld 客户端 `RichRules` → `cmd.Execf` → `bash -c` | [报告](CVE-2023-37477_1panel_go.md) |
| CVE-2024-39907（CVSS 9.8） | [1Panel](https://github.com/1Panel-dev/1Panel)（37k+） | Go | 1Panel < 1.10.12-lts | `03415877`（v1.10.10-lts 之后 2 个提交） | SQL 注入（CWE-89） | `SearchCommand` → `WithOrderRuleBy` 闭包 → GORM `Order(fmt.Sprintf(...))` | [报告](CVE-2024-39907_1panel_go.md) |
| CVE-2023-1800（CVSS 9.8） | [go-fastdfs](https://github.com/sjqzhang/go-fastdfs)（4.1k+） | Go | go-fastdfs <= 1.4.3（advisory 原文；实际 v1.4.4 仍受影响，v1.4.5 起修复） | `47e90390`（tag v1.4.4） | 路径穿越 → 任意文件写入 | `upload`（`path` 表单参数）→ `SaveUploadFile` → `os.Create` | [报告](CVE-2023-1800_go-fastdfs_go.md) |
| CVE-2024-30850（CVSS 8.8） | [CHAOS](https://github.com/tiagorlampert/CHAOS)（2.8k+） | Go | CHAOS v5.0.1 及之前的所有版本（advisory 口径；到 2022-07 修复前代码未变） | `8963de25`（2022-04-08） | 命令注入（CWE-78） | `generateBinaryPostHandler` → `BuildClient` → `exec.Command("sh", "-c", …)` | [报告](CVE-2024-30850_chaos_go.md) |
| CVE-2024-33434（CVSS 9.8） | [CHAOS](https://github.com/tiagorlampert/CHAOS)（2.8k+） | Go | CHAOS v5.0.1 及之前的所有版本（advisory 口径；到 2022-07 修复前代码未变） | `8963de25`（2022-04-08） | 命令注入（CWE-78） | `generateBinaryPostHandler` → `BuildClient` → `handleFilename` → `exec.Command("sh", "-c", …)` | [报告](CVE-2024-33434_chaos_go.md) |
| CVE-2022-44942（CVSS 8.1） | [casdoor](https://github.com/casdoor/casdoor)（15k+） | Go | casdoor < v1.126.1 | `7b0b426a`（tag v1.103.0） | 路径穿越 → 任意文件删除 | `DeleteResource` → `object.DeleteFile` → `FileSystem.Delete` → `os.Remove` | [报告](CVE-2022-44942_casdoor_go.md) |
| CVE-2022-0665（CVSS 6.5） | [Pimcore](https://github.com/pimcore/pimcore)（3.9k+） | PHP | pimcore/pimcore < 10.3.2 | `fe155c8f`（v10.3.1 之后 7 个提交） | 路径穿越 → 任意文件删除 | `importAction`（`importFile` 参数）→ `unlink` | [报告](CVE-2022-0665_pimcore_php.md) |
| CVE-2023-27562（CVSS 6.5） | [n8n](https://github.com/n8n-io/n8n)（216k+） | JavaScript | n8n < 0.216.1 | `154d9bd0`（n8n@0.216.0 与 n8n@0.216.1 之间） | 路径穿越 → 任意文件读取 | `GET /rest/data/:path`（`req.params.path`）→ `res.sendFile` | [报告](CVE-2023-27562_n8n_javascript.md) |
| CVE-2026-73222（CVSS 8.8） | [claude-code-templates](https://github.com/davila7/claude-code-templates)（35k+） | JavaScript | claude-code-templates <= 1.29.2 | `acdb5893`（2026-07-14） | OS 命令注入（CWE-78） | `POST /api/install-agent`（`agentName`）→ `child_process.spawn(…, { shell: true })` | [报告](CVE-2026-73222_claude-code-templates_javascript.md) |
| CVE-2026-25951（High） | [FUXA](https://github.com/frangoteam/FUXA)（5.4k+） | JavaScript | FUXA <= 1.2.10 | `aced6ad0`（v1.2.10 之后） | 路径穿越（净化绕过）→ 任意文件读取 | `GET /api/download`（`req.query.name`）→ `res.sendFile` | [报告](CVE-2026-25951_fuxa_javascript.md) |
| CVE-2023-31718（CVSS 7.5） | [FUXA](https://github.com/frangoteam/FUXA)（5.4k+） | JavaScript | FUXA <= 1.1.12 | `c8e8073a`（tag v1.1.12） | 路径穿越 → 本地文件包含 / 任意文件读取 | `GET /api/download`（`req.query.name`）→ `res.sendFile` | [报告](CVE-2023-31718_fuxa_javascript.md) |
| CVE-2024-22205（CVSS 9.1） | [whoogle-search](https://github.com/benbusby/whoogle-search)（11.5k+） | Python | Whoogle Search <= 0.8.3 | `8830615a`（v0.8.3 之后 6 个提交） | 服务端请求伪造（CWE-918） | `GET /window`（`location`）→ `send(base_url)` → `requests.get` | [报告](CVE-2024-22205_whoogle-search_python.md) |
| CVE-2024-22204（CVSS 5.3） | [whoogle-search](https://github.com/benbusby/whoogle-search)（11.5k+） | Python | Whoogle Search <= 0.8.3 | `8830615a`（v0.8.3 之后 6 个提交） | 路径穿越 → 任意文件写入（内容受限） | `POST /config`（`name`）→ `os.path.join` → `open(…, 'wb')` / `pickle.dump` | [报告](CVE-2024-22204_whoogle-search_python.md) |
| CVE-2025-61784（CVSS 7.6） | [LLaMA-Factory](https://github.com/hiyouga/LLaMA-Factory)（76.7k+） | Python | llamafactory <= 0.9.3 | `d5bb4e63`（v0.9.3 之后） | 服务端请求伪造（CWE-918）/ 本地文件包含（CWE-98） | `POST /v1/chat/completions` 请求体的 `image_url` → `requests.get`（`open`） | [报告](CVE-2025-61784_llama-factory_python.md) |
| CVE-2025-6278（CVSS 5.5） | [Upsonic](https://github.com/Upsonic/Upsonic)（8.0k+） | Python | upsonic < 0.56.0（0.55.6 及之前） | `f5dd5df1`（0.55.6 之后） | 路径穿越 → 任意文件写入 / 删除（CWE-22） | `POST /markdown/upload` 的 `file.filename` → `os.path.join` → `open(…, 'wb')` / `os.remove` | [报告](CVE-2025-6278_upsonic_python.md) |
| CVE-2024-10833（CVSS 9.1） | [DB-GPT](https://github.com/eosphoros-ai/DB-GPT)（20.5k+） | Python | dbgpt < 0.6.2 | `b392d51a`（v0.6.1 之后） | 路径穿越 → 任意文件写入 | `POST /knowledge/{space_name}/document/upload` 的 `space_name` / `doc_file.filename` → `shutil.move` | [报告](CVE-2024-10833_db-gpt_python.md) |
| CVE-2026-77246（CVSS 7.4） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | 附件上传工具（Confluence / Jira）的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77246_mcp-atlassian_python.md) |
| CVE-2026-77247（High） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | 附件上传工具（Confluence / Jira）的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77247_mcp-atlassian_python.md) |
| CVE-2026-77248（CVSS 8.6） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | `confluence_upload_attachment` 的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77248_mcp-atlassian_python.md) |
| CVE-2026-77255（CVSS 8.6） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | Jira `update_issue`（`attachments` 字段）→ `open(file_path, "rb")` | [报告](CVE-2026-77255_mcp-atlassian_python.md) |
| CVE-2026-77257（High） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | 附件上传工具（Confluence / Jira）的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77257_mcp-atlassian_python.md) |
| CVE-2026-77258（CVSS 7.7） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | `confluence_upload_attachment` 的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77258_mcp-atlassian_python.md) |
| CVE-2026-77259（CVSS 7.7） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | `confluence_upload_attachment` 的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77259_mcp-atlassian_python.md) |
| CVE-2026-77260（High） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | 附件上传工具（Confluence / Jira）的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77260_mcp-atlassian_python.md) |
| CVE-2026-77262（CVSS 8.6） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | `confluence_upload_attachment` 的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77262_mcp-atlassian_python.md) |
| CVE-2026-77266（CVSS 6.5） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | 附件上传工具（Confluence / Jira）的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77266_mcp-atlassian_python.md) |
| CVE-2026-77269（CVSS 6.5） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | `confluence_upload_attachments`（批量）的 `file_paths` → `open(file_path, "rb")` | [报告](CVE-2026-77269_mcp-atlassian_python.md) |
| CVE-2026-77270（CVSS 6.5） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian)（6.2k+） | Python | mcp-atlassian < 0.22.0 | `4067d1db`（v0.21.1 之后 61 个提交） | 路径穿越 → 任意文件读取并外传（MCP 工具） | 附件上传工具（Confluence / Jira）的 `file_path` → `open(file_path, "rb")` | [报告](CVE-2026-77270_mcp-atlassian_python.md) |
| CVE-2026-115332（CVSS 8.8） | [uselotus/lotus](https://github.com/uselotus/lotus)（1.8k+） | Python | lotus ≤ 0.10.2（advisory 未标注修复版本，`main` 仍未修） | `f908380b`（tag 0.10.2） | SQL 注入（CWE-89） | 组织设置 `subscription_filter_keys` → `group_by` → `Template(COUNTER_CAGG_QUERY).render()` → `cursor.execute(day_query)` | [报告](CVE-2026-115332_lotus_python.md) |
| CVE-2026-115330（CVSS 8.8） | [uselotus/lotus](https://github.com/uselotus/lotus)（1.8k+） | Python | lotus ≤ 0.10.2（advisory 未标注修复版本，`main` 仍未修） | `f908380b`（tag 0.10.2） | SQL 注入（CWE-89） | `POST /app/metrics/` 的 `custom_sql` → `Template(combined_query).render()` → `cursor.execute(query)` | [报告](CVE-2026-115330_lotus_python.md) |
| CVE-2024-10902（CVSS 9.1） | [DB-GPT](https://github.com/eosphoros-ai/DB-GPT)（20.5k+） | Python | dbgpt 0.6.0（advisory 与 OSV 只标注 v0.6.0；修复提交 `ad1e8e27` 于 2025-01-03 合入，下一个发布版 v0.7.0 里该模块已迁移） | `b3429556`（tag v0.6.0） | 路径穿越 → 任意文件写入（插件目录，可写 `__init__.py` 导致 RCE） | `POST /v1/personal/agent/upload` 的 `doc_file.filename` → `os.path.join(self.plugin_dir, …)` → `shutil.move` / `os.remove`（`plugin_hub.py:176` / `:172`） | [报告](CVE-2024-10902_db-gpt_python.md) |
| CVE-2024-10831（CVSS 9.1） | [DB-GPT](https://github.com/eosphoros-ai/DB-GPT)（20.5k+） | Python | dbgpt 0.6.0（advisory 与 OSV 只标注 v0.6.0；与 CVE-2024-10833 同一修复 `780ce803`，随 0.6.2 发布） | `b3429556`（tag v0.6.0） | 路径穿越 → 任意文件写入（上传文件名 `doc_file.filename` 未校验） | `POST /knowledge/{space_name}/document/upload` 的 `doc_file.filename` → `os.path.join(…, doc_file.filename)` → `shutil.move`（`api.py:351`） | [报告](CVE-2024-10831_db-gpt_python.md) |
| CVE-2021-40978（CVSS 7.5） | [mkdocs](https://github.com/mkdocs/mkdocs)（22.6k+） | Python | mkdocs 1.2.2（advisory 标注 `= 1.2.2`，1.2.3 修复；修复提交 `57540911` 于 2021-10-11 合入） | `52ed45a5`（tag 1.2.2） | 路径穿越 → 任意文件读取（内置开发服务器 `mkdocs serve`） | 请求路径 `environ["PATH_INFO"]` → `path` → `os.path.join(self.root, rel_file_path)` → `open(file_path, "rb")`（`livereload/__init__.py:202`） | [报告](CVE-2021-40978_mkdocs_python.md) |
| CVE-2026-26216（CVSS 10.0） | [crawl4ai](https://github.com/unclecode/crawl4ai)（89.5k+） | Python | crawl4ai < 0.8.0（自带的 Docker API 服务器；修复提交 `f6f7f1b5` 即 v0.8.0 发布提交，2026-01-17） | `60d61739`（tag v0.7.8） | 代码执行（`/crawl` 的 `hooks.code` 被 `exec`，沙箱白名单含 `__import__`） | `POST /crawl` 的 `crawl_request.hooks.code` → `hooks_config` → `handle_crawl_request` → `attach_user_hooks_to_crawler` → `compile_hook` → `exec(hook_code, namespace)`（`hook_manager.py:150`） | [报告](CVE-2026-26216_crawl4ai_python.md) |
| CVE-2026-53710（CVSS 10.0） | [mcp-context-forge](https://github.com/IBM/mcp-context-forge)（5.0k+） | Python | mcp-contextforge-gateway <= 1.0.1（`python_sandbox_server` 子项目；修复提交 `63a2900e` 为 2026-05-25 的合并提交，修复版本 1.0.2） | `03531fc9`（tag v1.0.1） | 代码执行（MCP 工具 `execute_code` 的 `code` 经 RestrictedPython 编译后 `exec`，沙箱可用 `getattr` 绕过、HTTP 传输无鉴权） | MCP 工具 `execute_code(code)` → `sandbox.execute(code)` → `compile_restricted_exec(code, "<sandbox>")` → `exec(compiled.code, safe_globals, local_vars)`（`server_fastmcp.py:566`） | [报告](CVE-2026-53710_mcp-context-forge_python.md) |
| CVE-2026-54549（CVSS 8.3） | [meta-ads-mcp](https://github.com/pipeboard-co/meta-ads-mcp)（1.4k+） | Python | meta-ads-mcp < 1.0.115（修复提交 `7d992633`，修复版本 1.0.115） | `e4f872bb`（tag 1.0.113） | SSRF（MCP 工具 `upload_ad_image` 的 `image_url` 被服务端直接请求：`follow_redirects=True`，不校验协议 / 主机 / IP） | MCP 工具 `upload_ad_image(…, image_url)` → `try_multiple_download_methods(image_url)` → `download_image(url)` → `httpx.AsyncClient(follow_redirects=True, …).get(url)`（`core/utils.py:168`） | [报告](CVE-2026-54549_meta-ads-mcp_python.md) |
| CVE-2023-5572（CVSS 10.0） | [vrite](https://github.com/vriteio/vrite)（2.3k+） | JavaScript | `@vrite/sdk` < 0.3.0（后端服务与 SDK 同仓发布，修复提交 `1877683b` 为 0.3.0 的后端重写） | `09b18322`（修复提交的父提交，0.2.1） | SSRF（`/proxy*` 的 `url` 参数被服务端用 `axios.get` 直接请求：只拦 localhost 和点分十进制 IPv4，可绕过，响应回显） | `GET /proxy*` 的 `url` 参数（`request.query.url`）→ `axios.get(targetURL, …)`（`apps/backend/app/src/app.ts:87`） | [报告](CVE-2023-5572_vrite_javascript.md) |

「影响版本」是 advisory 标注的受影响范围；「复现版本」是实际 checkout 并交给 YASA 扫描的那一个提交（短 SHA，括号里是它相对最近发布版的位置），都在影响范围之内。修复提交与完整的版本信息见各报告第 1 节。

## 环境

| 组件 | 版本 |
|---|---|
| YASA-Engine | v0.3.3（源码运行，`main` 分支 `eb812a9`） |
| Node.js | v22.22.2 |
| 解析器 | `deps/uast4py/uast4py`、`deps/uast4go/uast4go`；PHP 为 tree-sitter-php 0.24.2（web-tree-sitter 0.26.8），JavaScript 为 @babel/parser 7.29.2（均为引擎的 npm 依赖） |
| 操作系统 | Ubuntu 24.04 x86_64 |

五十一个漏洞全部使用引擎自带的规则包（`taint-flow-python-default` / `taint-flow-golang-default` / `taint-flow-php-default` / `taint-flow-javascript-default`），没有编写任何自定义 source/sink。其中四十二个直接使用示例规则文件（`resource/example-rule-config/rule_config_*.json`，含 PHP 的 1 个和 JavaScript 的 4 个）；CVE-2025-7404 的规则文件是示例规则文件原样加一项 `entrypoints`（配合 `--entrypointMode ONLY_CUSTOM` 只分析 `ajax_config` 一个入口，因为整包 794 个入口跑不完）；goshs 的三个共用 `rules/rule_config_goshs.json`（示例规则文件 + 3 个 `entrypoints` 项点名三个 net/http handler，入口模式仍为默认的 `BOTH`）；goshs v2 的 CVE-2026-66063（`rule_config_goshs_v2_66063.json`，+1 项）、zoraxy 的 CVE-2024-52010（`rule_config_zoraxy_52010.json`，+1 项）和 go-fastdfs 的 CVE-2023-1800（`rule_config_go-fastdfs_1800.json`，+1 项）同理；1Panel 的 CVE-2023-37477、CVE-2024-39907（`rule_config_1panel_37477.json`、`rule_config_1panel_39907.json`，各 +1 项）是 gin 项目、入口本可自采集，只是整仓数百个入口跑不完，用 `ONLY_CUSTOM` 只分析 advisory 指名的处理器。都见 `rules/`。复现版本均取修复提交之前的代码（见上表）；lotus 的两个尚无修复提交，取 advisory 标注的最后一个受影响版本 `0.10.2`。

## 目录

- `CVE-*.md`：五十一份复现报告，结构按 #57 的报告模板（漏洞背景 / 复现步骤 / 分析过程 / 复现结果 / 经验总结）。
- `evidence/<CVE>/`：`yasa.log`（控制台输出）、`report.sarif`（原始报告）、`findings.tsv`（finding 列表）、`meta.txt`（目标 commit 与规则）、`scan_summary.json`。本地绝对路径已替换为 `$VULN`。每个目录都与同名的 `screenshots/<CVE>.png` 来自同一次运行。
- `screenshots/<CVE>.png`：终端复现截图（已内嵌在各报告第 4 节）。
- `rules/`：带 `entrypoints` 项的规则文件——`rule_config_calibre-web_7404.json`、`rule_config_goshs_v2_66063.json`、`rule_config_zoraxy_52010.json`、`rule_config_1panel_37477.json`、`rule_config_1panel_39907.json`（各 +1 项）、`rule_config_goshs.json`（+3 项）、`rule_config_go-fastdfs_1800.json`（+1 项）。
- `scripts/`：截图里用到的包装脚本——`run_target.sh` 负责 clone / checkout 并调用 YASA，`show_evidence.py` 从 SARIF 中打印指定 finding；`shoot.sh` / `shoot_all.sh` 是生成截图的脚本。

## 与 #57 报告模板的对应

四十九份报告使用同一套章节编号，逐项对应 [#57 的报告模板](https://github.com/antgroup/YASA-Engine/issues/57)：

| 模板项 | 报告中的位置 |
|---|---|
| 标题 `使用YASA复现[语言][CVE编号]漏洞` | 各报告标题 |
| 漏洞背景：漏洞基本信息 / 影响范围和危害 | 第 1 节：信息表（编号、类型、评分、目标项目、影响版本、修复提交、复现所用版本）+ 漏洞描述 |
| 复现步骤：YASA 环境搭建过程 | 2.1 环境（版本表 + 从源码启动的命令） |
| 复现步骤：YASA 分析配置 | 2.2 获取漏洞版本、2.3 YASA 分析配置（语言、规则包、规则文件、扫描范围） |
| 复现步骤：检测执行流程 | 2.4 执行（完整命令与耗时）；实际操作见第 4 节截图 |
| 分析过程：YASA 检测结果解读 | 3.2 YASA 输出解读（扫描概要 + SARIF 摘录 + 污点流） |
| 分析过程：关键证据链分析 | 3.3 关键证据链 |
| 分析过程：误排除过程 | 3.4 误报排除（finding 分流数据） |
| 复现结果：漏洞验证截图 | 第 4 节内嵌的终端复现截图 |
| 复现结果：YASA 输出结果 | 3.2 的概要与 SARIF 摘录；完整输出见 `evidence/<CVE>/` |
| 复现结果：与传统工具对比（可选） | 未做 |
| 经验总结：难点与解决方案 / 使用技巧 / 改进建议 | 5.1 / 5.2 / 5.3 |

## 通用流程

五十一个漏洞按同一套流程复现，可以直接套用到其他 CVE：

1. 从 advisory 读出目标项目、影响版本和修复提交，取修复提交的父提交（或 advisory 标注的最后一个漏洞版本）作为复现版本。
2. 用修复提交的 diff 定位漏洞函数所在目录，只对该目录做定向扫描（全仓扫描慢且噪声大）；目录本身仍然很大时，用规则文件的 `entrypoints` + `--entrypointMode ONLY_CUSTOM` 只分析 diff 涉及的入口（CVE-2025-7404）。Go 项目有两点不同：net/http 项目的路由引擎不采集，范围里没有 `main()` 时自带采集器一个入口都没有；规则文件 `entrypoints` 的 `filePath` 相对扫描根目录（`--sourcePath`）解析，只扫子目录时路径要跟着扫描根改（goshs 第一次只扫 `httpserver/` 时写成 `/httpserver/updown.go`，一个入口都没匹配上）——goshs 的做法是整仓扫描（体积小）并用 `entrypoints` 点名三个 handler。PHP 项目只从 `*Controller` 类的带参公开方法收集入口（规则文件的 `entrypoints` 对 PHP 不生效），所以候选只挑修复提交改到 Symfony / Laravel 控制器、且 sink 写在第一个 `throw` 之前的 CVE，直接扫控制器目录；JavaScript 项目先看修复 diff 确认源和 sink 在哪个文件，`--sourcePath` 可以直接给文件（claude-code-templates 的目录扫描被压缩打包产物拖到超时，改为只扫 `sandbox-server.js`）。
3. 按 `sinkInfo.sinkAttribute` 过滤出漏洞类型，再用 `entrypoint.functionName` 对准 advisory 提到的接口，按 `(文件, 行)` 去重。
4. 对照漏洞版本源码和修复提交，确认污点流的 source、传播和 sink 与 advisory 描述一致。

## 复现

```bash
git clone https://github.com/antgroup/YASA-Engine.git && cd YASA-Engine && bash install_deps.sh
# 对单个目标（以 Gerapy 为例）：
git clone --depth 1 --branch v0.9.7 https://github.com/Gerapy/Gerapy.git
node -r tsx/cjs src/main.ts \
  --language python \
  --sourcePath /path/to/Gerapy/gerapy/server/core \
  --checkerPackIds taint-flow-python-default \
  --ruleConfigFile resource/example-rule-config/rule_config_python.json \
  --report ./report --workerCount 8

# CVE-2025-7404 多两项：规则文件是示例文件 + 1 个 entrypoints 项（见 rules/），并限定入口模式：
node -r tsx/cjs src/main.ts \
  --language python \
  --sourcePath /path/to/calibre-web/cps \
  --checkerPackIds taint-flow-python-default \
  --ruleConfigFile /path/to/rules/rule_config_calibre-web_7404.json \
  --entrypointMode ONLY_CUSTOM \
  --report ./report --workerCount 8

# goshs 的三个 CVE 共用一次扫描：整仓（含 main），规则文件是示例文件 + 3 个 entrypoints 项，入口模式为默认值：
node -r tsx/cjs src/main.ts \
  --language golang \
  --sourcePath /path/to/goshs \
  --checkerPackIds taint-flow-golang-default \
  --ruleConfigFile /path/to/rules/rule_config_goshs.json \
  --report ./report --workerCount 8

# Pimcore CVE-2022-0665：Symfony 控制器目录，示例规则文件（PHP 入口从 *Controller 类的带参公开方法收集）：
node -r tsx/cjs src/main.ts \
  --language php \
  --sourcePath /path/to/pimcore/bundles/AdminBundle/Controller \
  --checkerPackIds taint-flow-php-default \
  --ruleConfigFile resource/example-rule-config/rule_config_php.json \
  --report ./report --workerCount 8

# n8n CVE-2023-27562：主进程包；claude-code-templates CVE-2026-73222 则把 --sourcePath 直接指到 cli-tool/src/sandbox-server.js 这一个文件；
# FUXA 的 CVE-2026-25951 / CVE-2023-31718 则扫 server/api 目录（引擎会顺着 require 把目录外的 server/runtime/utils.js 一并分析）；
# vrite 的 CVE-2023-5572 只扫 apps/backend/app/src（2 个文件）：
node -r tsx/cjs src/main.ts \
  --language javascript \
  --sourcePath /path/to/n8n/packages/cli/src \
  --checkerPackIds taint-flow-javascript-default \
  --ruleConfigFile resource/example-rule-config/rule_config_js.json \
  --report ./report --workerCount 8
```

其余目标的命令见各自报告的"复现步骤"。所有漏洞均为已公开并已修复的历史漏洞，本仓库只包含静态分析结果，不包含可运行的利用代码。

## 过程中发现的 YASA 引擎问题

- Go 入口收集的两处限制（复现 goshs 时确认，见 CVE-2026-35471 报告 2.3）：扫描范围里没有 `main` 函数时 `go-default-taint-checker` 直接返回，连规则文件里写明的 `entrypoints` 也不会加载；自带规则包没有 net/http 路由（`http.HandleFunc` / `http.Handle` / `ServeHTTP`）的入口采集，经自定义 mux 注册的 handler 只能靠规则文件点名。
- beego 入口采集器只认 `github.com/astaxie/beego` 和 `github.com/beego/beego/v2/server/web` 两个导入路径（复现 casdoor CVE-2022-44942 时确认，见该报告 5.1）：介于两者之间的 `github.com/beego/beego` v1.12.x 一个路由都采不到，而 beego 的污点源标记又依赖已注册的控制器对象，手写 `entrypoints` 也救不回来（入口 2 个、`Sources marked 0`）。同一仓库在换导入路径之前的 v1.103.0 上 142 个入口、5 分 25 秒出结果。已提 PR [#505](https://github.com/antgroup/YASA-Engine/pull/505) 补上这一代导入路径。
- Go 解析器对 Go 1.26 + 泛型的代码解析不完整（尝试 gonic CVE-2026-49339 时确认）：76 个文件只分析了 67 个，`main` 函数没有被识别，默认模式下 `Valid entrypoints 0`、`Sources marked 0`；规则文件里写明的入口也没有匹配到。另外 alist（326 文件 / 40k 行）在默认模式下 89 秒后 Node 堆内存溢出退出（exit 134），`ONLY_CUSTOM` 模式下 7 个入口的 `Sinks matched 0`。
- 在尝试复现 Java 项目（Apache Kylin，CVE-2022-44621）时发现：`getJavaMainEntryPointAndSource` 遍历 package/class 成员图时缺少 visited 集合，两个类互相 `@Autowired` 时扫描会永久挂起或抛出 `RangeError`，并且其后的 Spring 入口收集不会执行，整份扫描 0 结果。该问题另行向 YASA-Engine 反馈，不在本仓库范围内。
- PHP 入口收集的限制（复现 Pimcore 时确认，见 CVE-2022-0665 报告 5.1）：只从 Sparta / SOA 服务、DataBucket 和 `*Controller` 类（类名以 `Controller` 结尾或继承 `Controller`/`BaseController`）的带参公开方法收集入口，plain PHP 脚本（RaspAP、Codiad）和 ThinkPHP 一类类名不带后缀的控制器一个入口都没有；规则文件里的 `entrypoints` 对 PHP 不生效（`prepareRuleConfigEntryPoints` 在 `context.packages || context.funcs` 上按 `_field` 边查找，而函数在 `topScope.context.funcs` 里，meta-box CVE-2025-14675 写了入口仍是 0 个）。符号解释还有两处会直接丢掉 sink：action 里出现 `throw` 语句（即使在 `if` 里）后，后面的语句不再分析——Pimcore CVE-2023-30855 的 `createCsvAction` 里 `fopen($exportFile, 'a')` 写在 `throw $this->createNotFoundException()` 之后，就没有报出（已提 PR [#509](https://github.com/antgroup/YASA-Engine/pull/509)：没有 `else` 的 `if` 不再向外传播 `throw` 信号，pimcore 同一配置 67 → 99 条）；`foreach` 内 if / elseif 链前两个分支都 `return` 时第三个分支也不分析（CVE-2019-10867 的 `unserialize` 一环）。此外只跟随 `$this->method()` 调用（跨类、静态方法、全局函数都不跟，Mautic 的 `FileManagerController` → `fileManager->deleteFile()` 因此覆盖不到）；示例规则里的 `include`/`require` 作为语言结构从来匹配不到 sink（PrivateBin CVE-2025-64714 的 LFI 无法命中）；控制台的 Findings 按入口累计，SARIF 输出时会合并同一入口同一 sink 的多条流（108 → 62）。`--help` 的支持语言列表里也没有 php。
- JavaScript 入口收集与性能（复现 n8n / claude-code-templates / Flowise 时确认）：在类方法里用 `this.app.get(\`/${prefix}/data/:path\`, …)` 注册的 express 路由（n8n）没有被采成 HTTP 入口，只能靠"无调用者函数"兜底入口解释到；claude-code-templates 单文件扫描里 `const app = express(); app.post('/api/install-agent', …)` 这种标准写法的处理器同样没有 `HTTP` 属性；Flowise（`this.app = express()` + `this.app.use('/api/v1', router)`）`packages/` 下 761 个文件、2,149 个入口全是 `fullCallGraphMade`，CVE-2025-71338 的 `req.body` → `addBase64FilesToStorage` → `fs.writeFileSync` 没有报出。另外，压缩的打包产物（claude-code-templates 的 `analytics-web/_astro/*.js`）会让单个入口解释 20 分钟以上直到超时；promisified 的 `exec`、异步 `fs.readFile/writeFile/unlink` 都不是 sink（claudecodeui CVE-2026-31861 未命中）。
- JavaScript 入口与传播的另几处（复现 FUXA 时确认，见 CVE-2026-25951 报告 5.3）：`express.Router()` 实例上的匿名处理器——`commandApp.get('/api/download', secureFnc, function (req, res) { … })`——同样没有 `HTTP` 属性，靠 `fullCallGraphMade` 兜底入口解释到；`--sourcePath` 只是起点，目录之外只要在磁盘上被 `require` 到的文件也会一并分析（`server/api` 的 16 个文件变成 17 个，入口 28 → 52），所以稀疏检出与完整克隆的数字会不同；外层块声明的 `let` 在嵌套 `if` 里重新赋值、且内层块又声明新变量时，分支合并后这个变量会解析成另一个字段的值、污点丢失（CVE-2026-25895 的 `destination` 因此没有流，只报出同一 sink 上 `fullPath` 的流，未计入；根因是分支值树里临时节点的 uuid 碰撞，已提 PR [#508](https://github.com/antgroup/YASA-Engine/pull/508) 修复，修复后该流能报出）；示例规则的文件类 sink 没有 `fs.unlinkSync` 和 `res.download`（FUXA CVE-2023-31716 未命中）。
- Python 入口与 sink 匹配（复现 whoogle-search 时确认，见 CVE-2024-22205 报告 5.3）：Flask 处理器既被 `@app.route` 采集为 `HTTP` 入口，又被当作无调用者函数以 `fullCallGraphMade` 入口再执行一次，同一条流在 SARIF 里出现两遍（截图用 `show_evidence.py --http` 固定到路由采集的那条；已提 PR [#506](https://github.com/antgroup/YASA-Engine/pull/506) 在输出阶段合并，simplelogin 556 → 335 条、无丢失）；Django 的函数视图也能采成 `HTTP` 入口（graphite-web `views.send_email`）；sink 的 `calleeType` 要求导入路径与规则一致——graphite-web 从 `six.moves.http_client` 导入的 `HTTPConnection` 就匹配不到规则里的 `http.client.HTTPConnection.request`；示例规则没有配置 sanitizer（`sanitizers` 为空），`os.path.normpath`/`abspath` 不会切断流。open-webui 这类 FastAPI 项目单个路由文件扫描 `Valid entrypoints 0`，整个 `backend/`（4,896 个文件）15 分钟超时无结果，`app = FastAPI()` + `@app.post` 写在工厂函数里的路由则能采成 HTTP 入口、请求体模型参数算源（LLaMA-Factory `create_chat_completion`，`chat.py` 第 124 / 126 / 137 / 148 行的 `open` / `requests.get` 全部报出），用最小样例实测，`@router.post`（`APIRouter()`）、类方法上的路由、`@app.post`、路径参数、请求体模型参数、`UploadFile` 参数全部能采成 HTTP 入口（Upsonic 的 `app` 从别的模块导入也不影响），open-webui 那次 0 入口的原因没有查明；整包扫描里单个入口内存超过 2 GB 会被 memory-guard 中止但整体仍会超时（Upsonic `src/upsonic`），此时把 `--sourcePath` 缩到接口所在的子包即可；`cloudpickle.loads` 不匹配 `pickle.loads` 规则（Upsonic CVE-2025-6279 未命中）。另外几处（复现 DB-GPT、mcp-atlassian 其余编号时确认）：规则文件 `entrypoints` + `--entrypointMode ONLY_CUSTOM` 指定的入口不会把函数参数标成源——mcp-atlassian 的 `upload_attachment` 工具在默认模式下有 22 条流到达 `open`，`ONLY_CUSTOM`（属性写 `MCPTool` 或 `HTTP`）下一条都没有，所以 MCP 工具项目只能整包默认扫描；`os.makedirs`、`tempfile.mkstemp(dir=…)` 不在 sink 里（DB-GPT CVE-2024-10833 的 `space_name` 要到后面的 `shutil.move` 才报出）；`Flask.send_from_directory` 规则因大小写写错匹配不到任何写法、`send_file` 没有规则（Weave CVE-2024-7340 未命中；已提 PR [#507](https://github.com/antgroup/YASA-Engine/pull/507) 修正并补上 `send_file`）；没有调用者的普通函数（库 API，如 keras `get_file`）参数不是源。
