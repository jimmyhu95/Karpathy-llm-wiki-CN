---
title: "CRAFT Framework"
type: concept
tags: [提示工程, 框架, CRAFT, 写作结构]
sources: ["原始资料/01-文章/The Complete Prompt Engineering Guide (2025).md"]
last_updated: 2026-04-19
---

## 定义

CRAFT Framework 是一个高可用的通用提示模板，包含 Context、Role、Action、Format、Tone。它的强项在于：既保留足够结构，又不至于像 DSL 一样过重。

## 组成部分

- **Context**：背景与场景
- **Role**：模型角色
- **Action**：具体动作
- **Format**：输出格式
- **Tone**：语气风格

## 为什么实用

CRAFT 把日常提示里最常见也最重要的五件事都显式写了出来，因此适合作为“默认起手式”。

## 适用场景

- 写邮件、文案、说明文
- 会议纪要整理
- 内容改写与摘要
- 结构化问答

## 优势

1. 易记、易教、易复用
2. 比随手写的自然语言提示更稳定
3. 可适配写作、总结、分析等多类任务

## 局限

- 不包含显式回退和校准机制
- 对多轮任务不如 RISEN / Agentic 模式强
- 若任务高度格式化，可能还需配合 [[DSL_Prompting]]

## 关联连接
- [[Prompt_Engineering]] — 提示工程总览
- [[Prompt_Design]] — 通用型提示设计框架
- [[DSL_Prompting]] — 更高结构度的另一种选择
- [[摘要-complete-prompt-engineering-guide-2025]] — 本框架的来源摘要
