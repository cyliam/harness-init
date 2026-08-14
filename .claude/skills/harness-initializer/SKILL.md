---
name: harness-initializer
description: 初始化或刷新目标项目的 AI coding agent harness。用户说“初始化项目”“初始化 harness”“建立 AGENTS.md/CLAUDE.md”“适配 Codex/Claude Code”“盘点历史项目”“新项目先读需求文档”，或要求 Claude Code 建立项目级 agent 入口说明、状态文件、交接文件、标准 .codex/.claude 工作目录、跨平台 init 检查脚本且不创建应用源码时，使用此 skill。
---

# Harness 初始化器

使用此 skill 初始化或刷新目标项目的 AI coding agent harness。

注意区分两层：

- 当前 harness 仓库自身可以保持极简，只保留入口文件、初始化 skill 和检查脚本。
- 被初始化的目标项目应获得完整工作骨架，包括状态文件、交接文件、项目概述、编码工作流、规则库、提示词模板和检查清单目录。

始终保护用户已有文件。可以创建缺失的 harness 文件和目录，但不要覆盖、重写、格式化或替换已有文档。

## 固定顺序

1. 确认当前目录是要初始化的目标项目。
2. 实际检查并创建缺失的 harness 文件和目录。
3. 按当前环境运行完整性检查。
4. 判断项目状态。
5. 进入匹配的场景流程。
6. 更新缺失或明显过时的 harness 状态。
7. 除非用户明确批准，否则在创建应用源码前停止。

触发此 skill 时，不要只输出计划、清单或建议。除非用户明确要求只讨论方案，否则必须直接在目标项目中补齐缺失的 harness 文件和目录。

## 目标项目必备骨架

初始化目标项目时，确保以下文件和目录存在：

- `AGENTS.md`
- `CLAUDE.md`
- `feature_list.json`
- `progress.md`
- `session-handoff.md`
- `.codex/overview.md`
- `.codex/coding-workflows.md`
- `.codex/prompts/`
- `.codex/templates/`
- `.codex/checklists/`
- `.codex/skills/harness-initializer/SKILL.md`
- `.codex/rules/`
- `.codex/rules/standards.md`
- `.codex/rules/architecture.md`
- `.codex/rules/testing.md`
- `.codex/rules/commands.md`
- `.codex/rules/dependencies.md`
- `.codex/rules/security.md`
- `.codex/rules/data-model.md`
- `.codex/rules/api-contracts.md`
- `.codex/rules/release.md`
- `.claude/overview.md`
- `.claude/coding-workflows.md`
- `.claude/skills/harness-initializer/SKILL.md`
- `.claude/commands/`
- `.claude/agents/`
- `.claude/rules/`
- `.claude/rules/standards.md`
- `.claude/rules/architecture.md`
- `.claude/rules/testing.md`
- `.claude/rules/commands.md`
- `.claude/rules/dependencies.md`
- `.claude/rules/security.md`
- `.claude/rules/data-model.md`
- `.claude/rules/api-contracts.md`
- `.claude/rules/release.md`
- `init.ps1`
- `init.sh`

空目录使用 `.gitkeep` 占位。只在目录不存在或目录为空时补占位文件。

## 创建要求

逐项检查“目标项目必备骨架”：

- 文件不存在：创建最小可用模板。
- 文件已存在：跳过，不覆盖、不重写、不格式化。
- 目录不存在：创建目录。
- 空目录需要保留：创建 `.gitkeep`。
- 目录已存在：只补缺失的标准子目录或 `.gitkeep`。

最小模板必须满足：

- `AGENTS.md` 和 `CLAUDE.md` 包含开工流程、工作规则、收工流程，并明确何时读取 `coding-workflows.md`。
- `feature_list.json` 是合法 JSON，初始可为 `{"schema_version":1,"features":[]}`。
- `progress.md` 包含“当前已验证状态”和“下一步”。
- `session-handoff.md` 包含“当前上下文”和“下次接手”。
- `.codex/overview.md` 包含项目定位、技术栈、运行与验证、风险和未知点。
- `.codex/coding-workflows.md` 包含开工前、实现中、收工时的流程编排，并明确何时读取 `rules/*.md`。
- `.claude/overview.md` 和 `.claude/coding-workflows.md` 必须与 `.codex/` 中对应文件保持同等信息量，方便 Claude Code 独立使用。
- `rules/*.md` 必须提供可由用户后续修改的规则模板，不要写成空文件。
- `init.ps1` 和 `init.sh` 检查目标项目完整工作骨架。

`coding-workflows.md` 的最小流程模板应包含：

- 开工前：读取 `overview.md`、`rules/commands.md`、`rules/standards.md`、`rules/architecture.md`、`rules/testing.md`。
- 按任务类型读取额外规则：接口改动读 `rules/api-contracts.md`，数据改动读 `rules/data-model.md`，依赖改动读 `rules/dependencies.md`，安全相关读 `rules/security.md`，发布相关读 `rules/release.md`。
- 实现中：一次只做一个功能，遵守已读取规则，不做无关重构，不改弱验证。
- 收工时：运行验证，更新 `feature_list.json`、`progress.md`、`session-handoff.md`，必要时更新对应规则文件。

`AGENTS.md` / `CLAUDE.md` 中的 `coding-workflows.md` 路由应说明：

- 当任务进入编码执行时读取：新功能、修 bug、重构、测试补充、性能优化、依赖调整、接口或数据模型变更、发布相关改动。
- 当用户要求“继续开发”“按工作流走”“按 harness 规则实现”等任务时读取。
- 当任务只做解释、只读分析、简单文件查看或初始化 harness 本身时，不强制读取。

