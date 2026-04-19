# Wiki 操作日志

---

## [2026-04-12] ingest | 批量摄入提示工程核心资料

### 处理文件清单

**Articles（5 篇）：**
- `原始资料/01-文章/提示设计策略  _  Gemini API.md` — Google Gemini 中文指南
- `原始资料/01-文章/Prompt Engineering in 2025_ Complete Guide for ChatGPT, Claude, and Gemini.md` — PromptBuilder 指南
- `原始资料/01-文章/The Complete Guide to AI Prompt Engineering in 2025-2026.md` — Espo.ai 指南
- `原始资料/01-文章/The Complete Prompt Engineering Guide (2025).md` — BrilliantPrompts 指南
- `原始资料/01-文章/Prompting best practices-Anthropic.md` — Anthropic 官方最佳实践

**Papers（2 篇）：**
- `原始资料/02-论文/Goolge-Prompt-Engineering-whitepaper.pdf` — Google 官方白皮书（65 页）
- `原始资料/02-论文/5C Prompt Contracts .pdf` — 5C 提示契约研究论文

### 创建的来源摘要（7 个）

| 文件 | 描述 |
|------|------|
| [[摘要-gemini-api-prompting-strategies]] | Gemini API 提示设计策略 |
| [[摘要-prompt-engineering-2025-guide-promptbuilder]] | Prompt Engineering 2025 完整指南 |
| [[摘要-ai-prompt-engineering-2025-2026-espo]] | AI 提示工程 2025-2026 指南 |
| [[摘要-complete-prompt-engineering-guide-2025]] | 完整提示工程指南 2025 |
| [[摘要-anthropic-prompting-best-practices]] | Anthropic 提示最佳实践 |
| [[摘要-google-prompt-engineering-whitepaper]] | Google 提示工程白皮书 |
| [[摘要-5c-prompt-contracts-paper]] | 5C Prompt Contracts 论文 |

### 创建的概念页面（5 个）

| 页面 | 类型 | 核心内容 |
|------|------|----------|
| [[Prompt_Engineering]] | 核心概念 | 提示工程总览、七大要素、技术分类 |
| [[5C_Framework]] | 框架 | 5C 提示契约框架详解 |
| [[Chain_of_Thought]] | 技术 | 思维链技术、Zero-shot/Few-shot CoT |
| [[Few_Shot_Prompting]] | 技术 | 少样本提示最佳实践 |
| [[Context_Engineering]] | 范式 | 从提示工程到上下文工程的转变 |

### 创建的实体页面（4 个）

| 页面 | 描述 |
|------|------|
| [[Google]] | Google 公司及其 AI 产品 |
| [[Anthropic]] | Anthropic 公司及其安全研究 |
| [[Gemini]] | Google Gemini 模型家族特性 |
| [[Claude]] | Anthropic Claude 模型家族特性 |

### 冲突与发现

**知识冲突（已标注）：**
- 在 [[5C_Framework]] 页面中记录了「5C vs 复杂 DSL 之争」的知识冲突

**重要发现：**
1. **提示长度悖论**：研究表明 150-300 词是最佳长度，超过 3,000 tokens 性能显著下降
2. **CoT 悖论**：现代推理模型（GPT-5, Claude 4, Gemini 3）内部自动推理，显式 CoT 反而可能有害
3. **5C 效率优势**：平均仅需 54 tokens 输入，比 DSL 节省 6 倍以上
4. **Gemini 简化趋势**：Gemini 3 不再需要复杂提示工程，建议使用简化提示
5. **Context Engineering 范式**：行业正在从单个提示优化转向系统上下文管理

### 更新文件
- [[index.md]] — 重新组织了总目录结构
- [[log.md]] — 记录本次操作（本条目）

### 归档操作
所有 7 个源文件已移动至 `原始资料/09-归档/` 目录。

---

## [2026-04-12] query | 基于 5C Framework 设计 Markdown 笔记提示词

- **查询**: 根据 5C Framework 设计撰写 Markdown 格式知识笔记的提示词
- **引用**: [[5C_Framework]]
- **输出**: 已创建 synthesis 文件 [[5c-prompt-markdown-note-taking]]
- **更新**: [[index.md]] 已注册新 synthesis

### 提示词特色
- 遵循 5C 框架：Character/Cause/Constraint/Contingency/Calibration
- Token 高效（约 150 tokens）
- 包含完整的使用示例和变体建议
- 内置质量自检机制（Calibration）

---

## [2026-04-12] lint | 知识库健康检查

### ✅ 绿灯项
- 所有来源页面均有双向链接引用
- 所有概念页面均有双向链接引用
- 所有实体页面均有双向链接引用
- 新知识冲突已正确标注

