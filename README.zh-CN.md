# HCI UI 设计与可用性规范 Skill（`hci-ui-design`）

[![Agent Skills](https://img.shields.io/badge/Agent_Skills-v1_Standard-blue)](https://agentskills.io)
[![Claude Code](https://img.shields.io/badge/Claude_Code-支持-6B4FBB)](#claude-code-安装方式)
[![OpenAI Codex](https://img.shields.io/badge/OpenAI_Codex-支持-10A37F)](#openai-codex-安装方式)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[English README](README.md) · [阅读完整中文 HCI 界面设计指南](docs/HCI-UI-Design-Guide-CN.md)

一个遵循 **Agent Skills 开放标准**、同时开箱适配 **Claude Code** 与 **OpenAI Codex** 的人机交互（HCI）UI/UX 设计与可用性评审技能包。

本项目从完整的 9 章 HCI 课程体系、**12 条动画原则的 UI 落地规范**与 **10 条 UI 去冗余与布局稳定实战法则**中提炼而成，涵盖认知心理学（注意力/感知/记忆/米勒定律/诺曼两大鸿沟）、情感化与伦理交互（错误文案/PET/游戏化/反暗黑模式）、概念模型与交互流程、Dix 可用性原则、Nielsen 十大启发式原则、Shneiderman 八大黄金法则、格式塔视觉与表单/导航/数据可视化实战规范、删冗余/写清楚/留空间/对标成熟产品打磨清单、动效参数与研发交付标准，以及 DECIDE 与 SUS 可用性评估体系。采用**渐进式披露（Progressive Disclosure）**分层结构，既不浪费上下文 Token，又能在关键场景按需加载深度规范。

---

## 核心能力模式

1. **界面设计模式（Design Mode）**：在编写 Web / 移动端 / 小程序 / 桌面端 UI 代码或原型前，先对齐概念模型与用户心智，落地尺度、视觉层级、格式塔分组与全交互态。
2. **启发式评审模式（Audit Mode）**：基于 Nielsen H1–H10、Shneiderman 八大法则与格式塔定律，对现有设计稿或前端代码输出分级问题清单（Critical / Major / Minor / Enhancement）及精准修复方案。
3. **组件精修模式（Component Craft Mode）**：专项把关表单设计（常驻/浮动标签、输入掩码、就地校验、Tab 顺序、触控热区）、导航架构与 5 大标准菜单图标、人性化错误文案、通过灰度测试的无障碍数据可视化，以及 **10 条 UI 去冗余与稳定性法则**（去装饰彩边、去重复文案、禁嵌套弹窗、动作明确按钮、异常态高亮、整行可点、图片占位防跳动、单页统一骨架屏、对标成熟应用）。
4. **动效与微交互模式（Motion & Animation Mode）**：落地 12 条动画原则与精确 UI 参数（`100–200ms`/`200–400ms` 时长分层、进入缓出/离开缓入/移动缓入缓出、弹簧物理 vs 关键帧、`30–70ms` 交错总长 `<=500ms`、`5%–15%` 弹性过冲）、四层使用优先级，以及面向开发的四要素交付参数表。
5. **可用性评估模式（Evaluation Mode）**：按 **DECIDE** 框架输出测试计划、编写“场景+目标+完成条件”型用户任务（杜绝引导点击步骤）、规范问卷措辞，并提供标准 **SUS** 10 题计分与 A–F 评级表。

---

## 安装指南

### 方式一：通用一行命令（`npx skills`，同时支持 Claude Code / Codex 等）

```bash
npx skills add xujiao77/hci-ui-design-skill
```

### 方式二：Claude Code 安装方式

**通过 Claude Code 插件市场直接安装（推荐）：**
```text
/plugin marketplace add xujiao77/hci-ui-design-skill
/plugin install hci-ui-design@hci-ui-design-marketplace
```

**或克隆后使用脚本安装：**
```bash
git clone https://github.com/xujiao77/hci-ui-design-skill.git
cd hci-ui-design-skill
# macOS / Linux（全局安装至 ~/.claude/skills/hci-ui-design）
./scripts/install.sh --target claude --scope global
# 或项目级安装（.claude/skills/hci-ui-design）
./scripts/install.sh --target claude --scope project --project-dir /path/to/your-repo
```

### 方式三：OpenAI Codex 安装方式

```bash
git clone https://github.com/xujiao77/hci-ui-design-skill.git
cd hci-ui-design-skill
# macOS / Linux（全局安装至 ~/.codex/skills/hci-ui-design）
./scripts/install.sh --target codex --scope global
# 或项目级安装（.agents/skills/hci-ui-design）
./scripts/install.sh --target codex --scope project --project-dir /path/to/your-repo
```

**Windows（PowerShell）一键同时安装到 Claude Code 和 Codex：**
```powershell
git clone https://github.com/xujiao77/hci-ui-design-skill.git
cd hci-ui-design-skill
.\scripts\install.ps1 -Target all -Scope global
```

---

## 使用示例

- **让 Claude / Codex 按 HCI 规范写界面**：
  > 请使用 `hci-ui-design`（在 Codex 中可用 `$hci-ui-design`）帮我设计并实现一个移动端注册与支付表单，要求符合格式塔接近性、带输入掩码、清晰的实时校验和逻辑 Tab 顺序。
- **做 UI / 代码可用性评审**：
  > 用 `hci-ui-design` 对当前页面的代码做一次完整的 Nielsen 启发式可用性评审，按严重级别列出问题并直接给出修改代码。
- **数据可视化无障碍优化**：
  > 检查这组统计图表是否符合 HCI 数据可视化与色盲灰度无障碍规范，并帮我改进配色、标注与纹理。
- **动效设计与研发交付参数**：
  > 请按 `hci-ui-design` 的 12 条 UI 动画原则，为弹窗弹出和列表瀑布入场编写动效代码，并给出包含持续时间、缓动/弹簧参数、延迟时间和属性起止值的研发交付表。
- **规划可用性测试与 SUS 问卷**：
  > 按 DECIDE 框架为我们的小程序原型生成一份包含 4 个真实场景任务和 SUS 评分表的可用性测试方案。

---

## 开源协议

基于 [MIT License](LICENSE) 开源，欢迎 Fork、Star 与改进。
