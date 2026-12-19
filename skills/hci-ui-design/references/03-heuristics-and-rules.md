# Design Rules, Usability Principles & Heuristics (HCI Ch. 6)

## 1. Taxonomy of Design Rules (Authority vs. Generality)

Design rules sit along two axes: **Generality** (broad applicability vs. specific context) and **Authority** (advisory vs. mandatory):

| Rule Type | Generality | Authority | Examples |
| --- | --- | --- | --- |
| **Principles** | Highest | Low (guiding) | Dix's Usability Principles, Norman's Design Principles |
| **Golden Rules & Heuristics** | High | Medium | Nielsen's 10 Heuristics, Shneiderman's 8 Golden Rules |
| **Design Patterns** | Medium | Medium | Multi-level Undo, Autosave, Wizard, Master-Detail |
| **Style Guides / Guidelines** | Low (platform-specific) | High | Apple HIG (e.g., min font 11pt iOS/iPadOS, 10pt macOS, 23pt tvOS, 12pt watchOS/visionOS), Google Material Design |
| **Standards** | Medium | Highest (strict) | ISO 9241-210:2019 (Ergonomics of human-system interaction), WCAG, exact brand tokens |

---

## 2. Dix et al. Usability Principles (3 Pillars × 14 Sub-Principles)

### Pillar A: Learnability (Support learning across all user levels)
1. **Predictability**: Users can anticipate the effect of an action from past interaction (e.g., closing an edited document always prompts to save).
2. **Synthesizability**: Users can assess how past operations changed the current state (e.g., document version history, live change log).
3. **Familiarity**: Interface leverages users' existing real-world or cross-app knowledge (e.g., trash icon for delete, standard media symbols).
4. **Generalizability**: Skills learned in one area transfer smoothly to similar areas (e.g., drawing a circle teaches how to draw an oval).
5. **Consistency**: Similar operations look, behave, and are labeled identically across the entire product.

### Pillar B: Flexibility (Support multiple ways to accomplish tasks)
1. **Dialogue Initiative**: Empower users—not rigid modal traps—to drive the flow (allow cancelling, skipping, or switching tasks anytime).
2. **Multithreading**: Support concurrent tasks without mutual interference (e.g., multi-tab browsing, background upload while editing).
3. **Task Migratability**: Allow seamless handoff between automated system execution and manual user control (e.g., auto-sorting email rules + manual drag override).
4. **Substitutivity**: Accept equivalent input/output representations (e.g., keyboard shortcuts *and* toolbar buttons; typing a hex code *or* using a color picker).
5. **Customizability**: Let users adapt the workspace to their workflow (e.g., dashboard widget layout, density, theme, saved filters).

### Pillar C: Robustness (Support successful completion and recovery)
1. **Observability**: Internal system state is inspectable from the UI (e.g., download progress bar, sync status badge, form dirty indicator).
2. **Recoverability**: Users can easily reach a safe prior state after mistakes (e.g., Undo/Redo, Trash restore, draft recovery).
3. **Responsiveness**: Interface acknowledges every user input immediately with low perceived latency (hover/active states, skeleton loaders, optimistic UI).
4. **Task Conformance**: System supports all tasks users actually need in the way they naturally expect—users never have to "bend around" the software.

---

## 3. Nielsen's 10 Usability Heuristics (Primary Audit Standard)

Use these IDs (`H1`–`H10`) when conducting structured UI heuristic evaluations:

1. **H1 — Visibility of system status**: Keep users continuously informed of what is happening via timely, appropriate feedback (active nav state, progress indicators, validation ticks, toast confirmations).
2. **H2 — Match between system and the real world**: Use familiar domain vocabulary, real-world conventions, and natural logical ordering rather than internal database/system terms.
3. **H3 — User control and freedom**: Provide clearly marked "emergency exits" (Cancel, Close, Back, Undo, Redo) so accidental clicks never trap users in extended dialogues.
4. **H4 — Consistency and standards**: Never make users wonder whether different words, icons, colors, or layouts mean the same thing. Respect both internal consistency and OS/platform conventions.
5. **H5 — Error prevention**: Better than good error messages is preventing errors upfront—eliminate error-prone conditions, apply input constraints/masks, disable invalid submits when appropriate, and confirm irreversible destructive actions.
6. **H6 — Recognition rather than recall**: Make objects, actions, options, and current context visible. Never force users to remember IDs, instructions, or prior screen inputs across views.
7. **H7 — Flexibility and efficiency of use**: Keep the default path simple for novices while offering accelerators (keyboard shortcuts, command palettes, templates, quick-pick presets, recent items) for frequent/expert users.
8. **H8 — Aesthetic and minimalist design**: Exclude irrelevant or rarely needed information. Every extra element competes with essential content and reduces relative visibility.
9. **H9 — Help users recognize, diagnose, and recover from errors**: Express errors in plain language (no raw codes), identify the exact problem inline, and suggest a concrete next action to recover.
10. **H10 — Help and documentation**: When help is needed, make it easy to search, focused on concrete user tasks, step-by-step, and concise (tooltips, inline hints, searchable docs).

---

## 4. Shneiderman's 8 Golden Rules of Interface Design

1. **Strive for consistency**: Uniform action sequences, terminology, menus, colors, layout, and capitalization.
2. **Enable frequent users to use shortcuts**: Abbreviations, hotkeys, macros, and direct jumps reduce interaction steps as expertise grows.
3. **Offer informative feedback**: Every user action deserves proportional feedback—subtle for minor frequent actions, prominent for major/infrequent ones.
4. **Design dialogs to yield closure**: Structure multi-step sequences with a clear beginning, middle, and unmistakable end (e.g., checkout receipt + order number) so users feel relief and can clear working memory.
5. **Offer error prevention and simple error-handling**: Design forms and actions so severe errors cannot be made; if an error occurs, detect it early and offer simple, constructive recovery without losing valid input.
6. **Permit easy reversal of actions**: Support undo/reversal at single-action, entry, and task-group levels to reduce anxiety and encourage safe exploration.
7. **Support internal locus of control**: Make users feel they are the initiators of actions rather than passive responders to surprising system behavior, tedious sequences, or missing information.
8. **Reduce short-term memory load**: Keep displays simple, consolidate multi-page data, avoid forcing users to carry information across screens, and minimize code/abbreviation memorization.
