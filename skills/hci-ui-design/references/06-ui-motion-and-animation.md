# UI Motion & 12 Principles of Animation (Parameters & Dev Handoff)

Apply these 12 Disney animation principles adapted specifically for digital UI craft—balancing tactile clarity, spatial orientation, restrained professionalism, and zero visual glitches.

---

## 1. The 12 Animation Principles in UI Design

### 1. Squash & Stretch (Elastic Overshoot)
- **UI Scenarios**: Modal/dialog gently scaling past 100% and settling back; pull-to-refresh snapping back to top with a subtle bounce on release.
- **Parameters & Restraint**: UI must never wobble like a cartoon. Keep overshoot amplitude strictly within **`5%–15%`** and total duration **`200–400ms`**.

### 2. Anticipation (Pre-Action Cue)
- **UI Scenarios**: Swiping a list row left progressively reveals the red delete zone; long-pressing a card slightly lifts it and expands its shadow before drag begins; pressing a button depresses it slightly before triggering navigation.
- **Purpose**: Telegraph what is about to happen before the major state change occurs so transitions never feel abrupt or jarring.

### 3. Staging (Directing Visual Attention)
- **UI Scenarios**: Dimming the backdrop when a modal appears; shared-element transitions from a list card into its detail page (explaining spatial origin); positioning toasts near the user's focal area rather than a distant corner.
- **Purpose**: Guarantee the user knows exactly where to look at every single moment.

### 4. Straight Ahead & Pose-to-Pose (Two Engineering Approaches)
- **Keyframe Animation (Pose-to-Pose)**: Best for deterministic transitions and show/hide states—explicit start/end states allow exact timing control.
- **Spring Physics (Straight Ahead)**: Best for gesture-driven interactions with uncertain velocity/force (dragging, pull-to-refresh, swipe dismissal)—driven by **stiffness** and **damping** so motion responds naturally and interruptibly to user velocity.

### 5. Follow Through & Overlapping Action (Staggered Motion)
- **UI Scenarios**: List cards entering sequentially in a waterfall rhythm; page push where background, title, and action buttons enter with staggered timing.
- **Parameters**: Stagger each item by **`30–70ms`**, and cap the **entire group's total duration at `<= 500ms`** so lists never feel sluggish.

### 6. Slow In & Slow Out (Easing Curves)
- **Linear easing**: Reserve almost exclusively for color or opacity changes.
- **Universal Easing Rule (Covers ~90% of UI Motion)**:
  - **Element Entering**: **`ease-out`** (fast start, smooth deceleration to rest) — feels responsive and settled.
  - **Element Leaving**: **`ease-in`** (accelerates out of view) — feels decisive and unobtrusive.
  - **Element Moving Within Screen**: **`ease-in-out`** (slow start and end, faster middle) — feels natural and balanced.
- **Platform Note**: Apple HIG increasingly prefers **spring animations** over static cubic-bezier curves so motion decays organically to rest and handles mid-flight interruptions smoothly.

### 7. Arcs (Curved Trajectories)
- **UI Scenarios**: Standard buttons and list pushes should stay on crisp straight lines + easing. Introduce subtle curved arcs for **brand transitions**, **FAB expanding into a full screen**, or **dragged objects snapping back home** to convey fluidity and physical weight.

### 8. Secondary Action (Supporting the Primary Feedback)
- **UI Scenarios**: On "Like", the heart turning red is the *primary action*; a subtle icon bounce, rolling counter increment, and restrained mini-particles are *secondary actions*. Sending a chat message pairs bubble entry with input-bar collapse.
- **Restraint**: Secondary motion must reinforce—never overshadow—the primary state change (avoid flashy particles that obscure whether the item is liked).

### 9. Timing (Perceived Speed & Rhythm)

| Duration Range | Perceived Feel | Recommended UI Scenarios |
| --- | --- | --- |
| **`< 100ms`** | Nearly imperceptible / instant | Minimal color swaps, tiny chart/icon toggles |
| **`100–200ms`** | Snappy, decisive | Button hover/press, toggle switches, checkboxes |
| **`200–400ms`** *(Core Sweet Spot)* | Smooth, legible | Modals, drawers/panels expanding, list item enter/exit |
| **`400–700ms`** | Deliberate, cinematic | Full-screen transitions, complex multi-part choreography |
| **`> 700ms`** | Sluggish (feels like waiting) | **Avoid** except for intentional brand splash/launch screens |

### 10. Exaggeration (Clear Tactile Signal)
- **UI Scenarios**: Rapid horizontal shake on wrong password input; card scaling down to **`95%`** on press and rebounding on release.
- **Restraint**: Stay professional and disciplined—amplify critical feedback just enough to be caught at a glance.

### 11. Solid Drawing (Zero-Flaw Execution)
- **Quality Bar**: Zero dropped frames (jank), zero flicker, zero z-index clipping or layer pass-through mid-transition. Every intermediate frame must preserve coherent visual hierarchy and spatial logic—prefer GPU-composited properties (`transform`, `opacity`).

### 12. Appeal (Brand Memorability)
- **UI Scenarios**: A generic spinner is merely a passable loading state; a restrained, purposeful micro-animation built from brand geometry makes the product memorable.

---

## 2. Practical Priority Pyramid (Do Not Cram All 12 Into Every Screen)

Apply principles incrementally by impact:

1. **Foundation (Always Required)**: **Slow In & Slow Out (Easing)** + **Timing**
2. **Clarity & Comprehension**: **Anticipation** + **Staging**
3. **Craft & Polish**: **Follow Through & Overlapping Action (Stagger)**
4. **Selective Accent (Use Only Where Meaningful)**: Squash & Stretch, Spring vs. Keyframe, Arcs, Secondary Action, Exaggeration, Solid Drawing, Appeal

---

## 3. Developer Motion Handoff Standard

Never hand off static mockups alone when specifying UI motion. Always deliver **4 explicit parameters + real-device verification**:

| Handoff Field | Example Specification |
| --- | --- |
| **1. Duration** | `260ms` (or spring physics: natural settle) |
| **2. Easing Curve or Spring Params** | `cubic-bezier(0.22, 1, 0.36, 1)` (ease-out) or `stiffness: 320, damping: 28, mass: 1` |
| **3. Delay / Stagger** | `delay: 0ms`; list items stagger `40ms` each (capped `<= 500ms` total) |
| **4. Start & End Property Values** | `opacity: 0 -> 1`, `transform: translateY(12px) scale(0.96) -> translateY(0) scale(1)` |
| **5. Verification & Accessibility** | Attach reference screen recording, verify on real target devices (no flicker/z-index penetration), and respect `prefers-reduced-motion` (replace spatial motion with subtle opacity fade). |
