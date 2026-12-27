---
name: hci-ui-design
description: >
  Human-Computer Interaction (HCI) UI/UX design, interface review, UI motion/animation parameters,
  and usability evaluation guidelines distilled from a 9-chapter HCI curriculum plus the 12 UI
  Animation Principles (cognition, emotion, conceptual models, heuristics, Gestalt visual layout,
  forms/navigation/data-viz, motion timing/easing/handoff, prototyping, and DECIDE/SUS testing).
  Use when designing or coding web/mobile/desktop UIs, crafting micro-interactions/animations,
  auditing usability, building forms/navigation/charts, or planning usability tests
  (UI界面设计、交互设计规范、微动效与动画参数、可用性评审、表单导航优化、数据可视化与可用性测试).
  Do not use for pure backend architecture, database schema design, or non-interactive CLI scripts.
license: MIT
compatibility: >
  Compatible with Claude Code, OpenAI Codex, and any Agent Skills-compliant coding agent.
  Pure markdown knowledge & workflow skill; no external runtime dependencies required.
metadata:
  version: "1.2.0"
  author: "xujiao77"
  domain: "hci-ui-ux"
  standard: "agentskills-v1"
---

# HCI UI Design & Usability Guidelines

Apply evidence-based Human-Computer Interaction (HCI) principles when **designing**, **implementing**, **auditing**, or **evaluating** user interfaces across Web, Mobile, MiniProgram, Desktop, and multimodal products.

## Operating Modes

Determine which mode matches the user's request, then read ONLY the needed files in `references/` or `assets/` (progressive disclosure):

| User Request | Mode | Read On Demand |
| --- | --- | --- |
| Design a new UI, page, component, or prototype from scratch | **Design Mode** | `references/02-conceptual-and-process.md`, `references/04-visual-forms-nav-dataviz.md`, `references/03-heuristics-and-rules.md` |
| Review / critique an existing UI, mockup, screenshot, or frontend code | **Audit Mode** | `references/03-heuristics-and-rules.md`, `assets/ui-review-checklist.md` |
| Optimize cognitive load, onboarding, error copy, or engagement/gamification | **Cognition & Emotion Mode** | `references/01-cognitive-and-emotional.md` |
| Design or fix forms, inputs, navigation menus, or data visualizations | **Component Craft Mode** | `references/04-visual-forms-nav-dataviz.md` |
| Design or specify UI animations, transitions, micro-interactions, or motion handoff | **Motion & Animation Mode** | `references/06-ui-motion-and-animation.md` |
| Plan usability testing, write user tasks, design questionnaires, or score SUS | **Evaluation Mode** | `references/05-evaluation-and-testing.md`, `assets/sus-evaluation-template.md` |

---

## Core HCI Laws (Always Enforce)

Apply these non-negotiable rules in every UI design or code generation task:

### 1. Bridge Norman's Two Gulfs & Respect Cognitive Limits
- **Minimize Gulf of Execution**: Make possible actions immediately obvious (clear affordances, signifiers, natural mapping, visible labels) so users never guess *how to act*.
- **Minimize Gulf of Evaluation**: Provide immediate, unambiguous feedback after every action (state toggle, toast, progress bar, inline confirmation) so users know *what happened*.
- **Recognition over Recall**: Never force users to memorize codes, prior screen values, or hidden syntax. Display options, recent items, visual cues, and contextual hints inline.
- **Miller's Law (`7 ± 2` chunks)**: Chunk complex data and UI groups into meaningful units (e.g., `(415) 822-9012`, grouped form sections, <= 5–7 primary nav items).
- **Externalize Cognition**: Offload mental arithmetic and memory onto the UI (auto-totals, calendars, comparison tables, saved filters, visual timelines).

