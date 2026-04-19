---
title: "ReAct（Reason + Act）"
type: concept
tags: [提示工程, 智能体, ReAct, 推理与行动]
sources: ["原始资料/02-论文/Goolge-Prompt-Engineering-whitepaper.pdf", "原始资料/01-文章/The Complete Guide to AI Prompt Engineering in 2025-2026.md", "原始资料/01-文章/Prompting best practices-Anthropic.md"]
last_updated: 2026-04-19
---

## 定义

ReAct 是一种把**推理（Reasoning）**与**行动（Acting）**交替结合的代理范式。模型不会只在脑中分析问题，而是会根据中间判断去调用工具、检索信息、执行步骤，再继续推理。

## 核心流程

1. 观察当前问题
2. 形成下一步思考
3. 执行动作（如搜索、查询、调用工具）
4. 读取结果
5. 重复直到得出最终答案

## 为什么重要

ReAct 把语言模型从“回答器”推进为“可行动的问题求解器”，是现代代理系统的重要基础模式。

## 适用场景

- 搜索与研究任务
- 工具调用型工作流
- 多步骤编程或数据处理
- 需要边查边做的复杂任务

## 优势

- 减少闭门造车式幻觉
- 能在外部世界中验证中间结论
- 更适合长任务与不确定任务

## 局限

- 依赖工具质量和编排质量
- 过程更慢、成本更高
- 如果动作边界不清，可能出现过度调用工具

## 与相关概念

- [[Chain_of_Thought]]：偏重显式推理
- [[Tree_of_Thoughts]]：偏重多路径搜索
- [[Agentic_Systems]]：ReAct 是构建智能体系统的基础模式之一

## 关联连接
- [[Chain_of_Thought]] — ReAct 可视为把推理外化到动作层
- [[Tree_of_Thoughts]] — 都服务于复杂问题求解
- [[Agentic_Systems]] — ReAct 常被用作代理工作流骨架
- [[Context_Engineering]] — ReAct 成功高度依赖上下文与工具设计
