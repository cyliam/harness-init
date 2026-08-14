# Codex 项目说明

这是 Codex 在本目录中工作的项目级入口说明。请默认使用中文，除非用户明确要求英文。

## 项目定位

这个目录是极简 AI coding agent harness，兼容 Codex 和 Claude Code。

它只保留核心入口、初始化 skill 和跨平台检查脚本。除非用户明确要求，不要创建应用源码、runtime、前后端框架、数据库、CI 或包管理骨架。

## 固定工作循环

每次任务按这个循环工作：

1. 读取本文件。
2. 判断用户请求是否需要触发 `.codex/skills/harness-initializer/SKILL.md`。
3. 简短说明准备做什么。
4. 执行用户当前请求。
5. 验证结果；没有可运行验证时说明原因。
6. 如果产生长期规则，只增量更新入口文件或初始化 skill。

## Skill 路由

当用户说“初始化项目”“初始化 harness”“建立 AGENTS.md/CLAUDE.md”“盘点历史项目”“新项目先读需求文档”“适配 Codex/Claude Code”等任务时，使用：

- `.codex/skills/harness-initializer/SKILL.md`

初始化项目不是固定每轮展开的大段流程，而是按需触发的 skill。该 skill 负责：

- 初始化核心 harness 文件、必要目录和跨平台检查脚本。
- 区分空 harness、历史项目、新项目有文档、新项目无文档、接续任务。
- 只补缺失项，不覆盖已有文件。
- 不创建任何应用源码。

## 工作原则

- 搜索文件或文本时优先使用 `rg` 或 `rg --files`。
- 修改前简短说明准备改什么。
- 优先做小而清晰的变更。
- 不要臆造构建、测试、lint 命令；如果项目里没有，就明确说明。
- 不要覆盖、回退或整理与当前任务无关的用户改动。
- 不要覆盖已有需求文档、开发文档、设计稿说明、技术方案或用户维护的说明文件。
- 如果信息不足但可以通过扫描项目获得，先扫描；如果只能由用户决定，再提问。
- 不要把猜测写成已确认事实。
- 保持此 harness 极简；不要恢复长期状态文件或占位目录，除非用户明确要求。

## 完成标准

任务完成时应满足：

- 请求的说明、文件或代码变更已经完成。
- 内容足够具体，后续 Codex 会话可以直接遵循。
- 关键假设已经明确写出。
- 如果改了代码，运行相关验证；如果没有可运行验证，说明原因。
- 如果任务影响长期规则，更新 `AGENTS.md`、`CLAUDE.md`、`README.md` 或初始化 skill。

## 核心文件

- `AGENTS.md`：Codex 入口说明。
- `CLAUDE.md`：Claude Code 入口说明。
- `README.md`：用户使用说明。
- `.codex/skills/harness-initializer/SKILL.md`：Codex 初始化 skill。
- `.claude/skills/harness-initializer/SKILL.md`：Claude Code 初始化 skill。
- `init.ps1`：Windows/PowerShell 完整性检查脚本。
- `init.sh`：Linux/macOS Bash 完整性检查脚本。