### 2. Enforce Nielsen's 10 Heuristics & Shneiderman's 8 Golden Rules
1. **Visibility of system status / Informative feedback**: Show loading, saving, progress, and current location at all times.
2. **Match between system and the real world**: Speak the user's domain language in natural logical order; avoid engineering jargon.
3. **User control and freedom / Easy reversal**: Always provide clear "emergency exits" (Cancel, Back, Undo/Redo, Reset) and never trap users in multi-step flows.
4. **Consistency and standards**: Keep terminology, button hierarchy, spacing, color semantics, and platform conventions (Apple HIG / Material Design) identical across screens.
5. **Error prevention first**: Prevent mistakes via constraints, smart defaults, input masks, disabled invalid states, and confirmation dialogs for destructive actions.
6. **Design dialogs to yield closure**: Group multi-step sequences with a clear start, progress indicator, and definitive completion state.
7. **Flexibility and efficiency**: Keep primary paths obvious for novices while offering accelerators (keyboard shortcuts, quick-pick presets, search, bulk actions) for experts.
8. **Aesthetic and minimalist design**: Remove every element that competes with primary task signals. Users form a first impression in **0.05 seconds**.
9. **Constructive error messages**: Never blame the user ("When a user makes a mistake, it is a design flaw, not a user flaw"). Avoid `FATAL`, `INVALID`, `BAD`, ALL-CAPS, or raw error codes; state *what happened* plainly and *how to fix it* with recovery links.
10. **Contextual help**: Provide inline helper text, tooltips, or searchable task-focused steps where needed.

### 3. Visual Hierarchy & Gestalt Structure
- **5 Visual Principles**: Establish **Scale** (size = importance), **Visual Hierarchy** (size, weight, color, position guide reading order), **Balance** (symmetrical for calm/formal; asymmetrical for dynamic/modern), **Contrast** (high readability & CTA prominence, WCAG-compliant), and **Gestalt Grouping**.
- **Gestalt Rules**:
  - **Proximity** beats color/shape for grouping — keep labels tightly bound to their own fields and separate unrelated groups with generous whitespace.
  - **Common Region**: Use subtle cards, borders, or backgrounds to eliminate spacing ambiguity (bordered groups outperform pure color contrast in scan speed).
  - **Similarity / Continuity / Figure-Ground / Common Fate / Closure / Symmetry**: Give same-role actions identical styling; align multi-step flows linearly; dim backdrops behind modals; animate related elements together.

### 4. Forms, Navigation & Data Visualization Guardrails
- **Forms**:
  - Never rely on disappearing native placeholders as the sole field label — use persistent visible labels (or floating labels).
  - Use **input masks** (`(___) ___-____`, `____-____-____-____`, `mm/dd/yyyy`) and autofill/appropriate mobile keyboards (`tel`, `email`, `numeric`) to reduce user effort.
  - Validate early with clear inline helper text and specific error states; preserve user input on error so users never re-enter a whole form.
  - Maintain logical keyboard **Tab order** (consistent across-first or down-first per group) and comfortable mobile touch targets (at least 44×44 pt / 48×48 dp).
- **Navigation**:
  - Pick the right IA model: **Object-oriented** (independent modules), **Task-oriented** (grouped by user tasks), or **Workflow-based** (linear step-by-step sequence).
  - Use standard menu icons accurately: **Hamburger** (`≡`) for hidden nav drawer, **Döner** (tapering bars) for filters, **Bento** (3×3 grid) for app/grid switcher, **Kebab** (`⋮`) or **Meatballs** (`⋯`) for secondary overflow actions.
  - Pair icons with text labels (or hover tooltips on desktop toolbars) to prevent ambiguity; include breadcrumbs for deep web hierarchies.
- **Data Visualization**:
  - Match chart type to analytical intent: **Comparison** (Column/Bar/Line/Table), **Composition** (Donut/Pie/Area/Stacked), **Distribution** (Histogram/Box/Scatter), **Relationship** (Bubble/Heatmap).
  - Sort categorical bars meaningfully, include axis units and direct data labels, avoid rotated X-axis text and rainbow color clutter (prefer single-hue shades + 1 accent).
  - **Accessibility (Non-negotiable)**: Never encode series by color alone — pair with patterns/textures, distinct markers, or direct labels so grayscale/color-blind users read it effortlessly.

