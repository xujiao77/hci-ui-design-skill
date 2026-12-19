# Cognitive & Emotional Interaction Guidelines (HCI Ch. 1–2)

## 1. Usability Goals vs. User Experience (UX) Goals

### Six Measurable Usability Dimensions
Every interactive system should set explicit, quantifiable targets across these six dimensions (weighted by user expertise: **novices** prioritize *Learnability*, **infrequent users** prioritize *Memorability*, **experts** prioritize *Efficiency*):

| Dimension | Core Question | Example Measurable Target |
| --- | --- | --- |
| **Effectiveness** | How well does it help users achieve their goal? | >= 90% of users complete the primary task successfully. |
| **Efficiency** | Once learned, how fast is it to use? | Users complete registration in <= 3 minutes. |
| **Safety / Error Tolerance** | Are errors rare, prevented, and recoverable? | Users catch and correct invalid input before submission; confirmations guard destructive actions. |
| **Learnability** | How easy is it for first-time users? | First-time users complete the core flow without assistance. |
| **Memorability** | How easily do returning users resume? | Returning users complete the flow without relearning steps. |
| **Satisfaction** | Is it pleasant and reassuring to use? | Mean satisfaction rating >= 4 / 5. |

### UX Goals (Evoked by Design Features)
- **Desirable**: Satisfying, enjoyable, engaging, pleasurable, helpful, motivating, rewarding, supporting creativity, emotionally fulfilling, experiencing flow.
- **Undesirable (Avoid strictly)**: Boring, frustrating, annoying, unpleasant, childish, cutesy, gimmicky, patronizing, making the user feel guilty or stupid.

---

## 2. Core Cognitive Processes & UI Design Implications

### Attention
- Selective focus depends on **clear user goals** and **information presentation**.
- **Empirical finding (Tullis, 1987)**: At the *same* 31% information density, grouping data into clear vertical categories with whitespace cut visual search time from **5.5 s to 3.2 s**.
- **Design rules**:
  - Make priority information prominent using **color, ordering, spacing, underlining, sequencing, or subtle motion**.
  - Avoid visual clutter — do not add controls or widgets merely because the framework allows them.

### Perception
- **Empirical finding (Weller, 2004)**: Grouping items with **visible borders and whitespace** enables faster visual location than relying solely on background color contrast.
- **Design rules**:
  - Use **obvious separators and balanced whitespace** (avoid both crowding and excessive whitespace that fractures scanning).
  - Ensure **legible text** with strong figure-ground contrast across all devices and lighting conditions.
  - Design **unambiguous icons** paired with labels where needed; make audio cues distinct; apply haptic feedback judiciously.

### Memory
- **Recognition beats Recall**: GUIs outperform command-only interfaces because users recognize visible options instead of memorizing arbitrary syntax.
- **Miller's Law (`7 ± 2` Chunks)**: Working memory holds roughly 5–9 meaningful chunks before accuracy drops sharply.
  - *Bad*: `4 1 5 8 2 2 9 0 1 2` (10 isolated digits -> overload)
  - *Good*: `(415) 822-9012` (3 meaningful chunks -> effortless retention)
- **Design rules**:
  - Avoid long, multi-screen procedures that require remembering values from earlier steps.
  - Reuse familiar interaction patterns, consistent object placement, and recognizable menus/icons.
  - Provide multiple **memory encoding cues**: categories, semantic color, flags, icons, and timestamps.

---

## 3. Cognitive Frameworks

| Level | Paradigm / Framework | UI Design Application |
| --- | --- | --- |
| **Internal Cognition** | Mental Models, HIP (Input -> Process -> Output), Working Memory | Reduce in-head effort; align UI with users' mental models so they can predict what happens next. |
| **Norman's 7 Stages & Two Gulfs** | **Gulf of Execution** (how to act) & **Gulf of Evaluation** (interpreting system state) | Narrow Execution Gulf via clear labels, natural spatial mapping, and visible affordances. Narrow Evaluation Gulf via immediate, unmistakable state feedback. |
| **External Cognition** | Externalizing memory, Computational offloading, Cognitive re-representation | Let the UI remember and compute: calendars, reminders, spreadsheets, totals, sortable/filterable dashboards, and timelines. |
| **Distributed Cognition** | Cognition shared across people, artifacts, and environments | Support collaborative visibility (shared docs, live cursors, clear handoff state across devices/roles). |
| **Embodied Interaction** | Physical body, gestures, spatial presence | Map natural physical motions to meaningful digital actions (swipe left/right, tilt, VR/AR spatial gestures, wearable haptics). |

---

## 4. Emotional Interaction & Expressive Design

### Expressive Interfaces & Feedback
- Use dynamic icons, loading animations, subtle sonification, and distinct haptics to reassure users and convey status.
- Avoid over-cute, intrusive, or patronizing assistants (the **Microsoft Bob / Clippy** anti-pattern) and designer-amusing gimmicks ("Under Construction" dead links).

### Frustrating Interface Triggers (Eliminate All)
1. Crashes or unresponsive actions.
2. Failing to match user expectations.
3. Insufficient feedback or status visibility.
4. Vague, obtuse, or blaming error messages.
5. Garish, noisy, gimmicky, or patronizing aesthetics.
6. Long multi-step forms that only report an early mistake at the end and force starting over.

### Shneiderman's Error Message Guidelines & Dignity Principle
> **Empathy / Dignity Rule**: *When a user makes a mistake on an interface, treat it as a design flaw, not a user flaw.*

- **Avoid** condemning words: `FATAL`, `INVALID`, `BAD`, `ILLEGAL`.
- **Avoid** ALL-CAPS shouting, jarring audio alarms, and raw internal codes (`Type 2 error`).
- **Be precise and constructive**: Explain what went wrong in plain language and provide context-sensitive recovery actions (e.g., helpful 404 pages with navigation links and gentle, reassuring tone).

### Persuasive Design, PET, Gamification & Dark Patterns
- **PET Framework (Persuasion, Emotion, Trust)**:
  - **Trust markers**: Credible visual craft, transparent policies, authentic testimonials, accurate current content, matching existing knowledge, avoiding pushy sales tone.
  - **Persuasive nudges**: Social proof, genuine scarcity, contrast framing, clear triggers, intrinsic motivation, feel-good milestones.
- **Gamification**: Use points, progress tracking, badges, challenges, quests, and feedback loops in non-game domains (education, health, productivity) to sustain intrinsic engagement.
- **Strict Ethical Boundary — No Dark Patterns**: Never use deceptive persuasion (hidden fees, confirm-shaming, fake urgency, obstructed cancellation, forced continuity).

### Anthropomorphism Guidelines
- Warm, helpful text and supportive praise can improve engagement (Reeves & Nass, 1996), especially in onboarding or learning apps.
- Avoid scolding, finger-wagging, or overly personal criticism (*"Now Chris, you can do better"* feels dishonest/patronizing; neutral *"Incorrect. Try again."* with a concrete hint is preferred).

### Norman's Three Levels of Emotional Design
1. **Visceral** (*First impression*): Visual polish, palette, typography, and immediate aesthetic appeal.
2. **Behavioral** (*In-use experience*): Usability, responsiveness, predictability, and effortless control.
3. **Reflective** (*Post-use meaning*): Long-term trust, pride of ownership, perceived value, and willingness to recommend.
- *Psychological note*: Anxious/frustrated users develop tunnel vision and low tolerance; delighted/calm users think more flexibly and forgive minor rough edges.
