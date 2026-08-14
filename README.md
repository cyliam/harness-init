# 极简 AI Coding Agent Harness

这是一个极简个人 AI coding agent harness，用来同时兼容 Codex 和 Claude Code。

它不是应用项目，不默认包含源码、构建系统、数据库或 CI。它只保留入口说明、初始化 skill 和跨平台检查脚本。

## 目录结构

```text
.
├── AGENTS.md
├── CLAUDE.md
├── README.md
├── init.ps1
├── init.sh
├── .codex/
│   └── skills/
│       └── harness-initializer/
│           └── SKILL.md
└── .claude/
    └── skills/
        └── harness-initializer/
            └── SKILL.md
```

## 文件分工

- `AGENTS.md`：Codex 的项目入口说明。
- `CLAUDE.md`：Claude Code 的项目入口说明。
- `.codex/skills/harness-initializer/SKILL.md`：Codex 初始化项目 skill。
- `.claude/skills/harness-initializer/SKILL.md`：Claude Code 初始化项目 skill。
- `init.ps1`：Windows/PowerShell 下检查 harness 文件是否完整。
- `init.sh`：Linux/macOS Bash 下检查 harness 文件是否完整。

## 初始化项目

当你说“初始化项目”或“初始化 harness”时，agent 应执行对应 skill。

注意：本仓库自身保持极简，但 `harness-initializer` 用在目标项目时，会补齐完整工作骨架，包括 `feature_list.json`、`progress.md`、`session-handoff.md`、`.codex/overview.md`、`.codex/coding-workflows.md`、`.codex/prompts/`、`.codex/templates/`、`.codex/checklists/`、`.codex/rules/*.md`、`.claude/overview.md`、`.claude/coding-workflows.md`、`.claude/commands/`、`.claude/agents/`、`.claude/rules/*.md` 等。它不创建或覆盖目标项目的 `README.md`。

推荐提示词：

```text
初始化项目。请使用 harness-initializer skill，只补齐核心 harness 文件，不创建应用源码，不覆盖已有文件。
```

## 初始化后的规则文件

目标项目初始化后，`harness-initializer` 会创建两套规则目录：

- `.codex/rules/`：Codex 读取和维护的项目规则。
- `.claude/rules/`：Claude Code 读取和维护的项目规则，职责与 `.codex/rules/` 对齐。

规则文件用于沉淀用户可修改的长期约束。agent 在编码执行前先按 `.codex/coding-workflows.md` 或 `.claude/coding-workflows.md` 的指引读取相关规则，不把临时聊天里的猜测当成项目事实。

具体文件用途：

- `standards.md`：编码风格、命名、错误处理、注释、可读性等通用规范。
- `architecture.md`：架构边界、模块分层、目录职责、允许和禁止的依赖方向。
- `testing.md`：测试策略、smoke test、端到端验证、回归测试和完成前必须运行的检查。
- `commands.md`：已经确认可用的开发、构建、测试、格式化、检查命令；禁止 agent 臆造命令。
- `dependencies.md`：新增、升级、锁定依赖的规则，以及引入依赖前应考虑的替代方案。
- `security.md`：鉴权、权限、敏感数据、日志脱敏、密钥处理和安全检查要求。
- `data-model.md`：数据模型、数据库结构、迁移、兼容性和数据变更约束。
- `api-contracts.md`：接口契约、请求响应格式、错误码、兼容性和版本策略。
- `release.md`：发布、回滚、版本号、变更记录和上线前检查规则。

## Codex 使用

在 Codex 中打开这个目录后，可以直接说：

```text
先读取 AGENTS.md，再按本项目 harness 规则工作。
```

初始化项目时，Codex 应使用 `.codex/skills/harness-initializer/SKILL.md`。

## Claude Code 使用

在 Claude Code 中打开这个目录后，可以说：

```text
请按照 CLAUDE.md 工作。
```

初始化项目时，Claude Code 应使用 `.claude/skills/harness-initializer/SKILL.md`。

## 日常开发规则

入口文件保留了日常开发循环，不依赖初始化 skill。

写代码前，agent 应先：

- 用 `pwd` 或等价命令确认当前目录。
- 优先读取仓库里的持久化状态文件。
- 如果目标项目存在 `.codex/coding-workflows.md` 或 `.claude/coding-workflows.md`，并且任务进入编码执行流程，先读取对应的编码工作流。
- 如果存在 `claude-progress.md`、`progress.md`、`session-handoff.md`，读取最新已验证状态和下一步。
- 如果存在 `feature_list.json`、`tasks.json`、`harness_state.json`，选择优先级最高的未完成任务。
- 在开始新功能前，运行项目已有的 smoke test、端到端验证或最小健康检查。

如果基础验证一开始就失败，agent 应先修复基础状态，不要继续叠新功能。

核心工作规则：

- 一次只做一个功能。
- 不要因为“代码已经写了”就标记完成。
- 除非为了消除当前 blocker 的窄范围修复，否则不要扩大到其他功能。
- 实现过程中不要悄悄改弱验证规则。
- 优先依赖仓库里的持久化文件，而不是聊天记录。

任务完成后，如果目标项目中存在 `.codex/overview.md`、`feature_list.json`、`progress.md`、`session-handoff.md`，agent 必须按实际结果增量更新它们。不存在时不要因为普通编码任务强行创建；只有初始化 harness 或用户明确要求时才创建。

## 检查完整性

`init.ps1` 和 `init.sh` 只做完整性检查，不会生成缺失文件。要在目标项目中生成完整 harness，请让 agent 执行 `harness-initializer` skill。

Windows / PowerShell：

```powershell
.\init.ps1
.\init.ps1 -Strict
.\init.ps1 -Full -Strict
```

Linux / macOS：

```bash
./init.sh
./init.sh --strict
./init.sh --full --strict
```

默认检查当前极简 harness 的核心文件。`-Full` / `--full` 用于检查目标项目初始化后的完整工作骨架。

## 设计原则

- 入口文件保持短。
- 初始化流程放 skill。
- 不常驻状态文件和占位目录。
- 不把这个目录扩展成应用项目，除非明确需要。
