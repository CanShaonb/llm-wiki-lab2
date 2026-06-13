---
type: concept
status: draft
created: 2026-06-08
updated: 2026-06-08
tags: [agent-memory, ai-tools]
sources: ["[[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]"]
confidence: low
---

# Agent 长期记忆

## Definition

指 AI Agent（如 Claude Code、Codex 等编程助手）在跨会话、跨场景的多次交互中持续保留并复用上下文、历史决策与踩坑记录的能力，区别于单次对话内的短期上下文窗口。

## Why It Matters

被认为是当前 AI Agent 的核心短板之一：模型本身"写不出代码"已不是主要问题，但每次新开对话都会忘记此前讨论过的 Bug 排查过程或接口设计决策，导致重复劳动甚至方案反复。行业正从"拼模型参数"转向"让 Agent 长期可用"，长期记忆正在从手工提示词技巧（如手写维护 CLAUDE.md）演进为可运行的基础设施（如 [[EverOS]]）。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]

## Details

- 传统做法：手动编写并维护 CLAUDE.md 等规则文件，把项目相关规则塞进去；缺点是需要人工维护，且对话中产生的关键决策、踩坑经验不会被自动记录。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]
- 新兴做法（以 [[evermem-claude-code]] 为例）：自动保存每次对话 → 新会话开始时自动检索最近上下文 → 提问时语义检索历史记忆并注入上下文 → 提供可视化记忆面板帮助用户回顾。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]

## Related

- [[EverOS]]
- [[evermem-claude-code]]
- [[LLM Wiki]] — 一种"人工策展 + Agent 编译"式的长期记忆/知识沉淀方案，可与 EverOS 的"自动捕获式"方案对比参考

## Open Questions

- 自动捕获式记忆 vs. 人工策展式知识库（如本仓库的 LLM Wiki / CLAUDE.md + memory 机制），各自的优劣场景是什么？
- 自动记忆系统如何处理记忆的过期、矛盾与隐私问题？
