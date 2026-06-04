# PM Solution Design Skills

> 帮助产品经理把模糊需求整理成产品设计素材：功能定义、用户流程、页面原型、状态边界、验收口径和团队沟通说明。

[![version](https://img.shields.io/badge/version-3.0.0-2f6feb)](./CHANGELOG.md)
[![license](https://img.shields.io/badge/license-MIT-green)](./LICENSE)
[![platforms](https://img.shields.io/badge/platforms-Claude%20Code%20%7C%20Codex%20%7C%20Cursor%20%7C%20Gemini%20CLI-6f42c1)](#支持平台)

`pm-solution-design` 是面向产品经理的产品设计素材助手。它帮助 PM 澄清需求、定义功能、梳理用户流程、生成 HTML 原型，并整理可用于团队沟通的产品素材。

它不是正式 PRD 成品生成器，也不是研发方案设计器。接口、数据模型、表结构、伪代码、技术选型、具体人天和研发实现方案不在输出范围内。

## 能力地图

| 能力 | 它解决什么 |
|---|---|
| Natural Product Conversation | 用自然产品对话澄清目标、用户、边界和关键问题。 |
| Product Material Output | 输出产品设计素材、方案讨论稿或快速草稿。 |
| HTML Prototype | 生成单文件 HTML 原型，表达流程关系、页面结构、关键交互和状态反馈。 |
| Product Quality Check | 内部检查目标、边界、流程、状态、验收口径和待确认项。 |
| Boundary Language | 保持产品语言，避免替研发设计实现方案。 |

## 适用场景

- 澄清模糊需求、老板想法或还没成形的功能点。
- 准备 PRD 素材，而不是直接生成正式成品文档。
- 梳理用户流程、页面预期、状态异常和验收口径。
- 输出 HTML 原型，降低 PM 与研发、设计、测试的沟通成本。
- 做方案讨论，明确取舍、风险和待确认项。

## 输出形态

| 输出形态 | 适用场景 |
|---|---|
| 产品设计素材 | 需求方向基本明确，PM 准备整理正式 PRD 或和团队对齐。 |
| 方案讨论稿 | 需求仍在早期，需要先讨论方向、流程和取舍。 |
| 快速草稿 | 信息不足，或用户要求先快速整理一版。 |

## 项目结构

```text
skills/pm-solution-design/
  SKILL.md
  references/
    conversation.md
    output.md
    quality.md
    html-prototype.md
  examples/
    product-material.md
```

核心文件分工：

- `SKILL.md`：入口、适用场景、加载规则和硬边界。
- `conversation.md`：自然产品对话方式。
- `output.md`：三种输出形态和默认结构。
- `quality.md`：内部质量检查和技术边界。
- `html-prototype.md`：HTML 原型规则。
- `examples/product-material.md`：产品设计素材示例。

## 支持平台

| 平台 | 配置文件 | 上下文入口 |
|---|---|---|
| Claude Code | `.claude-plugin/plugin.json` | `CLAUDE.md` |
| Codex | `.codex-plugin/plugin.json` | `AGENTS.md` |
| Cursor | `.cursor-plugin/plugin.json` | `.cursorrules` |
| Gemini CLI | `gemini-extension.json` | `GEMINI.md` |

## 安装方式

Claude Code 推荐通过 Stayer Marketplace 安装；其他平台使用常规 `git clone` 获取仓库后，从本地路径安装或复制入口文件。

### Claude Code

通过 Stayer Marketplace 安装：

```text
/plugin marketplace add StayerYao/marketplace
/plugin install pm-solution-design@stayer-marketplace
```

安装后使用 `/pm-solution-design:pm-solution-design`，或输入 PRD 素材、产品设计、需求澄清、用户流程、HTML 原型、方案讨论稿等关键词触发。

本地验证或临时使用时，也可以直接通过 `--plugin-dir` 加载当前仓库：

```bash
claude --plugin-dir "$PWD"
```

通过 `--plugin-dir` 加载后，进入 Claude Code 运行 `/reload-plugins` 让插件生效。

### Codex

获取仓库代码：

```bash
git clone https://github.com/StayerYao/PM-Solution-Design-Skills.git
cd PM-Solution-Design-Skills
```

安装 skill 到本机 Codex skills 目录：

```bash
mkdir -p ~/.codex/skills
cp -R skills/pm-solution-design ~/.codex/skills/
```

如果希望在某个项目中显式启用，把 `AGENTS.md` 复制到目标项目根目录，或将其中的 `pm-solution-design` 触发规则合并进目标项目已有的 `AGENTS.md`。Codex 会根据 `AGENTS.md` 和已安装的 skill，在相关需求场景下加载 `pm-solution-design`。

### Cursor

Cursor 项目级使用时，先获取仓库代码，再将以下内容复制到目标项目根目录：

```bash
git clone https://github.com/StayerYao/PM-Solution-Design-Skills.git
cd PM-Solution-Design-Skills
```

```bash
cp .cursorrules /path/to/your-project/.cursorrules
mkdir -p /path/to/your-project/skills
cp -R skills/pm-solution-design /path/to/your-project/skills/
```

如果你的 Cursor 版本支持插件目录，也可以保留仓库根目录结构，通过 `.cursor-plugin/plugin.json`、`.cursorrules` 和 `skills/` 作为插件入口。

### Gemini CLI

获取仓库代码：

```bash
git clone https://github.com/StayerYao/PM-Solution-Design-Skills.git
cd PM-Solution-Design-Skills
```

从本地路径安装到 Gemini CLI：

```bash
gemini extensions install "$PWD"
```

本地开发时可以改用链接方式，修改后无需反复安装：

```bash
gemini extensions link "$PWD"
```

Gemini CLI 会读取 `gemini-extension.json` 中的 `contextFileName`，并加载 `GEMINI.md` 作为上下文入口。安装或更新扩展后，重启 Gemini CLI 会话让变更生效。

### 手动复制

如果你的客户端不支持插件目录，先获取仓库代码，再把以下文件复制到目标项目根目录：

```bash
git clone https://github.com/StayerYao/PM-Solution-Design-Skills.git
cd PM-Solution-Design-Skills
```

- `skills/pm-solution-design/`
- 对应平台的上下文入口：`CLAUDE.md`、`AGENTS.md`、`.cursorrules` 或 `GEMINI.md`
- 对应平台的配置文件：`.claude-plugin/plugin.json`、`.codex-plugin/plugin.json`、`.cursor-plugin/plugin.json` 或 `gemini-extension.json`

## 升级方式

### Claude Code

```text
/plugin marketplace update stayer-marketplace
/plugin update pm-solution-design@stayer-marketplace
```

更新后重启 Claude Code，或重新进入会话让新版插件生效。

### Codex

```bash
cd PM-Solution-Design-Skills
git pull
cp -R skills/pm-solution-design ~/.codex/skills/
```

如果目标项目使用了本仓库的 `AGENTS.md`，同步复制或手动合并新版 `AGENTS.md`。

### Cursor

如果使用项目级复制安装，重新获取仓库最新代码后覆盖目标项目中的同名文件：

```bash
cp .cursorrules /path/to/your-project/.cursorrules
cp -R skills/pm-solution-design /path/to/your-project/skills/
```

### Gemini CLI

```bash
cd PM-Solution-Design-Skills
git pull
gemini extensions install "$PWD"
```

如果是通过 `gemini extensions link "$PWD"` 链接的本地开发目录，更新本仓库代码后重启 Gemini CLI 会话即可。

## 本地评估

```bash
npm test
```

或直接运行：

```bash
./evals/test-eval-suite.sh
```

真实模型评估：

```bash
./evals/run-eval.sh
./evals/run-eval.sh complex-rules
```

## License

MIT
