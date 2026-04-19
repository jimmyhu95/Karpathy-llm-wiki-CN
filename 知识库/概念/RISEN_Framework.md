---
title: "RISEN Framework"
type: concept
tags: [提示工程, 框架, RISEN, 多步骤任务]
sources: ["原始资料/01-文章/The Complete Guide to AI Prompt Engineering in 2025-2026.md"]
last_updated: 2026-04-19
---

## 定义

RISEN Framework 是更适合复杂任务的提示框架，通常包含 Role、Instructions、Steps、End Goal、Narrowing。它适合把任务拆成多个执行层次，让模型既知道身份与方向，也知道边界和最终目标。

## 组成部分

- **Role**：模型扮演的角色
- **Instructions**：核心指令
- **Steps**：步骤或流程
- **End Goal**：最终要达成的结果
- **Narrowing**：限制范围，避免跑偏

## 适用场景

- 多步骤分析
- 项目规划
- 复杂研究任务
- 需要逐步交付中间结果的工作

## 优势

1. 适合复杂任务分解
2. 能减少模型在长任务中的方向漂移
3. 便于把任务目标和执行步骤同时显式化

## 局限

- 比 APE 等轻量框架更重
- 对简单任务可能属于过度设计
- 如果 Steps 写得过死，可能压制模型更优路径

## 关联连接
- [[Prompt_Engineering]] — 提示工程总览
- [[Prompt_Design]] — RISEN 体现了任务分解式设计
- [[Agentic_Systems]] — 复杂代理任务常借鉴类似结构
- [[摘要-ai-prompt-engineering-2025-2026-espo]] — 本框架的来源摘要