### 5. Emotional & Ethical Boundaries
- Design across **Norman's 3 Emotional Levels**: **Visceral** (instant visual craft), **Behavioral** (effortless, reliable interaction), and **Reflective** (lasting trust, pride, and value).
- Use **PET (Persuasion, Emotion, Trust)** and **Gamification** (points, progress, badges, challenges) ethically to support genuine user goals.
- **Zero Dark Patterns**: Reject manipulative nudges, disguised ads, hidden opt-outs, confirm-shaming, or patronizing/cutesy gimmicks ("Clippy" anti-pattern).

### 6. UI Motion & 12 Animation Principles Guardrails
- **Timing Rhythm**: `<100ms` (instant color/chart swap) | `100–200ms` (button hover, switches, checkboxes) | **`200–400ms` core range** (modals, drawers, list enter/exit) | `400–700ms` (full-screen transitions) | `>700ms` avoid except brand splash.
- **Easing Rules**: Linear for color/opacity only. **Enter = `ease-out`** (fast to smooth stop), **Exit = `ease-in`** (accelerate out), **In-screen move = `ease-in-out`**. Prefer **spring physics** (stiffness & damping) for gesture-driven/interruptible motion (drag, pull-to-refresh, swipe); use **keyframes** for deterministic state transitions.
- **Restraint & Key Parameters**: Overshoot/bounce strictly **`5%–15%`** within `200–400ms`; press scale down to **`95%`**; staggered list items **`30–70ms`** apart with total group duration **`<= 500ms`**; zero flicker, dropped frames, or z-index pass-through (Solid Drawing).
- **Priority Pyramid**: Start with *Easing + Timing* -> *Anticipation + Staging* (dimmed backdrop, shared-element origin, focal-area toast) -> *Stagger/Overlap* -> apply remaining principles (Arcs, Secondary Action, Exaggeration, Appeal) only where purposeful.
- **Developer Motion Handoff**: Always specify **Duration**, **Easing curve or Spring params**, **Delay/Stagger**, and **Start/End property values** (plus real-device check & `prefers-reduced-motion` fallback).

### 7. Ten Pragmatic UI Decluttering & Stability Rules (Always Enforce)
*Core principle: Cut clutter, write clearly, reserve layout space, and follow mature conventions.*
1. **Cut decorative list borders**: Delete purely decorative colored left borders on list items/cards with no functional meaning.
2. **Cut redundant copy**: Delete helper text that merely repeats the field label or button name.
3. **No nested modals**: Never open a modal inside another modal—use inline steps, drawers, or route transitions instead.
4. **Action-specific button copy**: Avoid vague `"Submit"` / `"Confirm"`; write plain-language verb+object labels (e.g., `"Save Changes"`, `"Delete Project"`).
5. **Focus the screen**: Remove modules and widgets unrelated to the user's current task.
6. **Signal exceptions only**: Reserve vivid colored tags/badges strictly for abnormal or actionable states; keep normal states visually quiet.
7. **Reserve image space upfront**: Give images explicit dimensions/`aspect-ratio` so loading never causes layout shifts or button jumping.
8. **Full-row hit targets**: When a list row has only one primary action, make the entire row clickable/tappable.
9. **Benchmark mature products**: Follow proven layout and interaction conventions of established apps rather than inventing unfamiliar controls.
10. **One layout-matched skeleton per page**: Use a single unified skeleton screen whose geometry mirrors the loaded content to prevent loading jumps.

---

## Workflow Execution

### When Designing / Coding a UI (Design Mode)
1. **Frame Problem & Conceptual Model first** (before layout/widgets):
   - Identify primary/secondary users, core tasks, context/device, usability goals (Learnability / Efficiency / Effectiveness / Safety / Memorability / Satisfaction), and interface metaphor.
2. **Structure Information & Navigation**:
   - Choose navigation architecture, organize into `7 ± 2` chunks, and define clear user flows + HTA sub-steps for complex tasks.
