# Visual Design, Forms, Navigation & Data Visualization (HCI Ch. 8)

> Users form their initial aesthetic and trust impression of an interface in **0.05 seconds**. Visual design is not mere decoration—it creates clarity, directs attention, and lowers cognitive load.

---

## 1. Five Core Visual Design Principles

1. **Scale**: Use relative size to signal importance—larger elements grab attention first and mark primary content/CTAs; smaller elements recede as secondary metadata.
2. **Visual Hierarchy**: Combine **size, font weight, color, contrast, and spatial placement** so the user's eye naturally lands on the primary message and action first without hunting.
3. **Balance**: Distribute visual weight evenly so screens feel stable, never lopsided:
   - *Symmetrical balance*: Calm, orderly, formal, trustworthy (dashboards, forms, enterprise apps).
   - *Asymmetrical balance*: Dynamic, energetic, modern (editorial, brand/marketing, creative showcases).
4. **Contrast**: Apply strong differences in color, luminance, size, weight, or shape to highlight CTAs and guarantee legible text—strictly meet accessibility contrast standards for low-vision users (WCAG AA: >= 4.5:1 normal text, >= 3:1 large text/UI components).
5. **Gestalt Principles**: Leverage innate human perceptual grouping (below).

---

## 2. Eight Gestalt Principles for UI Layout

| Principle | Perceptual Mechanism | Practical UI Application |
| --- | --- | --- |
| **Proximity** *(strongest grouping cue — overrides color & shape)* | Elements placed close together are perceived as related. | Keep field labels closer to their own input than to adjacent fields; separate logical form sections (e.g., Account Info vs. Payment Details) with clear spacing gaps. |
| **Common Region** | Elements inside a shared visible boundary, card, or tinted background form a cohesive group regardless of internal spacing. | Use cards, panels, nav bars, and bordered table sections to eliminate spacing ambiguity and clarify hierarchy. |
| **Similarity** | Elements sharing shape, color, size, or typography are perceived as having the same role/function. | Give all primary buttons one consistent style, all links one recognizable treatment, and all status badges coherent semantics. |
| **Continuity** | The eye prefers following smooth aligned paths or curves. | Align multi-step checkout indicators, timelines, breadcrumbs, and carousels along a clean horizontal or vertical axis. |
| **Closure** | Minds mentally fill small gaps to see complete shapes. | Craft clean, minimalist icons and sleek borderless progress arcs without visual clutter while preserving instant recognition. |
| **Figure-Ground** | Users separate foreground focal content (*figure*) from background context (*ground*). | Dim/blur backdrops behind modal dialogs, elevate popovers/drawers with subtle shadows, and maintain crisp contrast behind text. |
| **Common Fate** | Elements that move or transition together are perceived as belonging to one group. | Slide carousel cards in sync, expand accordion/dropdown items together, and animate linked list items coherently. |
| **Symmetry** | Elements evenly balanced around a central axis communicate order and stability. | Evenly distribute bottom tab bar icons, center clean authentication forms, and align multi-column grids consistently. |

---

## 3. User Input Methods & Form Design Rules

### Choosing the Right Input Control
- **Text fields**: Freeform text, email, search.
- **Radio buttons**: Mutually exclusive choice with few visible options (2–5) — prefer over dropdowns when space permits (recognition > recall).
- **Checkboxes**: Multi-select or explicit opt-in consent.
- **Toggles / Switches**: Immediate binary on/off state changes (settings).
- **Sliders**: Continuous or approximate range selection (price range, volume).
- **Dropdowns / Selects**: Longer single-choice lists (consider searchable comboboxes for >10 items).
- **Date pickers / File uploads**: Specialized inputs with clear format cues and progress/preview states.

### Form Craft Checklist
1. **Persistent, Clear Labels**:
   - Avoid using disappearing native `placeholder` text as the sole label (causes memory loss while typing). Use top-aligned persistent labels or accessible **floating labels** that remain visible once focused/filled.
2. **Minimize Effort with Autofill & Input Masks**:
   - Enable browser/OS autofill (`autocomplete` attributes).
   - Apply **Input Masks** to take formatting burden off users:
     - Phone: `(___) ___-____`
     - Credit Card: `____-____-____-____`
     - Date: `mm/dd/yyyy` (or ISO `YYYY-MM-DD`)
     - Serial / IDs: auto-inserted hyphens/chunks.
3. **Inline Validation & Constructive Error States**:
   - Validate at the right moment (on blur or smart inline after correction—avoid screaming red errors on the first keystroke).
   - Provide helper text upfront for strict rules (e.g., password requirements) and plain-language inline error messages paired with icon + border color (never color alone).
4. **Logical Grouping & Keyboard Tab Order**:
   - Group related fields with Proximity / Common Region.
   - Ensure DOM order matches visual **Tab order** cleanly (**Across-First** for multi-column rows or **Down-First** per logical column/groupBox; never erratic focus jumping).
5. **Mobile Ergonomics**:
   - Match virtual keyboard to data type (`type="email"`, `inputmode="numeric"`, `type="tel"`).
   - Size touch targets generously (>= 44×44 pt iOS / 48×48 dp Android) with spacing to prevent fat-finger taps.

---

## 4. Navigation Design & Standard Menu Icons

### Three Navigation Architecture Models
- **Object-Oriented Navigation**: Treats each product entity/module as an independent top-level unit (e.g., CRM with *Contacts*, *Deals*, *Companies*, *Reports*).
- **Task-Oriented Navigation**: Groups features around frequent user jobs/goals (e.g., *Create Invoice*, *Track Expenses*, *Pay Taxes*).
- **Workflow-Based Navigation**: Enforces a linear, predetermined step-by-step path (e.g., checkout wizard, onboarding flow, booking sequence).

