# LLM Wiki Lab 2

来自DengCan编写

现在是main2下的修改

这是一个按 Karpathy "LLM Wiki" 模式落地的个人第二大脑。

核心思想：不要每次提问都从原始资料里临时检索和拼答案，而是让 LLM 持续维护一个结构化、互相链接、可审计的 Markdown wiki。原始资料保留不动，wiki 作为被不断编译和更新的知识层，随着每次摄取资料和提问持续复利。

## 快速使用

1. 把文章、论文、笔记、网页剪藏、访谈记录等放入 `raw/inbox/`。
2. 对 Agent 说：“摄取 `raw/inbox/文件名`”。
3. 在 Obsidian 中打开本文件夹，阅读 `wiki/index.md`、`wiki/overview.md` 和图谱视图。
4. 对 Agent 提问；有价值的回答会回填到 `wiki/analyses/`。
5. 定期说：“对 wiki 做一次 lint/健康检查”。

## 三层架构

- `raw/`：原始资料层，只读、不可变，是事实来源。
- `wiki/`：LLM 维护的知识层，包括来源页、实体页、概念页、主题页、分析页、索引和日志。
- `AGENTS.md` 与 `system/`：执行协议层，定义 Agent 如何摄取、链接、引用、回答、维护和审计。

## 入口文件

- `AGENTS.md`：Agent 行为协议，未来任何 Codex/LLM 进入本仓库都应先读它。
- `wiki/index.md`：内容索引，查询和维护前先读。
- `wiki/log.md`：追加式时间线，记录摄取、查询、lint、维护。
- `wiki/overview.md`：当前第二大脑的总览。
- `wiki/questions.md`：开放问题和待探索方向。
- `wiki/contradictions.md`：冲突、过期声明和待核查事项。

## 当前状态

系统骨架已初始化，等待第一批资料进入 `raw/inbox/`。