3. **Craft Visual & Component Details**:
   - Apply scale, visual hierarchy, Gestalt proximity/common region, accessible contrast, form masks/validation, and responsive layout.
4. **Cover All Interactive States**:
   - Explicitly design/implement: Default, Hover/Focus (keyboard visible), Active, Loading, Empty, Success (closure), and Error (human, actionable, recoverable).
5. **Self-Verify** against the top 10 heuristics before presenting output.

### When Reviewing / Auditing a UI (Audit Mode)
1. Read `assets/ui-review-checklist.md` and `references/03-heuristics-and-rules.md`.
2. Inspect layout, flows, copy, states, forms, navigation, charts, and accessibility systematically.
3. Report findings structured by **Severity** (`Critical` / `Major` / `Minor` / `Enhancement`), citing:
   - **Location / Element**
   - **Violated HCI Principle / Heuristic** (e.g., *Nielsen H5: Error Prevention*, *Gestalt Proximity*, *Gulf of Evaluation*)
   - **User Impact** (cognitive load, error risk, emotional friction)
   - **Concrete Fix** (exact UI change, copy rewrite, or code patch)

### When Planning Usability Evaluation (Evaluation Mode)
1. Read `references/05-evaluation-and-testing.md` and `assets/sus-evaluation-template.md`.
2. Structure the plan using the **DECIDE** framework (Determine goals -> Explore questions -> Choose methods -> Identify practical issues -> Decide ethical issues -> Evaluate/analyze data).
3. Write **scenario + goal + finish-condition** user tasks (never step-by-step UI click instructions).
4. Include measurable usability goals (Speed, Accuracy, Overall Success, Satisfaction) and standardized instruments (e.g., **SUS** with scoring formula and A–F benchmark grading).

---

## Reference Library

Load these files selectively as needed:
- `references/01-cognitive-and-emotional.md` — Usability/UX goals, Attention/Perception/Memory, Miller's Law, 4 Cognitive Paradigms, Norman's 7 Stages & Gulfs, Expressive UI, Shneiderman's Error Copy rules, PET, Gamification, Dark Patterns, Anthropomorphism, Norman's 3 Emotional Levels.
- `references/02-conceptual-and-process.md` — Double Diamond, Problem vs Design Space, Conceptual Models (Design/User/System Image), Interface Metaphors, 4 Interaction Types, Interface Types (CLI/GUI/WIMP/Web/Mobile/NUI), People-Centered Design, Requirements, Personas, Scenarios, Use Cases, HTA, Prototyping Fidelity & Wireframing.
- `references/03-heuristics-and-rules.md` — Design Rule Taxonomy (Authority vs Generality), Dix's 3×5 Usability Principles, Nielsen's 10 Usability Heuristics, Shneiderman's 8 Golden Rules.
- `references/04-visual-forms-nav-dataviz.md` — 5 Visual Design Principles, 8 Gestalt Principles, Form & Input Design (Masks, Labels, Validation, Tab Order, Mobile), Navigation Models & 5 Menu Icons, Data Visualization Chart Selection & Accessibility, and 10 Pragmatic UI Decluttering & Layout Stability Rules.
- `references/05-evaluation-and-testing.md` — DECIDE Framework, Controlled/Natural/Expert Evaluation Types, Questionnaire Dos & Don'ts, SUS/PSSUQ/SUMI Comparison & Scoring, Usability Testing vs Experiments, Between/Within/Counterbalanced Design.
- `references/06-ui-motion-and-animation.md` — 12 Animation Principles for UI Design, Exact Timing & Easing Parameters, Spring vs. Keyframe Rules, Priority Pyramid, and Developer Motion Handoff Spec.
- `assets/ui-review-checklist.md` — Structured HCI UI Design & Heuristic Audit Checklist.
- `assets/sus-evaluation-template.md` — Ready-to-use Usability Testing Protocol & SUS Scoring Template.
