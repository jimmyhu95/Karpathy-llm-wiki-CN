---
title: "RAG（检索增强生成）"
type: concept
tags: [提示工程, RAG, 检索, 知识库]
sources: ["原始资料/01-文章/The Complete Guide to AI Prompt Engineering in 2025-2026.md", "原始资料/02-论文/Goolge-Prompt-Engineering-whitepaper.pdf"]
last_updated: 2026-04-19
---

## 定义

RAG（Retrieval-Augmented Generation，检索增强生成）是指在模型回答前，先从外部知识源检索相关信息，再把检索结果注入上下文，由模型据此生成答案。

## 作用

RAG 解决的是“模型参数记忆不够新、不够全、不可验证”的问题，把知识获取从“全靠模型记忆”转为“模型 + 外部知识”。

## 基本流程

1. 用户提出问题
2. 系统从知识库中检索相关片段
3. 将片段注入提示上下文
4. 模型基于检索内容生成答案

## 优势

- 能接入最新或私有知识
- 降低纯参数记忆带来的幻觉
- 便于溯源和引用

## 风险

- 检索错，生成也会错
- 上下文过长会稀释关键信号
- 如果片段拼接混乱，模型会误读来源

## 与上下文工程的关系

[[Context_Engineering]] 关注的是如何构造整段高信号上下文；RAG 正是其中最关键的外部数据注入机制之一。

## 适用场景

- 企业知识库问答
- 文档助手
- 研究总结与引用型回答
- 需要新鲜信息或私域资料的系统

## 关联连接
- [[Context_Engineering]] — RAG 是其核心组件之一
- [[Prompt_Engineering]] — RAG 让提示从“写问题”扩展到“构造信息环境”
- [[Agentic_Systems]] — 代理系统常把检索作为第一步动作
