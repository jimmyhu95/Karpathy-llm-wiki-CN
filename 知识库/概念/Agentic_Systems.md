---
title: "Agentic Systems（智能体系统）"
type: concept
tags: [智能体, Agents, 工作流, 提示工程]
sources: ["原始资料/01-文章/Prompting best practices-Anthropic.md", "原始资料/01-文章/The Complete Guide to AI Prompt Engineering in 2025-2026.md", "原始资料/03-转录/Prompt Engineering Full Course.md"]
last_updated: 2026-04-19
---

## 定义

Agentic Systems 指以语言模型为核心、能够在多步骤任务中自主规划、调用工具、读取环境状态并持续迭代的系统。它不再只是单轮问答，而是“思考 + 行动 + 反馈 + 继续执行”的闭环。

## 核心组成

- **模型**：负责任务理解与决策
- **工具**：搜索、代码执行、数据库、浏览器等
- **状态**：记忆、文件、任务队列、会话摘要
- **约束**：权限边界、停止条件、失败回退

## 关键能力

1. 长程任务执行
2. 多工具编排
3. 中间状态保存与恢复
4. 基于反馈持续修正路线

## 设计重点

- 明确什么时候调用工具
- 为模型提供可恢复的状态表示
- 控制自主性，避免过度行动
- 在关键节点加入验证与回滚机制

## 与相关概念

- [[ReAct]]：智能体常用的推理-行动循环模式
- [[Context_Engineering]]：决定代理每一步拥有什么上下文
- [[Adaptive_Thinking]]：在复杂任务中影响模型的思考深度调节

## 关联连接
- [[Claude]] — Claude 4.x 被频繁用于智能体式编码与研究
- [[Anthropic]] — 其官方文档明确强调 agentic 系统用法
- [[ReAct]] — 智能体工作流常见基础范式
- [[Context_Engineering]] — 智能体系统高度依赖上下文策划