### ⚠️ 黄灯项
- **8 个未同步索引（文件不存在但 index.md 已注册）**：
  - [[Zero_Shot_Prompting]] — 计划中，待创建
  - [[APE_Framework]] — 计划中，待创建
  - [[CO-STAR_Framework]] — 计划中，待创建
  - [[RISEN_Framework]] — 计划中，待创建
  - [[CRAFT_Framework]] — 计划中，待创建
  - [[POWER_Framework]] — 计划中，待创建
  - [[ReAct]] — 计划中，待创建
  - [[Tree_of_Thoughts]] — 计划中，待创建
  - [[RAG]] — 计划中，待创建

- **10 个死链（页面引用不存在的文件）**：
  - [[Constitutional_AI]]（被 Anthropic.md 引用）
  - [[Adaptive_Thinking]]（被 Anthropic.md、Claude.md 引用）
  - [[Agentic_Systems]]（被 Anthropic.md、Context_Engineering.md 引用）
  - [[Token_Efficiency]]（被 5C_Framework.md、摘要-5c-prompt-contracts-paper.md 引用）
  - [[Prompt_Design]]（被 5C_Framework.md、摘要-5c-prompt-contracts-paper.md 引用）
  - [[DSL_Prompting]]（被 5C_Framework.md 引用）
  - [[ChatGPT]]（被 摘要-complete-prompt-engineering-guide-2025.md 引用）
  - [[DeepMind]]（被 Google.md 引用）

### ❌ 红灯项
- **1 个待解决的知识冲突**：
  - [[5C_Framework]] 页面中记录的「5C vs 复杂 DSL 之争」（概念性标注，待补充具体冲突内容）

### 🛠️ 下一步行动
1. **高优先级**：创建核心概念页面（Zero_Shot_Prompting、ReAct、RAG）
2. **中优先级**：创建框架页面（APE、CO-STAR、RISEN、CRAFT、POWER）
3. **低优先级**：补充辅助概念（Constitutional_AI、DeepMind、Token_Efficiency 等）
4. **可选**：完善 5C_Framework 的知识冲突区块，补充具体争议点

### 统计
- 总文件数：19 个（不含 index/log）
- 存在页面：19 个
- 孤儿页面：0 个
- 未同步索引：8 个（计划中的框架/技术）
- 死链：10 个（辅助/补充概念）
- 知识冲突：1 个（概念性标注）

---

## [2026-04-19] ingest | 引入 Prompt Engineering Full Course 课程转录

- **源文件**: `原始资料/03-转录/Prompt Engineering Full Course.md`
- **新增**: [[摘要-prompt-engineering-full-course-tech-with-tim]], [[Zero_Shot_Prompting]]
- **更新**: [[Prompt_Engineering]], [[index.md]]
- **整合重点**:
  - 补充了 “Steering vs Commanding” 的实操视角
  - 将零样本提示独立成页，承接既有索引与概念链接
  - 为课程转录建立一对一来源摘要，便于后续引用
- **冲突**: 无

---

## [2026-04-19] lint | 优先修复 5 个核心页面死链

- **目标页面**: [[5C_Framework]], [[Chain_of_Thought]], [[Context_Engineering]], [[Claude]], [[Anthropic]]
- **新增页面**:
  - [[DSL_Prompting]]
  - [[Token_Efficiency]]
  - [[Prompt_Design]]
  - [[Tree_of_Thoughts]]
  - [[ReAct]]
  - [[RAG]]
  - [[Agentic_Systems]]
  - [[Adaptive_Thinking]]
  - [[Constitutional_AI]]
  - [[DeepMind]]
- **结果**:
  - 上述 5 个核心页面中的死链已全部清除
  - 连带修复了 [[Google]] 的 `[[DeepMind]]` 死链
  - `知识库/index.md` 已同步注册新增概念与实体
- **剩余问题**:
  - `知识库/index.md` 仍有 5 个已登记未创建页面：[[APE_Framework]], [[CO-STAR_Framework]], [[RISEN_Framework]], [[CRAFT_Framework]], [[POWER_Framework]]
  - 非核心页仍有少量相关死链，主要来自来源摘要页对上述框架的引用

---

## [2026-04-19] lint | 补齐框架页并修正 sources 规范

- **新增页面**:
  - [[APE_Framework]]
  - [[CO-STAR_Framework]]
  - [[RISEN_Framework]]
  - [[CRAFT_Framework]]
  - [[POWER_Framework]]
  - [[ChatGPT]]
- **修复内容**:
  - 清除了来源摘要页中对上述 5 个框架页的剩余死链
  - 补齐了 `[[ChatGPT]]`，清除相关实体死链
  - 将多处 `sources` 字段改为明确的 `原始资料/` 相对路径写法
  - 修正 [[5c-prompt-markdown-note-taking]] 的 `sources`，使其符合 `CLAUDE.md`
- **结果**:
  - `知识库/index.md` 中原先登记未创建的 5 个框架页已全部落地
  - 剩余死链应已清零
