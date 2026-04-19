---
title: "POWER Framework"
type: concept
tags: [提示工程, 框架, POWER, 工作流]
sources: ["原始资料/01-文章/Prompt Engineering in 2025_ Complete Guide for ChatGPT, Claude, and Gemini.md"]
last_updated: 2026-04-19
---

## 定义

POWER Framework 是一套偏工作流导向的提示框架，常写为 Purpose、Output Format、Working Context、Examples、Refinement。它强调不只定义任务，还要定义结果形态、上下文和后续打磨标准。

## 组成部分

- **Purpose**：任务目标
- **Output Format**：输出结构
- **Working Context**：背景信息
- **Examples**：示例
- **Refinement**：质量要求或优化方向

## 特点

POWER 比较适合“需要交付成品”的场景，因为它天然关心结果长什么样、依据什么背景写、最终如何继续打磨。

## 适用场景

- 商业文档
- 研究总结
- 对外输出材料
- 多轮迭代改写任务

## 优势

1. 兼顾任务定义与结果交付
2. 强调格式与 refinement，利于多轮打磨
3. 与 Few-shot、RAG 等技巧兼容性高

## 局限

- 比 CRAFT 更长、更重
- 对极简任务可能不划算
- 需要使用者有一定提示编写经验

## 关联连接
- [[Prompt_Engineering]] — 提示工程总览
- [[Prompt_Design]] — POWER 属于交付导向设计方法
- [[RAG]] — Working Context 常与检索增强结合
- [[摘要-prompt-engineering-2025-guide-promptbuilder]] — 本框架的来源摘要
