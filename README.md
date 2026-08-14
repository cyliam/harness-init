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

推荐提示词：

```text
初始化项目。请使用 harness-initializer skill，只补齐核心 harness 文件，不创建应用源码，不覆盖已有文件。
```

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

## 检查完整性

Windows / PowerShell：

```powershell
.\init.ps1
.\init.ps1 -Strict
```

Linux / macOS：

```bash
./init.sh
./init.sh --strict
```

检查脚本只检查核心文件是否存在。

## 设计原则

- 入口文件保持短。
- 初始化流程放 skill。
- 不常驻状态文件和占位目录。
- 不把这个目录扩展成应用项目，除非明确需要。
