---
type: source
status: active
created: 2026-06-08
updated: 2026-06-08
tags: [clippings, ai-tools, claude-code]
sources: []
confidence: low
source_file: raw/articles/又一个神级 Claude Code 插件，开源了！.md
source_kind: article
source_date: 2026-05-20
ingested: 2026-06-08
---

# 又一个神级 Claude Code 插件，开源了！(EverOS / evermem-claude-code)

## Bibliographic / Source Info

- Author: GitHub Daily 公众号 (GitHubDaily)
- Published: 2026-05-20
- Captured: 2026-06-08
- Original URL: https://zhuanlan.zhihu.com/p/2040477442826048146
- Local file: raw/articles/又一个神级 Claude Code 插件，开源了！.md

## Summary

公众号宣传向文章，介绍 EverMind（盛大旗下团队）开源的 [[EverOS]] 项目，及其面向 Claude Code 的记忆插件 [[evermem-claude-code]]。核心论点：Claude Code / Codex 当前最大短板不是写代码能力，而是缺乏跨会话的[[Agent 长期记忆|长期记忆]]——每次新对话都会忘记此前讨论过的 Bug 排查过程、接口设计决策，只能靠人工维护 `CLAUDE.md`。EverOS 把"长期记忆"做成了可运行的基础设施：自动保存对话、新会话自动检索最近上下文、提问时语义检索历史记忆并注入上下文，并附带类 GitHub 风格的记忆面板（活动热力图、项目时间线、增长曲线）。文章强调 EverOS 仓库中还有 20+ 已开源的真实落地案例（学习陪伴助手、阿尔茨海默症记忆辅助应用、AI 穿戴设备等），均基于同一套底层记忆服务。

## Key Claims

- Claude Code/Codex 目前最大问题是"记不住项目是怎么走到今天的"，跨会话上下文会丢失，CLAUDE.md 需手动维护且不会自动记录对话中的关键决策。Local reference: 原文第 16-26 行。
- EverOS 由 EverMind（盛大旗下）团队开源，地址 github.com/EverMind-AI/EverOS，仓库内有 20+ 真实落地的开源应用案例。Local reference: 第 28-36 行。
- evermem-claude-code 插件可自动保存对话、新会话自动检索最近上下文、提问时语义检索历史记忆并注入上下文（举例：2 天前讨论过的 JWT 实现方案可被自动召回）。Local reference: 第 42-50 行。
- 插件自带仿 GitHub 风格记忆面板：6 个月活动热力图、按项目分组的记忆时间线、近 7 天增长曲线。Local reference: 第 54-60 行。
- 安装方式：一行 curl 命令运行 install.sh，引导填写 API 密钥并自动完成安装；EverOS 本体可通过 `git clone` + Docker Compose + `uv sync && uv run python src/run.py` 本地部署。Local reference: 第 62-89 行。
- 文章作者认为 2026 年上半年 AI 行业正从"拼模型参数"转向"Agent 长期可用"，EverOS 把长期记忆从提示词技巧推进为可运行基础设施。Local reference: 第 93-101 行。

## Important Entities

- [[EverMind]] - 盛大旗下团队，EverOS 的开源方
- [[Claude Code]] - Anthropic 的编程 Agent CLI 工具，本文讨论的记忆痛点对象

## Important Concepts

- [[EverOS]] - EverMind 开源的 AI 长期记忆基础设施项目
- [[evermem-claude-code]] - EverOS 面向 Claude Code 的记忆增强插件
- [[Agent 长期记忆]] - 让 AI Agent 跨会话/跨场景保留上下文与历史决策的能力

## Quotes / Precise Passages

> "现在越来越觉得，Claude Code 或 Codex 最大的问题，已经不是写不出代码。而是它记不住项目是怎么走到今天的。"（第 16-18 行）

## Contradictions Or Tensions

- 本文为公众号转载/营销性质内容，对 EverOS 的记忆存储结构、检索算法、隐私与数据处理等技术细节均未展开，描述以宣传话术为主（如"神级""被惊讶到了"），可信度有限，效果声明（如"自动找回 2 天前的 JWT 方案"）未经独立验证。

## Follow-Up Questions

- EverOS / evermem-claude-code 的记忆检索机制（向量库？关键词？）具体如何实现？是否有第三方评测或用户实测反馈？
- 该插件与本仓库当前使用的"自动记忆系统"（[[CLAUDE.md]] + memory 文件机制）相比，在跨会话记忆、隐私本地化方面有何优劣？
- EverOS 是否需要将对话数据上传至第三方服务器？数据隐私和安全如何保障？
