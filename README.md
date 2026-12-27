# 使用 YASA 复现的 N-day 漏洞（Python / Go）

[antgroup/YASA-Engine](https://github.com/antgroup/YASA-Engine) 开源共建计划 [「YASA 漏洞复现实践」任务（#57）](https://github.com/antgroup/YASA-Engine/issues/57) 的提交材料。认领记录：[#57 评论](https://github.com/antgroup/YASA-Engine/issues/57#issuecomment-8118496305)。

| CVE | 目标项目（stars） | 语言 | 类型 | 入口 → sink | 报告 |
|---|---|---|---|---|---|
| CVE-2021-43857（CVSS 9.8） | [Gerapy](https://github.com/Gerapy/Gerapy) v0.9.7（3.5k+） | Python | 命令注入 | `project_configure` → `Popen(shell=True)` | [报告](CVE-2021-43857_gerapy_python.md) |
| CVE-2021-32849（CVSS 8.8） | [Gerapy](https://github.com/Gerapy/Gerapy) v0.9.7（3.5k+） | Python | 命令注入 | `project_clone` → `Popen(shell=True)` | [报告](CVE-2021-32849_gerapy_python.md) |
| CVE-2025-54802（CVSS 9.8） | [pyload](https://github.com/pyload/pyload) `df094db6`（3.9k+） | Python | 路径穿越 → 任意文件写入 | `addcrypted` → `open(path, "wb")` | [报告](CVE-2025-54802_pyload_python.md) |
| CVE-2024-31457 | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin) `7bc7c305`（25k+） | Go | 路径穿越 → 任意文件覆盖 | `AutoPlug` → `os.OpenFile` | [报告](CVE-2024-31457_gin-vue-admin_go.md) |
| CVE-2025-66410 | [gin-vue-admin](https://github.com/flipped-aurora/gin-vue-admin) `cf022f49`（25k+） | Go | 路径穿越 → 任意文件删除 | `RemoveChunk` → `os.RemoveAll` | [报告](CVE-2025-66410_gin-vue-admin_go.md) |

## 环境

| 组件 | 版本 |
|---|---|
| YASA-Engine | v0.3.3（源码运行，`main` 分支 `eb812a9`） |
| Node.js | v22.22.2 |
| 解析器 | `deps/uast4py/uast4py`、`deps/uast4go/uast4go` |
| 操作系统 | Ubuntu 24.04 x86_64 |

五个漏洞全部使用引擎自带的规则包（`taint-flow-python-default` / `taint-flow-golang-default`）和示例规则文件（`resource/example-rule-config/rule_config_*.json`），没有编写任何自定义 source/sink。漏洞版本均取修复提交之前的代码。

## 目录

- `CVE-*.md`：五份复现报告，结构按 #57 的报告模板（漏洞背景 / 复现步骤 / 分析过程 / 复现结果 / 经验总结）。
- `evidence/<CVE>/`：`yasa.log`（控制台输出）、`report.sarif`（原始报告）、`findings.tsv`（finding 列表）、`meta.txt`（目标 commit 与规则）、`scan_summary.json`。本地绝对路径已替换为 `$VULN`。每个目录都与同名的 `screenshots/<CVE>.png` 来自同一次运行。
- `screenshots/<CVE>.png`：终端复现截图（已内嵌在各报告第 4 节）。
- `scripts/`：截图里用到的包装脚本——`run_target.sh` 负责 clone / checkout 并调用 YASA，`show_evidence.py` 从 SARIF 中打印指定 finding；`shoot.sh` / `shoot_all.sh` 是生成截图的脚本。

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
```

其余四个目标的命令见各自报告的"复现步骤"。所有漏洞均为已公开并已修复的历史漏洞，本仓库只包含静态分析结果，不包含可运行的利用代码。

## 过程中发现的 YASA 引擎问题

在尝试复现 Java 项目（Apache Kylin，CVE-2022-44621）时发现：`getJavaMainEntryPointAndSource` 遍历 package/class 成员图时缺少 visited 集合，两个类互相 `@Autowired` 时扫描会永久挂起或抛出 `RangeError`，并且其后的 Spring 入口收集不会执行，整份扫描 0 结果。该问题另行向 YASA-Engine 反馈，不在本仓库范围内。
