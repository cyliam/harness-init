---
name: harness-initializer
description: 初始化或刷新本项目的极简 AI coding agent harness。用户说“初始化项目”“初始化 harness”“建立 AGENTS.md/CLAUDE.md”“盘点历史项目”，或要求 Claude Code 准备项目级 agent 入口说明、初始化 skill 和 init 检查脚本且不创建应用源码时，使用此 skill。
---

# Harness 初始化器

遵循共享流程：`../../.codex/skills/harness-initializer/SKILL.md`。

关键规则：

- 创建缺失的核心 harness 文件和必要目录。
- 已有文件直接跳过，不覆盖、不重写、不格式化。
- 新项目先询问是否已有需求、开发、设计或技术文档；没有文档再手动收集需求。
- Windows/PowerShell 使用 `./init.ps1 -Strict`，Linux/macOS 使用 `./init.sh --strict`。
- 初始化期间不要创建应用源码、包管理清单、数据库配置或 CI 配置。
- 不默认创建状态文件、空占位目录或 `.gitkeep`。
