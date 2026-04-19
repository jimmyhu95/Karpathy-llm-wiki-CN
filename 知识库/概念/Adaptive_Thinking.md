---
title: "Adaptive Thinking（自适应思考）"
type: concept
tags: [推理模型, Claude, 思考模式, 提示工程]
sources: ["原始资料/01-文章/Prompting best practices-Anthropic.md"]
last_updated: 2026-04-19
---

## 定义

Adaptive Thinking 是 Anthropic 在 Claude 4.6 代模型中强调的思考机制：模型会根据任务难度动态决定要思考多久、思考多深，而不是总使用固定的推理预算。

## 与旧模式的区别

早期 extended thinking 更像“手动预算”：

- 通过 `budget_tokens` 指定思考上限

Adaptive Thinking 更像“自动调度”：

- 模型按任务复杂度自调推理深度
- 开发者更多通过 `effort` 控制整体倾向

## 优势

1. 简单任务更快结束
2. 复杂任务能保留足够推理空间
3. 比固定预算更贴近真实工作负载

## 适用场景

- 长链路编码任务
- 多工具研究任务
- 长程代理工作流
- 复杂分析与规划任务

## 注意事项

- 思考更深通常意味着更高延迟与 token 成本
- 若系统已经给足上下文，显式要求“逐步思考”未必总是增益
- 需要结合具体 workload 评估 `effort` 等级

## 关联连接
- [[Claude]] — Adaptive Thinking 是其 4.6 代关键特性
- [[Anthropic]] — 该机制由 Anthropic 官方文档重点介绍
- [[Agentic_Systems]] — 对长程代理任务尤其重要
