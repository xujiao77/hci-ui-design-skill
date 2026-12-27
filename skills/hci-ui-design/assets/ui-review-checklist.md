# HCI UI Design & Heuristic Audit Checklist

Use this checklist to audit any Web, Mobile, MiniProgram, or Desktop interface before release or during design/code reviews.

## Severity Scale
- **Critical (P0)**: Blocks task completion, causes data loss, creates severe accessibility failure, or triggers high user frustration.
- **Major (P1)**: Significant friction, confusion, high error rate, or strong violation of user mental models.
- **Minor (P2)**: Small inconsistency, minor visual clutter, or suboptimal phrasing that slows scanning slightly.
- **Enhancement (P3)**: Polish opportunity for emotional delight, efficiency accelerators, or stronger visual hierarchy.

---

## Section 1: Cognitive Load & Norman's Gulfs
- [ ] **Gulf of Execution**: Primary actions are visually obvious (clear affordances, signifiers, natural mapping); users never guess what is clickable or what comes next.
- [ ] **Gulf of Evaluation**: Every action produces immediate, unmistakable feedback (hover/active state, loading indicator, state toggle, toast/banner).
- [ ] **Recognition over Recall**: Options, context, selected filters, and instructions stay visible; users never memorize values across screens.
- [ ] **Miller's Law (`7 ± 2`)**: Navigation items, card metrics, and data fields are chunked into meaningful groups of ~3–7 items.
- [ ] **Externalized Cognition**: Totals, formatting, date pickers, search history, and visual summaries offload mental calculation and memory.

## Section 2: Nielsen's 10 Heuristics & Shneiderman's 8 Golden Rules
- [ ] **H1 Visibility of Status**: Current step, page location, loading/saving state, and progress bars are always visible.
- [ ] **H2 Real-World Match**: Copy speaks the user's domain language in logical order—zero raw engineering jargon or internal IDs.
- [ ] **H3 Control & Freedom / Reversal**: Clear Cancel, Back, Close, Undo/Redo exits exist without trapping users.
- [ ] **H4 Consistency & Standards**: Terminology, button hierarchy, icon semantics, spacing, and platform patterns (HIG / Material) are uniform everywhere.
- [ ] **H5 Error Prevention**: Destructive actions require confirmation; invalid states are constrained upfront; smart defaults and masks prevent slips.
- [ ] **H6 Closure**: Multi-step flows clearly signal start, progress, and definitive completion.
- [ ] **H7 Efficiency & Flexibility**: Novices have a guided default path while repeat users get shortcuts, presets, or quick actions.
- [ ] **H8 Minimalist Aesthetics**: No irrelevant info, decorative noise, or competing visual accents; instant 0.05s clarity.
- [ ] **H9 Constructive Error Recovery**: Plain-language inline errors state *what happened* + *how to fix* without blaming (`FATAL`/`INVALID`/ALL-CAPS forbidden) and preserve valid input.
- [ ] **H10 Contextual Help**: Brief, task-oriented hints/tooltips appear where complexity warrants them.

## Section 3: Visual Design & Gestalt Grouping
- [ ] **Scale & Visual Hierarchy**: One clear primary focus per viewport; heading/body/caption tiers are unmistakably distinct.
- [ ] **Balance & Whitespace**: Balanced layout; whitespace separates unrelated groups without fragmenting related items.
- [ ] **Contrast & Readability**: Text contrast >= 4.5:1 (normal) / >= 3:1 (large/UI controls); readable font sizes across breakpoints.
- [ ] **Proximity & Common Region**: Field labels sit tightly above/beside their own inputs; cards/borders cleanly enclose cohesive groups.
- [ ] **Figure-Ground & Similarity**: Modals dim backdrops cleanly; identical interactive roles share identical styling.

## Section 4: Forms, Navigation & Data Visualization
- [ ] **Forms — Labels & Masks**: Persistent visible (or floating) labels—never disappearing placeholder-only labels; input masks for phone/card/date; autofill & proper mobile keyboards enabled.
- [ ] **Forms — Tab Order & Touch Targets**: Logical keyboard Tab order (Across-First or Down-First); touch targets >= 44×44 pt / 48×48 dp.
- [ ] **Navigation — IA & Icon Semantics**: Clear Object/Task/Workflow IA; breadcrumbs on deep web pages; accurate use of Hamburger (`≡`), Döner (filter), Bento (grid), Kebab (`⋮`), and Meatballs (`⋯`); icons paired with labels or tooltips.
- [ ] **Data Viz — Chart & Accessibility**: Chart matches analytical goal; bars sorted; units & direct labels present; no rotated X-axis text or rainbow clutter; passes **grayscale / color-blind check** via textures, markers, or direct labels.

## Section 5: Emotional & Ethical Integrity
- [ ] **Visceral / Behavioral / Reflective**: Polished first impression, effortless flow, and trustworthy tone.
- [ ] **Zero Dark Patterns**: No deceptive urgency, hidden opt-outs, confirm-shaming, or intrusive/patronizing gimmicks.

## Section 6: UI Motion, Micro-Interactions & Dev Handoff
- [ ] **Timing & Easing**: Controls respond in `100–200ms`, panels/modals in `200–400ms`, never sluggish `> 700ms`; Enter=`ease-out`, Exit=`ease-in`, Move=`ease-in-out` (or natural spring physics for gestures).
- [ ] **Anticipation & Staging**: Pre-action cues (button press `95%`, long-press lift, swipe reveal), dimmed modal backdrop, shared-element origin clarity, and focal-area toasts.
- [ ] **Restrained Stagger & Overshoot**: Elastic overshoot stays within `5%–15%`; staggered list items offset by `30–70ms` and finish in `<= 500ms` total; secondary actions never overshadow primary feedback.
- [ ] **Solid Drawing & Handoff**: Zero dropped frames, flicker, or layer pass-through; spec defines Duration, Easing/Spring params, Delay, and Start/End values (plus `prefers-reduced-motion` support).

## Section 7: Pragmatic Decluttering, Stability & Ergonomics (10-Point Polish)
- [ ] **No Decorative Left Borders**: Purely ornamental colored left borders on list items/cards removed.
- [ ] **No Redundant Copy**: Explanatory text that repeats field labels or button names removed.
- [ ] **No Nested Modals**: Zero modal-inside-modal flows.
- [ ] **Outcome-Clear Buttons**: Plain-language verb+object labels (e.g., `"Save Changes"`, `"Delete Project"`) instead of vague `"Submit"` / `"Confirm"`.
- [ ] **Task-Focused Page**: Modules/widgets unrelated to the current workflow removed.
- [ ] **Exception-Only Highlights**: Prominent colored badges reserved strictly for abnormal/actionable states; normal states stay quiet.
- [ ] **Zero Image Layout Shift**: Explicit space/`aspect-ratio` reserved for images so buttons never jump while loading.
- [ ] **Full-Row Click Target**: Single-action list rows are clickable across the entire row.
- [ ] **Mature Product Patterns**: Layout and interaction align with established app conventions instead of unfamiliar invented patterns.
- [ ] **Layout-Matched Skeleton**: One unified skeleton screen per page matching final loaded content structure.

---

## Audit Findings Table Template

| ID | Severity | Location / Screen | Violated HCI Principle | Issue & User Impact | Recommended Fix |
| --- | --- | --- | --- | --- | --- |
| 1 | Critical | e.g. Checkout Form | Nielsen H9 / Shneiderman Error Copy | Generic "INVALID INPUT (ERR_402)" clears all fields on submit | Show inline message next to card field; preserve entered values |
