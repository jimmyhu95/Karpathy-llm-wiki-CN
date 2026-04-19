---
title: "Constitutional AI（宪法式 AI）"
type: concept
tags: [AI 安全, Anthropic, 对齐, 训练方法]
sources: ["原始资料/01-文章/Prompting best practices-Anthropic.md"]
last_updated: 2026-04-19
---

## 定义

Constitutional AI 是 Anthropic 提出的模型训练与对齐思路：模型不只依赖人类偏好反馈，还会参考一组明确原则（constitution）来评估和修正自己的回答，使其更安全、更一致、也更可解释。

## 核心目标

- 提升有害请求下的稳健性
- 减少完全依赖人工打标
- 让模型行为更贴近一套可讨论、可审视的原则

## 核心思路

1. 定义一组行为原则
2. 让模型基于这些原则评估候选回答
3. 通过训练让模型逐渐内化这些规则

## 意义

Constitutional AI 代表一种“把对齐规则显式化”的尝试，常被视为 Anthropic 安全路线的重要标志。

## 局限

- 原则如何制定，本身就带有价值判断
- 原则显式化不等于在所有情境下都能稳定执行
- 仍需要配合更广泛的安全测试与评估

## 关联连接
- [[Anthropic]] — 该公司最具代表性的安全理念之一
- [[Claude]] — Claude 系列的安全设计常与此一并讨论
- [[Prompt_Engineering]] — 安全边界也会影响提示设计策略
