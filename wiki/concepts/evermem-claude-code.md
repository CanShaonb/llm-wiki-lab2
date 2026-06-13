---
type: concept
status: draft
created: 2026-06-08
updated: 2026-06-08
tags: [ai-tools, claude-code, agent-memory]
sources: ["[[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]"]
confidence: low
---

# evermem-claude-code

## Definition

[[EverOS]] 项目在开发者场景下的落地案例之一：面向 [[Claude Code]] 的记忆增强插件，由 EverMind 开源（安装脚本地址 github.com/EverMind-AI/evermem-claude-code）。

## Why It Matters

直接针对 Claude Code 的核心痛点——跨会话[[Agent 长期记忆|记不住项目历史]]——给出了一个"插件级"解决方案，把记忆能力从手工维护 CLAUDE.md 升级为自动捕获+检索注入。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]

## Details

- 功能：自动保存每次对话内容；新会话开始时自动检索最近上下文（项目、进度）；提问时先语义检索历史记忆再注入 Claude 的上下文（如自动召回 2 天前讨论的 JWT 实现方案）；可在记忆库中直接搜索定位历史讨论。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]
- 自带仿 GitHub 风格记忆面板：6 个月活动热力图、按项目分组的记忆时间线、近 7 天增长曲线。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]
- 安装：`curl -fsSL https://raw.githubusercontent.com/EverMind-AI/evermem-claude-code/main/install.sh | bash`，脚本引导填写 API 密钥并自动完成安装。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]

## Related

- [[EverOS]]
- [[Agent 长期记忆]]
- [[Claude Code]]

## Open Questions

- 该插件存储记忆的位置是本地还是云端？是否涉及向第三方上传对话数据？
- 与本仓库当前的 CLAUDE.md + memory 文件机制相比，自动化程度与可控性的权衡如何？
