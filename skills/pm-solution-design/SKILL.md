---
name: pm-solution-design
description: Use when clarifying product ideas, shaping feature concepts, preparing PRD material, designing user flows, creating product discussion drafts, or producing HTML product prototypes for PM-to-team communication. Triggers include 产品设计, PRD素材, 需求澄清, 功能规划, 产品方案, 用户流程, HTML原型, 方案讨论稿, 快速草稿.
---

# PM Solution Design

## 用途

本 skill 用于帮助产品经理把模糊需求整理成产品设计素材，包括功能定义、用户流程、页面原型、状态边界、验收口径和团队沟通说明。

它不是正式 PRD 成品生成器，也不是研发方案设计器。

## 适用场景

使用本 skill 处理：

- 模糊需求澄清；
- 产品方案整理；
- 功能规划；
- PRD 素材准备；
- 用户流程设计；
- 页面与交互预期整理；
- HTML 产品原型输出；
- 方案讨论稿或快速草稿。

## 不适用场景

不要用于：

- 纯代码实现；
- bug 修复；
- API 设计；
- 数据库设计；
- 技术架构设计；
- 排期或人天估算；
- 已有完整 PRD 的研发执行计划。

## 启动要求

1. 声明使用 `pm-solution-design`。
2. 读取并遵循：
   - `references/conversation.md`
   - `references/output.md`
   - `references/quality.md`
   - `references/html-prototype.md`
3. 使用自然产品对话推进需求澄清。
4. 根据用户意图自然选择输出形态：产品设计素材 / 方案讨论稿 / 快速草稿。
5. 涉及页面、流程或交互时，默认输出单文件 HTML 原型。
6. 输出前按 `references/quality.md` 做内部检查。
7. 输出完整内容后，用自然语言补充素材用途、待确认项和使用建议。

## 核心原则

- 产品视角优先：定义用户、场景、行为、反馈和边界。
- 自然对话：像产品顾问一样澄清和收敛。
- 素材定位：输出用于 PM 二次加工和团队沟通，不伪装成最终正式文档。
- 原型辅助：HTML 原型表达产品预期、流程关系、页面结构、关键交互和状态反馈，不代表最终视觉稿或前端实现方案。
- 技术克制：不替研发做实现设计。
- 待确认显式：不确定内容必须列为假设或待确认项。

## 禁止内容

不得输出：

- API 路径、请求体、响应体；
- 字段类型、表结构、数据模型；
- 伪代码；
- 技术选型；
- 缓存、队列、锁、事务；
- 并发一致性方案、防超卖策略；
- 具体人天、排期；
- “研发应该如何实现”的建议。

## 输出摘要

如果素材相对完整，可以使用类似表达：

> 这份素材已覆盖目标、边界、用户流程、页面原型、状态异常和验收口径，可作为 PM 整理 PRD 与团队沟通的基础。

如果信息不足，可以使用类似表达：

> 这是一版快速草稿，基于当前信息整理了方向和假设，不适合直接交付研发。