### Navigation Best Practices
- Combine primary navigation (nav bar / bottom tabs / sidebar), contextual menus, tabs, and **breadcrumbs** (for deep web trees).
- Keep navigation structure and placement **consistent across screens and devices**.
- Keep primary navigation compact (ideally 3–7 items per Miller's Law).

### Standard Menu Icon Semantics ("Know Your Menu")
Use each icon strictly for its recognized convention:

| Icon Name | Visual Form | Standard Role & Placement |
| --- | --- | --- |
| **Hamburger Menu** | Three equal horizontal bars (`≡`) | Collapses/hides many navigation links into a drawer (top-left/top-right on compact viewports). |
| **Döner Menu** | Three centered tapering horizontal bars | Represents **Filters** / sort criteria. |
| **Bento Menu** | 3×3 square grid (`:::`) | Opens **grid-view dashboard** or multi-app switcher. |
| **Kebab Menu** | Three vertical dots (`⋮`) | Opens additional contextual actions or settings (often top-right or top-left of cards/headers). |
| **Meatballs Menu** | Three horizontal dots (`⋯`) | Opens additional overflow actions (usually upper-right corner or inline row actions). |

---

## 5. Data Visualization in Interfaces

### Chart Selection Matrix ("What are you trying to show?")
| Analytical Intent | Sub-Case | Recommended Chart Types |
| --- | --- | --- |
| **Comparison** | Among categories | Column Chart, Grouped Column, Horizontal Bar Chart |
| **Comparison** | Over time | Line Chart, Overlay Multi-Line Chart |
| **Comparison** | Exact lookup values | Structured Data Table |
| **Composition** | Among categories | Donut Chart, Pie Chart (limit to <= 5 slices) |
| **Composition** | Over time | Area Chart |
| **Composition** | Two dimensions | Stacked Column, 100% Stacked Bar/Percent |
| **Distribution** | Spread / frequency / correlation | Box Plot, Column Histogram, Scatter Plot |
| **Relationship** | Multi-variable / matrix intensity | Bubble Chart, Heat Map |

### Data Visualization Best Practices
1. **Eliminate Chartjunk**: Remove unnecessary trendlines on unordered categories, heavy gridlines, duplicate embedded tables, and decorative borders. Sort categorical bars meaningfully (e.g., descending).
2. **Restrained Color Palette**: Avoid rainbow multi-color bars that distract from data; use **monochromatic / single-hue shades** (or neutral gray + 1 semantic accent color to highlight the key insight).
3. **Explicit Labels & Units**: Always include clear axis titles, units (e.g., `Revenue (USD)`, `Monthly Sales (2024)`), and direct value labels (`$200K`) so users never squint or guess.
4. **No Rotated Text or Overcrowding**: Keep X-axis labels horizontal (switch to a horizontal bar chart if category labels are long); avoid stacking too many shapes, series, and noisy annotations in one chart.
5. **Accessible Beyond Color (Grayscale Test)**: Never distinguish chart series by color shade alone—check in grayscale and pair colors with **patterns/hatching/textures**, distinct point shapes, and direct data labels so color-blind users perceive every series accurately.

---

## 6. Ten Pragmatic UI Decluttering & Layout Stability Rules

> **Core Philosophy**: *Cut clutter, write clearly, reserve layout space, and benchmark mature products* (**删冗余、写清楚、留空间、对标成熟产品**) — keep interfaces focused, predictable, and effortless to operate.

1. **Remove Purely Decorative Left Color Borders on Lists/Cards**: Strip out colored accent bars along list edges that encode no real status or grouping—non-functional visual ornaments add noise and clutter.
2. **Delete Redundant Helper Copy**: Never add subtitle/caption text that merely repeats the field label or button name. If a label or button already explains its purpose, extra explanation only wastes space and slows scanning.
3. **Never Nest Modals Inside Modals**: Opening a second modal on top of an existing modal disorients users and breaks spatial mental models. Replace nested dialogs with inline confirmation states, multi-step flows inside one dialog, drawers, or dedicated pages.
4. **Use Concrete, Outcome-Driven Action Copy**: Speak plain human language—replace vague `"Submit"` / `"Confirm"` buttons with specific **verb + object** labels (e.g., `"Save Changes"`, `"Delete Project"`, `"Publish Post"`) so users know the exact result before clicking.
5. **Cut Modules Unrelated to the Current Task**: Audit the entire screen and remove secondary widgets, banners, or tangential info that distract from the user's primary workflow.
6. **Reserve Prominent Colored Badges Strictly for Abnormal / Actionable States**: Do not decorate healthy/normal items with bright pills or highlight colors. Keep normal states visually quiet so genuine warnings, errors, or pending actions immediately stand out.
7. **Reserve Image & Media Space Upfront (Zero Layout Shift)**: Always define explicit container dimensions or `aspect-ratio` for images and async media so loading never pushes buttons or text around (preventing CLS and accidental mis-taps).
8. **Make the Entire Row Clickable for Single-Action Lists**: When each list row has only one primary action (e.g., opening a detail view or selecting an item), bind the tap/click target to the whole row rather than a tiny trailing icon or text link.
9. **Benchmark Mature Apps Before Inventing Patterns**: Check how widely adopted, proven products lay out and handle the same feature—reuse familiar interaction conventions instead of inventing novel patterns users must relearn.
10. **Use One Unified Skeleton Screen Matching Final Layout**: Keep a single consistent skeleton loading structure per page whose block geometry mirrors the loaded content—eliminating jarring visual jumps between loading and loaded states.
