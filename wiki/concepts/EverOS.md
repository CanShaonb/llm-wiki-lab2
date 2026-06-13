---
type: concept
status: draft
created: 2026-06-08
updated: 2026-06-08
tags: [ai-tools, agent-memory]
sources: ["[[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]"]
confidence: low
---

# EverOS

## Definition

EverMind（盛大旗下团队）开源的 AI 长期记忆基础设施项目（github.com/EverMind-AI/EverOS）。提供统一的底层"记忆服务"，可被接入到不同形态的 AI 应用中，使 Agent 具备跨会话、跨场景保留上下文与历史决策的能力。

## Why It Matters

代表 2026 年 AI 行业的一个趋势方向：从"拼模型参数"转向"让 Agent 长期可用"，把[[Agent 长期记忆]]从提示词技巧（如手写 CLAUDE.md）做成可运行、可复用的基础设施层。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]

## Details

- 仓库内含 20+ 已开源的真实落地应用案例，覆盖编程助手、中学生学习陪伴、阿尔茨海默症记忆辅助、AI 穿戴设备等完全不同场景，全部基于同一套底层记忆服务。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]
- 本地部署核心命令：`git clone` EverOS 仓库 → 进入 `methods/EverCore` → `docker compose up -d` → `uv sync && uv run python src/run.py`，配置密钥后可接入自有 AI 应用。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]
- 面向 Claude Code 的落地案例是插件 [[evermem-claude-code]]。Source: [[又一个神级 Claude Code 插件，开源了 - EverOS 长期记忆系统]]

## Related

- [[evermem-claude-code]]
- [[Agent 长期记忆]]
- [[Claude Code]]
- [[LLM Wiki]] — 同样是"把记忆/知识从临时对话中沉淀为持久化结构"的思路，但 LLM Wiki 走的是"人工策展+Agent编译"的 Markdown 路线，EverOS 走的是"自动捕获+检索注入"的基础设施路线，可对比。

## Open Questions

- EverOS 的记忆检索机制具体如何实现（向量检索/关键词/混合）？
- 数据是否需上传至第三方服务器，隐私如何保障？
- 是否有独立于宣传文章的真实用户评测？
