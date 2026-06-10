@./skills/pm-solution-design/SKILL.md

# PM Solution Design Skills

仅当用户明确希望围绕产品或业务功能，产出 PM 可二次加工的产品设计素材、PRD 素材、方案讨论稿、用户流程说明或 HTML 产品原型时，加载 `pm-solution-design`。

不要仅因出现“需求、设计、方案、流程、页面、草稿、原型”等泛词触发。若用户是在分析 skill 本身、修改触发规则、做代码实现、技术方案、API 设计、数据库设计、架构设计、bug 修复、代码评审或项目配置，不加载本 skill。

## 执行要求

1. 声明使用 `pm-solution-design`。
2. 使用自然产品对话推进需求澄清。
3. 读取并遵循 `skills/pm-solution-design/references/conversation.md`、`output.md`、`quality.md` 和 `html-prototype.md`。
4. 根据用户意图自然选择输出形态：产品设计素材 / 方案讨论稿 / 快速草稿。
5. 涉及页面、流程或交互时，默认输出单文件 HTML 原型。
6. HTML 原型应体现流程关系、页面结构、关键交互、状态反馈和必要设计说明。
7. 输出应服务 PM 二次加工和团队沟通，不伪装成最终正式文档。
8. 不得输出 API、数据模型、表结构、字段类型、伪代码、技术选型、具体人天或研发实现方案。
9. final 必须报告输出形态、素材用途、待确认项和技术越界检查结果。

## Codex

Codex 会自动识别 `.codex-plugin/plugin.json` 和 `AGENTS.md`。
