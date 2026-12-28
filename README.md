# 使用 YASA 复现的 N-day 漏洞（Python / Go）

[antgroup/YASA-Engine](https://github.com/antgroup/YASA-Engine) 开源共建计划 [「YASA 漏洞复现实践」任务（#57）](https://github.com/antgroup/YASA-Engine/issues/57) 的提交材料。认领记录：[#57 评论（5 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8118496305)、[#57 评论（CVE-2025-7404）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8136195196)、[#57 评论（第二批 5 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8137661775)、[#57 评论（mcp-atlassian 2 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8138764358)、[#57 评论（goshs 3 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8142144018)、[#57 评论（第五批 5 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8143811124)、[#57 评论（第六批 4 个）](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8154159988)。

| CVE | 目标项目（stars） | 语言 | 类型 | 入口 → sink | 报告 |
|---|---|---|---|---|---|
| CVE-2021-43857（CVSS 9.8） | [Gerapy](https://github.com/Gerapy/Gerapy) v0.9.7（3.5k+） | Python | 命令注入 | `project_configure` → `Popen(shell=True)` | [报告](CVE-2021-43857_gerapy_python.md) |
| CVE-2021-32849（CVSS 8.8） | [Gerapy](https://github.com/Gerapy/Gerapy) v0.9.7（3.5k+） | Python | 命令注入 | `project_clone` → `Popen(shell=True)` | [报告](CVE-2021-32849_gerapy_python.md) |
| CVE-2025-54802（CVSS 9.8） | [pyload](https://github.com/pyload/pyload) `df094db6`（3.9k+） | Python | 路径穿越 → 任意文件写入 | `addcrypted` → `open(path, "wb")` | [报告](CVE-2025-54802_pyload_python.md) |
| CVE-2024-31457 | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin) `7bc7c305`（25k+） | Go | 路径穿越 → 任意文件覆盖 | `AutoPlug` → `os.OpenFile` | [报告](CVE-2024-31457_gin-vue-admin_go.md) |
| CVE-2025-66410 | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin) `cf022f49`（25k+） | Go | 路径穿越 → 任意文件删除 | `RemoveChunk` → `os.RemoveAll` | [报告](CVE-2025-66410_gin-vue-admin_go.md) |
| CVE-2025-7404（Medium） | [Calibre-Web](https://github.com/janeczku/calibre-web) `5f76bc3b`（18.7k+） | Python | OS 命令注入（CWE-78） | `ajax_config` → `check_unrar` → `subprocess.Popen` | [报告](CVE-2025-7404_calibre-web_python.md) |
| CVE-2024-8537（CVSS 9.1） | [AgentScope](https://github.com/modelscope/agentscope) `6178c29b`（38k+） | Python | 路径穿越 → 任意文件删除 | `_delete_workflow` → `os.remove` | [报告](CVE-2024-8537_agentscope_python.md) |
| CVE-2024-8551（CVSS 9.1） | [AgentScope](https://github.com/modelscope/agentscope) `d3fdc148`（38k+） | Python | 路径穿越 → 工作流文件读写 | `_save_workflow` / `_load_workflow` → `open` | [报告](CVE-2024-8551_agentscope_python.md) |
| CVE-2024-8524（CVSS 7.5） | [AgentScope](https://github.com/modelscope/agentscope) `d3fdc148`（38k+） | Python | 路径穿越 → 任意 JSON 文件读取 | `_read_examples` → `open` | [报告](CVE-2024-8524_agentscope_python.md) |
| CVE-2025-6773（CVSS 5.3） | [LightRAG](https://github.com/HKUDS/LightRAG) `44daf515`（41k+） | Python | 路径穿越 → 任意文件写入 | `upload_to_input_dir` → `open(path, "wb")` | [报告](CVE-2025-6773_lightrag_python.md) |
| CVE-2025-6854（CVSS 4.3） | [Langchain-Chatchat](https://github.com/chatchat-space/Langchain-Chatchat) `v0.3.1`（38k+） | Python | 路径穿越 → 任意文件写入 | `files`（`POST /v1/files`）→ `open(path, "wb")` | [报告](CVE-2025-6854_langchain-chatchat_python.md) |
| CVE-2026-73498（CVSS 7.7） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian) `4067d1db`（6.2k+） | Python | 路径穿越 → 任意文件读取并外传（MCP 工具） | `upload_attachment`（`confluence_upload_attachment`）→ `open(path, "rb")` | [报告](CVE-2026-73498_mcp-atlassian_python.md) |
| CVE-2026-77253（CVSS 7.1） | [mcp-atlassian](https://github.com/sooperset/mcp-atlassian) `4067d1db`（6.2k+） | Python | 路径穿越 → 任意文件读取并外传（MCP 工具） | `update_issue`（`attachments` 字段）→ `open(path, "rb")` | [报告](CVE-2026-77253_mcp-atlassian_python.md) |
| CVE-2026-35471（CVSS 9.8） | [goshs](https://github.com/patrickhener/goshs) `1b130f28`（1k+） | Go | 路径穿越 → 任意文件/目录删除 | `deleteFile` → `os.RemoveAll` | [报告](CVE-2026-35471_goshs_go.md) |
| CVE-2026-35392（CVSS 9.8） | [goshs](https://github.com/patrickhener/goshs) `1b130f28`（1k+） | Go | 路径穿越 → 任意文件写入 | `put`（PUT 上传）→ `os.Create` | [报告](CVE-2026-35392_goshs_go.md) |
| CVE-2026-35393（CVSS 9.8） | [goshs](https://github.com/patrickhener/goshs) `1b130f28`（1k+） | Go | 路径穿越 → 任意文件写入 | `upload`（POST multipart 上传）→ `os.Create` | [报告](CVE-2026-35393_goshs_go.md) |
| CVE-2026-66063（CVSS 6.5） | [goshs](https://github.com/goshs-labs/goshs) v2 `ddd2eb94`（1k+） | Go | 路径穿越 → 共享目录之外的文件写入 | `upload`（multipart 文件名 `..`）→ `os.Create` | [报告](CVE-2026-66063_goshs_go.md) |
| CVE-2026-22786（High） | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin) `567a8eb9`（v2.8.7+12，25k+） | Go | 路径穿越 → 任意文件写入 | `BreakpointContinueFinish` → `utils.MakeFile` → `os.OpenFile` | [报告](CVE-2026-22786_gin-vue-admin_go.md) |
| CVE-2024-52010（High） | [zoraxy](https://github.com/tobychui/zoraxy) `e79a70b7`（v3.1.2+4，5.6k+） | Go | 命令注入（CWE-78） | `HandleCreateProxySession` → `CreateNewConnection` → `exec.Command(… "bash", "-c", …)` | [报告](CVE-2024-52010_zoraxy_go.md) |
| CVE-2023-37477（CVSS 8.8） | [1Panel](https://github.com/1Panel-dev/1Panel) `1d6f1b0ef`（v1.4.2+3，37k+） | Go | 命令注入（CWE-78） | `OperateIPRule` → `OperateAddressRule` → firewalld 客户端 `RichRules` → `cmd.Execf` → `bash -c` | [报告](CVE-2023-37477_1panel_go.md) |
| CVE-2024-39907（CVSS 9.8） | [1Panel](https://github.com/1Panel-dev/1Panel) `034158771`（v1.10.10-lts+2，37k+） | Go | SQL 注入（CWE-89） | `SearchCommand` → `WithOrderRuleBy` 闭包 → GORM `Order(fmt.Sprintf(...))` | [报告](CVE-2024-39907_1panel_go.md) |
| CVE-2023-1800（CVSS 9.8） | [go-fastdfs](https://github.com/sjqzhang/go-fastdfs) `47e90390`（v1.4.4，4.1k+） | Go | 路径穿越 → 任意文件写入 | `upload`（`path` 表单参数）→ `SaveUploadFile` → `os.Create` | [报告](CVE-2023-1800_go-fastdfs_go.md) |
| CVE-2024-30850（CVSS 8.8） | [CHAOS](https://github.com/tiagorlampert/CHAOS) `8963de25`（2.8k+） | Go | 命令注入（CWE-78） | `generateBinaryPostHandler` → `BuildClient` → `exec.Command("sh", "-c", …)` | [报告](CVE-2024-30850_chaos_go.md) |
| CVE-2024-33434（CVSS 9.8） | [CHAOS](https://github.com/tiagorlampert/CHAOS) `8963de25`（2.8k+） | Go | 命令注入（CWE-78） | `generateBinaryPostHandler` → `BuildClient` → `handleFilename` → `exec.Command("sh", "-c", …)` | [报告](CVE-2024-33434_chaos_go.md) |
| CVE-2022-44942（CVSS 8.1） | [casdoor](https://github.com/casdoor/casdoor) `7b0b426a`（v1.103.0，15k+） | Go | 路径穿越 → 任意文件删除 | `DeleteResource` → `object.DeleteFile` → `FileSystem.Delete` → `os.Remove` | [报告](CVE-2022-44942_casdoor_go.md) |

## 环境

| 组件 | 版本 |
|---|---|
| YASA-Engine | v0.3.3（源码运行，`main` 分支 `eb812a9`） |
| Node.js | v22.22.2 |
| 解析器 | `deps/uast4py/uast4py`、`deps/uast4go/uast4go` |
| 操作系统 | Ubuntu 24.04 x86_64 |

二十五个漏洞全部使用引擎自带的规则包（`taint-flow-python-default` / `taint-flow-golang-default`），没有编写任何自定义 source/sink。其中十五个直接使用示例规则文件（`resource/example-rule-config/rule_config_*.json`）；CVE-2025-7404 的规则文件是示例规则文件原样加一项 `entrypoints`（配合 `--entrypointMode ONLY_CUSTOM` 只分析 `ajax_config` 一个入口，因为整包 794 个入口跑不完）；goshs 的三个共用 `rules/rule_config_goshs.json`（示例规则文件 + 3 个 `entrypoints` 项点名三个 net/http handler，入口模式仍为默认的 `BOTH`）；goshs v2 的 CVE-2026-66063（`rule_config_goshs_v2_66063.json`，+1 项）、zoraxy 的 CVE-2024-52010（`rule_config_zoraxy_52010.json`，+1 项）和 go-fastdfs 的 CVE-2023-1800（`rule_config_go-fastdfs_1800.json`，+1 项）同理；1Panel 的 CVE-2023-37477、CVE-2024-39907（`rule_config_1panel_37477.json`、`rule_config_1panel_39907.json`，各 +1 项）是 gin 项目、入口本可自采集，只是整仓数百个入口跑不完，用 `ONLY_CUSTOM` 只分析 advisory 指名的处理器。都见 `rules/`。漏洞版本均取修复提交之前的代码。

## 目录

- `CVE-*.md`：二十五份复现报告，结构按 #57 的报告模板（漏洞背景 / 复现步骤 / 分析过程 / 复现结果 / 经验总结）。
- `evidence/<CVE>/`：`yasa.log`（控制台输出）、`report.sarif`（原始报告）、`findings.tsv`（finding 列表）、`meta.txt`（目标 commit 与规则）、`scan_summary.json`。本地绝对路径已替换为 `$VULN`。每个目录都与同名的 `screenshots/<CVE>.png` 来自同一次运行。
- `screenshots/<CVE>.png`：终端复现截图（已内嵌在各报告第 4 节）。
- `rules/`：带 `entrypoints` 项的规则文件——`rule_config_calibre-web_7404.json`、`rule_config_goshs_v2_66063.json`、`rule_config_zoraxy_52010.json`、`rule_config_1panel_37477.json`、`rule_config_1panel_39907.json`（各 +1 项）、`rule_config_goshs.json`（+3 项）、`rule_config_go-fastdfs_1800.json`（+1 项）。
- `scripts/`：截图里用到的包装脚本——`run_target.sh` 负责 clone / checkout 并调用 YASA，`show_evidence.py` 从 SARIF 中打印指定 finding；`shoot.sh` / `shoot_all.sh` 是生成截图的脚本。

## 与 #57 报告模板的对应

二十五份报告使用同一套章节编号，逐项对应 [#57 的报告模板](https://github.com/antgroup/YASA-Engine/issues/57)：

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

二十五个漏洞按同一套流程复现，可以直接套用到其他 CVE：

1. 从 advisory 读出目标项目、影响版本和修复提交，取修复提交的父提交（或 advisory 标注的最后一个漏洞版本）作为复现版本。
2. 用修复提交的 diff 定位漏洞函数所在目录，只对该目录做定向扫描（全仓扫描慢且噪声大）；目录本身仍然很大时，用规则文件的 `entrypoints` + `--entrypointMode ONLY_CUSTOM` 只分析 diff 涉及的入口（CVE-2025-7404）。Go 项目有两点不同：扫描范围里必须有 `main()`（否则引擎一个入口都不收集，规则文件的 `entrypoints` 也不生效），net/http 项目的路由引擎也不采集——goshs 的做法是整仓扫描（体积小）并用 `entrypoints` 点名三个 handler。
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
```

其余目标的命令见各自报告的"复现步骤"。所有漏洞均为已公开并已修复的历史漏洞，本仓库只包含静态分析结果，不包含可运行的利用代码。

## 过程中发现的 YASA 引擎问题

- Go 入口收集的两处限制（复现 goshs 时确认，见 CVE-2026-35471 报告 2.3）：扫描范围里没有 `main` 函数时 `go-default-taint-checker` 直接返回，连规则文件里写明的 `entrypoints` 也不会加载；自带规则包没有 net/http 路由（`http.HandleFunc` / `http.Handle` / `ServeHTTP`）的入口采集，经自定义 mux 注册的 handler 只能靠规则文件点名。
- beego 入口采集器只认 `github.com/astaxie/beego` 和 `github.com/beego/beego/v2/server/web` 两个导入路径（复现 casdoor CVE-2022-44942 时确认，见该报告 5.1）：介于两者之间的 `github.com/beego/beego` v1.12.x 一个路由都采不到，而 beego 的污点源标记又依赖已注册的控制器对象，手写 `entrypoints` 也救不回来（入口 2 个、`Sources marked 0`）。同一仓库在换导入路径之前的 v1.103.0 上 142 个入口、5 分 25 秒出结果。
- Go 解析器对 Go 1.26 + 泛型的代码解析不完整（尝试 gonic CVE-2026-49339 时确认）：76 个文件只分析了 67 个，`main` 函数没有被识别，默认模式下 `Valid entrypoints 0`、`Sources marked 0`；规则文件里写明的入口也没有匹配到。另外 alist（326 文件 / 40k 行）在默认模式下 89 秒后 Node 堆内存溢出退出（exit 134），`ONLY_CUSTOM` 模式下 7 个入口的 `Sinks matched 0`。
- 在尝试复现 Java 项目（Apache Kylin，CVE-2022-44621）时发现：`getJavaMainEntryPointAndSource` 遍历 package/class 成员图时缺少 visited 集合，两个类互相 `@Autowired` 时扫描会永久挂起或抛出 `RangeError`，并且其后的 Spring 入口收集不会执行，整份扫描 0 结果。该问题另行向 YASA-Engine 反馈，不在本仓库范围内。
