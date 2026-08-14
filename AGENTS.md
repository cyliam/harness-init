# Codex 项目说明

这是 Codex 在本目录中工作的项目级入口说明。请默认使用中文，除非用户明确要求英文。

## 项目定位

这个目录是极简 AI coding agent harness，兼容 Codex 和 Claude Code。

它只保留核心入口、初始化 skill 和跨平台检查脚本。除非用户明确要求，不要创建应用源码、runtime、前后端框架、数据库、CI 或包管理骨架。

## 固定工作循环

每次任务按这个循环工作：

1. 读取本文件。
2. 判断用户请求是否需要触发 `.codex/skills/harness-initializer/SKILL.md`。
3. 判断当前任务是否需要读取 `.codex/coding-workflows.md`。
4. 按“开工流程”确认目录、状态和验证基线。
5. 简短说明准备做什么。
6. 执行用户当前请求。
7. 验证结果；没有可运行验证时说明原因。
8. 按“收工流程”增量更新状态文件和长期规则。

## 开工流程

写代码或修改项目文件前，先做这些事：

1. 用 `pwd` 或等价命令确认当前目录。
2. 优先读取仓库里的持久化状态文件，而不是依赖聊天记录。
3. 如果存在 `claude-progress.md`、`progress.md`、`session-handoff.md`，读取最新已验证状态和下一步。
4. 如果存在 `feature_list.json`、`tasks.json`、`harness_state.json`，选择优先级最高的未完成任务。
5. 在开始新功能前，先运行项目已有的 smoke test、端到端验证或最小健康检查。
6. 如果基础验证一开始就失败，先修复基础状态；不要在坏的起点上继续叠新功能。

如果这些状态文件或验证命令不存在，不要臆造；说明缺失，并从 README、配置文件、脚本和测试入口中寻找替代依据。

## 收工流程

完成任务后，如果目标项目中存在以下文件，必须按实际结果增量更新：

- `.codex/overview.md`：项目结构、命令、风险或约定发生变化时更新。
- `feature_list.json`：任务状态、完成标准、blocker 或优先级变化时更新。
- `progress.md`：记录本次完成内容、已验证状态、失败验证和下一步。
- `session-handoff.md`：记录下一次 agent 接手需要知道的上下文。

如果这些文件不存在，不要因为普通编码任务强行创建；只有执行 `harness-initializer` 或用户明确要求初始化/维护 harness 时才创建。

更新规则：

- 只做增量修改，不整篇替换。
- 不要把未验证内容写成已验证状态。
- 不要把未完成任务标记为完成。
- 如果验证失败，记录失败命令、失败现象和下一步建议。

## Skill 路由

当用户说“初始化项目”“初始化 harness”“建立 AGENTS.md/CLAUDE.md”“盘点历史项目”“新项目先读需求文档”“适配 Codex/Claude Code”等任务时，使用：

- `.codex/skills/harness-initializer/SKILL.md`

初始化项目不是固定每轮展开的大段流程，而是按需触发的 skill。该 skill 负责：

- 初始化核心 harness 文件、必要目录和跨平台检查脚本。
- 区分空 harness、历史项目、新项目有文档、新项目无文档、接续任务。
- 只补缺失项，不覆盖已有文件。
- 不创建任何应用源码。

## Coding Workflow 路由

如果目标项目存在 `.codex/coding-workflows.md`，在以下任务中先读取它，再开始实现：

- 新功能、修 bug、重构、测试补充、性能优化、依赖调整、接口或数据模型变更、发布相关改动。
- 用户要求“继续开发”“按工作流走”“按 harness 规则实现”等需要进入编码执行流程的任务。
- 任务会修改源码、测试、配置、脚本或项目规则时。

纯解释、只读分析、简单文件查看、初始化 harness 本身，或当前极简 harness 仓库没有该文件时，不强制读取 `coding-workflows.md`；仍按本文件的固定工作循环执行。

## 工作原则

- 搜索文件或文本时优先使用 `rg` 或 `rg --files`。
- 修改前简短说明准备改什么。
- 一次只做一个功能。
- 优先做小而清晰的变更。
- 不要臆造构建、测试、lint 命令；如果项目里没有，就明确说明。
- 不要覆盖、回退或整理与当前任务无关的用户改动。
- 不要覆盖已有需求文档、开发文档、设计稿说明、技术方案或用户维护的说明文件。
- 如果信息不足但可以通过扫描项目获得，先扫描；如果只能由用户决定，再提问。
- 不要把猜测写成已确认事实。
- 不要因为“代码已经写了”就把功能标记为完成。
- 除非为了消除当前 blocker 的窄范围修复，否则不要扩大到其他功能。
- 实现过程中不要悄悄改弱验证规则。
- 保持此 harness 极简；不要恢复长期状态文件或占位目录，除非用户明确要求。

## 完成标准

任务完成时应满足：

- 请求的说明、文件或代码变更已经完成。
- 内容足够具体，后续 Codex 会话可以直接遵循。
- 关键假设已经明确写出。
- 如果改了代码，运行相关验证；如果没有可运行验证，说明原因。
- 如果任务影响长期规则，更新 `AGENTS.md`、`CLAUDE.md`、`README.md` 或初始化 skill。
- 如果目标项目存在 `.codex/overview.md`、`feature_list.json`、`progress.md`、`session-handoff.md`，按收工流程更新它们。

## 核心文件

- `AGENTS.md`：Codex 入口说明。
- `CLAUDE.md`：Claude Code 入口说明。
- `README.md`：用户使用说明。
- `.codex/skills/harness-initializer/SKILL.md`：Codex 初始化 skill。
- `.claude/skills/harness-initializer/SKILL.md`：Claude Code 初始化 skill。
- `init.ps1`：Windows/PowerShell 完整性检查脚本。
- `init.sh`：Linux/macOS Bash 完整性检查脚本。
