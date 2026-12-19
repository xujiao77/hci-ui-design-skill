# HCI UI Design Skill (`hci-ui-design`)

[![Agent Skills](https://img.shields.io/badge/Agent_Skills-v1_Standard-blue)](https://agentskills.io)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-6B4FBB)](#install-for-claude-code)
[![OpenAI Codex](https://img.shields.io/badge/OpenAI_Codex-Compatible-10A37F)](#install-for-openai-codex)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[简体中文 README](README.zh-CN.md) · [完整中文 HCI 指南](docs/HCI-UI-Design-Guide-CN.md)

An evidence-based **Human-Computer Interaction (HCI) UI/UX Design, Heuristic Audit, and Usability Testing** Agent Skill packaged for **Claude Code**, **OpenAI Codex**, and any [Agent Skills](https://agentskills.io)-compliant coding agent.

Distilled from a complete 9-chapter HCI curriculum—covering cognitive psychology, emotional & ethical interaction, conceptual models, usability principles, Nielsen's 10 Heuristics, Shneiderman's 8 Golden Rules, Gestalt visual layout, forms/navigation/data visualization craft, and DECIDE/SUS usability evaluation—using **progressive disclosure** so agents stay fast and context-efficient.

---

## What This Skill Enables

- **Design Mode**: Build Web, Mobile, MiniProgram, or Desktop UIs grounded in conceptual models, Miller's Law (`7 ± 2`), Norman's Gulfs, visual hierarchy, and Gestalt principles.
- **Audit Mode**: Run severity-rated heuristic reviews (`Critical` / `Major` / `Minor` / `Enhancement`) citing exact HCI principles with actionable UI/code fixes.
- **Component Craft Mode**: Enforce best practices for **Forms** (persistent/floating labels, input masks, inline validation, Tab order, touch targets), **Navigation** (Object/Task/Workflow IA, 5 standard menu icons), **Error Copy** (Shneiderman & Dignity rules), and **Data Visualization** (chart selection matrix + grayscale/color-blind accessibility).
- **Evaluation Mode**: Plan **DECIDE** usability studies, draft realistic goal-oriented user tasks (no leading click steps), write unbiased questionnaires, and score **SUS** (`0–100`, Grade A–F).

---

## Repository Structure

```text
hci-ui-design-skill/
├── .claude-plugin/
│   ├── marketplace.json                 # Claude Code Plugin Marketplace catalog
│   └── plugin.json                      # Claude Code Plugin manifest
├── skills/
│   └── hci-ui-design/
│       ├── SKILL.md                     # Core cross-platform Skill instructions
│       ├── agents/
│       │   └── openai.yaml              # OpenAI Codex UI metadata & policy
│       ├── references/                  # Progressive-disclosure deep references
│       │   ├── 01-cognitive-and-emotional.md
│       │   ├── 02-conceptual-and-process.md
│       │   ├── 03-heuristics-and-rules.md
│       │   ├── 04-visual-forms-nav-dataviz.md
│       │   └── 05-evaluation-and-testing.md
│       └── assets/                      # Reusable audit & SUS templates
│           ├── ui-review-checklist.md
│           └── sus-evaluation-template.md
├── scripts/
│   ├── install.sh                       # macOS / Linux installer (Claude & Codex)
│   └── install.ps1                      # Windows PowerShell installer (Claude & Codex)
├── docs/
│   └── HCI-UI-Design-Guide-CN.md        # Complete Chinese HCI UI Design Guide
├── README.md
├── README.zh-CN.md
└── LICENSE
```

---

## Installation

> Replace `<your-username>` with your GitHub username after publishing this repository.

### Option 1: Universal CLI (`npx skills`) — Works for Claude Code, Codex & more

```bash
npx skills add <your-username>/hci-ui-design-skill
```

### Option 2: Install for Claude Code

**Via Claude Code Plugin Marketplace (recommended):**
```text
/plugin marketplace add <your-username>/hci-ui-design-skill
/plugin install hci-ui-design@hci-ui-design-marketplace
```

**Or via install script / manual copy:**
```bash
git clone https://github.com/<your-username>/hci-ui-design-skill.git
cd hci-ui-design-skill
# macOS / Linux (global: ~/.claude/skills/hci-ui-design)
./scripts/install.sh --target claude --scope global
# Or project-scoped (.claude/skills/hci-ui-design)
./scripts/install.sh --target claude --scope project --project-dir /path/to/your-repo
```

### Option 3: Install for OpenAI Codex

**Via install script (macOS / Linux):**
```bash
git clone https://github.com/<your-username>/hci-ui-design-skill.git
cd hci-ui-design-skill
# Global (~/.codex/skills/hci-ui-design)
./scripts/install.sh --target codex --scope global
# Or project-scoped (.agents/skills/hci-ui-design)
./scripts/install.sh --target codex --scope project --project-dir /path/to/your-repo
```

**Windows (PowerShell) — install for both Claude Code and Codex at once:**
```powershell
git clone https://github.com/<your-username>/hci-ui-design-skill.git
cd hci-ui-design-skill
.\scripts\install.ps1 -Target all -Scope global
```

---

## Example Prompts

- **Design a UI**: *"Use `hci-ui-design` (or `$hci-ui-design` in Codex) to design a responsive checkout form with input masks, logical Tab order, inline validation, and clear closure."*
- **Heuristic Audit**: *"Review `src/pages/Dashboard.tsx` using the HCI heuristic checklist and list Critical/Major usability issues with exact code fixes."*
- **Fix Error Copy & Accessibility**: *"Rewrite all error messages in this flow following Shneiderman's guidelines, and make our analytics bar charts grayscale-accessible."*
- **Plan Usability Testing**: *"Create a DECIDE usability testing protocol with 4 goal-oriented user tasks and a SUS scoring sheet for our mobile banking prototype."*

---

## License

MIT License — see [LICENSE](LICENSE).