## 文件用途

- `feature_list.json`：记录任务、优先级、状态和完成标准。
- `progress.md`：记录最新已验证状态、当前进展和下一步。
- `session-handoff.md`：记录下一次 agent 接手所需的最小上下文。
- `.codex/overview.md`：记录项目定位、技术栈、运行方式、目录结构、风险和未知点。
- `.codex/coding-workflows.md`：记录 agent 编码流程编排，说明开工前、实现中、收工时应读取哪些规则。
- `.codex/prompts/`：放常用提示词模板。
- `.codex/templates/`：放状态文件、交接文件、说明文件模板。
- `.codex/checklists/`：放实现、审查、测试、发布等检查清单。
- `.codex/rules/`：放所有可被用户修改的具体规则。
- `.codex/rules/standards.md`：编码风格、命名、错误处理、注释等通用规范。
- `.codex/rules/architecture.md`：架构边界、模块分层、允许和禁止的依赖方向。
- `.codex/rules/testing.md`：测试策略、smoke test、端到端验证、回归测试要求。
- `.codex/rules/commands.md`：已确认可用命令；禁止臆造命令。
- `.codex/rules/dependencies.md`：依赖新增、升级、锁版本和替代方案规则。
- `.codex/rules/security.md`：鉴权、权限、敏感数据、日志脱敏和安全检查。
- `.codex/rules/data-model.md`：数据模型、数据库、迁移和兼容性规则。
- `.codex/rules/api-contracts.md`：接口契约、错误码、兼容性和版本策略。
- `.codex/rules/release.md`：发布、回滚、版本和变更记录规则。
- `.claude/overview.md`：Claude Code 可直接读取的项目概述。
- `.claude/coding-workflows.md`：Claude Code 可直接读取的编码流程编排。
- `.claude/commands/`：放 Claude Code 项目级 slash command。
- `.claude/agents/`：放 Claude Code subagent 配置。
- `.claude/rules/`：放 Claude Code 专属规则。

## 不覆盖规则

- 必备文件已存在时，直接跳过。
- 必备目录已存在时，只补缺失的标准子目录或 `.gitkeep`。
- 不要创建或覆盖 `README.md`；README 是项目的人类说明文档，只能读取作为信息源。
- 不要覆盖用户已有的需求文档、开发文档、设计文档、技术方案或已有 agent 指令。
- 不要把猜测写成项目事实。
- 如果需要更新已有 harness 文件，只做明确、窄范围、增量修改。

## 完整性检查

按当前环境选择脚本：

- Windows 或 PowerShell：`./init.ps1 -Full -Strict`
- Linux 或 macOS：`./init.sh --full --strict`

如果检查脚本缺失，先创建缺失脚本，再运行检查。

目标项目中的检查脚本应使用 full 模式检查完整工作骨架，而不是只检查当前极简 harness 仓库的核心文件。

## 场景判断

骨架初始化后，判断目标项目属于哪一种情况：

- 空 harness：骨架存在，但缺少真实项目事实。
- 历史项目：存在源码、配置、README、脚本、测试或包管理文件。
- 新项目，有文档：用户提供需求文档、产品文档、开发文档、设计文档或技术方案。
- 新项目，无文档：用户还没有现成文档。
- 接续任务：状态文件已有可信项目事实，且用户要求继续已有工作。

## 历史项目流程

1. 使用 `pwd` 确认当前目录。
2. 使用 `rg --files` 和顶层目录列表扫描项目。
3. 如果 README 已存在，可以读取；同时读取已有 agent 指令、配置文件、包管理文件、脚本和测试入口。
4. 总结已确认的项目事实：项目目标、技术栈、包管理器、命令、模块、风险和未知点。
5. 更新缺失的 `.codex/overview.md`、`.claude/overview.md`、`feature_list.json`、`progress.md`、`session-handoff.md`。
6. 初始化阶段不要修改应用源码。

## 新项目有文档流程

1. 询问用户提供需求、开发、设计或技术文档的路径或内容。
2. 优先读取用户提供的文档。
3. 提取目标用户、项目目标、范围、约束、里程碑、质量要求和完成标准。
4. 只追问缺失、冲突或需要决策的信息。
5. 用户确认后更新 `.codex/overview.md`、`.claude/overview.md`、`feature_list.json`、`progress.md`、`session-handoff.md`。
6. 未经明确批准，不创建应用源码。

## 新项目无文档流程

用简短问题收集：

- 项目目标和目标用户。
- 核心场景和第一阶段里程碑。
- 偏好的技术和不希望使用的技术。
- 运行环境、部署方式、存储和集成需求。
- 测试、安全、性能和可维护性要求。
- 第一版完成标准。

然后提出简短方案和任务列表。只有用户确认后，才更新 harness 状态文件。

## 接续任务流程

1. 读取 `feature_list.json`、`progress.md` 和 `session-handoff.md`。
2. 检查三者是否一致。
3. 如果互相冲突，以用户最新消息为准，并在 `progress.md` 中记录修正。
4. 继续用户要求的任务。
5. 增量更新状态和交接信息，不要整篇替换文件。

## 初始化期间绝不做

- 不创建 `src/`、应用框架、包管理清单、数据库配置、CI 配置或业务代码。
- 不运行依赖安装。
- 不覆盖已有文档。
- 不把未运行过的命令标记为已验证。
- 不把推断出来的业务规则写成已确认事实。
