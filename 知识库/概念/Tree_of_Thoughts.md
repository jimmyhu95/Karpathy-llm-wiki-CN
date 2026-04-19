---
title: "Tree of Thoughts（思维树）"
type: concept
tags: [提示工程, 推理, Tree of Thoughts, 高级技术]
sources: ["原始资料/02-论文/Goolge-Prompt-Engineering-whitepaper.pdf", "原始资料/01-文章/The Complete Guide to AI Prompt Engineering in 2025-2026.md"]
last_updated: 2026-04-19
---

## 定义

Tree of Thoughts（ToT，思维树）是对 [[Chain_of_Thought]] 的扩展：模型不只沿着一条推理路径前进，而是同时探索多条候选思路，再比较、筛选或回溯。

## 核心思想

- **CoT**：一条链式推理路径
- **ToT**：多条分支式推理路径

ToT 更适合需要搜索、比较和回退的复杂任务，而不仅是单步展开。

## 适用场景

1. 多方案规划
2. 博弈、搜索与策略问题
3. 需要比较不同解法的复杂推理任务

## 优势

- 更容易跳出单一路径错误
- 适合生成多个候选方案后再做选择
- 对复杂规划任务更灵活

## 成本与局限

- token 与时间开销通常高于 CoT
- 需要更强的评估或筛选机制
- 对简单任务来说往往过度设计

## 与 CoT 的关系

[[Chain_of_Thought]] 适合按步骤展开；ToT 适合“探索 + 评估 + 回退”的问题求解过程。

## 关联连接
- [[Chain_of_Thought]] — ToT 是其扩展形态
- [[ReAct]] — 两者都面向复杂任务求解，但 ReAct 更强调动作执行
- [[Prompt_Engineering]] — 高级推理策略总览
