# Conceptual Models, Interaction Design Process & Prototyping (HCI Ch. 3–5, 7)

## 1. Problem Space -> Conceptualizing Interaction -> Design Space

Follow the **Double Diamond** (`Discover -> Define -> Develop -> Deliver`):
1. **Problem Space** (Understand before drawing widgets):
   - Who are the users? What are their goals, pain points, and context of use (environment, device, constraints)?
   - Challenge assumptions early; never jump straight to screen layouts.
2. **Conceptualizing Interaction**:
   - Define how the product *works* before what it *looks like*.
   - Produce a **Conceptual Model** to align the team (orientation, open-mindedness, common ground).
3. **Design Space**:
   - Explore multiple UI/behavior alternatives, prototype, test with users, and iterate.

---

## 2. Conceptual Models & Interface Metaphors

### Norman's Three Models (Must Align)
- **Design Model**: How the designer/engineer intends the system to work.
- **User Model**: Mental model built in the user's head through interaction.
- **System Image**: The UI itself — affordances, signifiers, labels, feedback, docs, and error messages.
- *Core Rule*: Designers cannot stand beside users to explain the product; **the entire burden of communication rests on the System Image**.

### Six Core Elements of a Conceptual Model
Define these explicitly before designing screens:
1. **Objects** (e.g., Songs, Albums, Playlists, Playback Queue)
2. **Actions** (e.g., Play, Pause, Search, Swipe, Reorder)
3. **Relationships** (e.g., Artist -> Albums -> ordered Songs)
4. **Mapping** (e.g., Dragging vertically = reorder queue; swiping right = save)
5. **Metaphors** (e.g., Record collection & audio deck; desktop folders; shopping cart)
6. **Feedback / State** (e.g., Play toggles to Pause; heart fills; subtle haptic tick)

### Interface Metaphors — Benefits & Pitfalls
- **Benefits**: Leverage familiar real-world knowledge to make abstract operations intuitive and faster to learn.
- **Watch out for pitfalls**:
  - Cultural/logical breaks (e.g., putting a physical trash can *on top* of a desk).
  - Constraining innovation or importing flaws from legacy physical systems.
  - Always extend metaphors gracefully where digital capabilities surpass physical limits.

---

## 3. Interaction Types & Interface Types

### Four Core Interaction Types
| Interaction Type | Best Fit | Examples |
| --- | --- | --- |
| **Instructing** | Fast, repetitive tasks across multiple objects | Buttons, commands, menus, print/save, shortcuts |
| **Conversing** | Novices, accessibility, specialized Q&A/help | Chatbots, voice assistants, natural language search |
| **Manipulating** | "Doing" spatial/creative tasks directly | Drag-and-drop, pinch-zoom, canvas drawing, window resizing |
| **Exploring** | Discovery, learning, browsing, socializing | Scrolling feeds, maps, 3D/VR spaces |

- **Hybrid models** combine multiple types (e.g., browsing + drag-to-reorder + search), but keep transitions coherent so learning time stays low.

### Key Interface Design Considerations
- **Command-line (CLI)**: Prioritize strict command syntax consistency and clear abbreviations.
- **GUI / WIMP (Windows, Icons, Menus, Pointer)**:
  - *Windows*: Mitigate multi-window chaos with taskbars, tabs with concise titles, side-by-side previews, or window lists.
  - *Icons*: Use clear outlines and limited colors (grayscale or 1–2 colors on compact toolbars); pair concrete/abstract icons with **text labels** (or hover tooltips) to eliminate ambiguity.
  - *Menus*: Group by similarity, order by frequency, clearly separate destructive/critical actions (`Save` vs `Quit`), and use **informative action phrases** (*"Bring All to Front"* instead of vague *"Front"*).
- **Web Interfaces**: Users scan rather than read word-for-word; prioritize clear information architecture, scannable typography, and **breadcrumb navigation** for deep hierarchies.
- **Mobile Interfaces**: Respect limited viewport and touch ergonomics; leverage vertical/horizontal scrolling for rapid scanning; follow **Apple HIG** and **Google Material Design**; choose intentionally among fixed, fluid, adaptive, and **responsive** layouts.
- **Natural User Interfaces (NUI — Touch, Voice, Gesture, AR/VR, Wearables)**: Evaluate **reliability, social acceptability, privacy, and ethics**; remember that NUI is not automatically more "natural" than GUI for every task.

---

## 4. People-Centered Design & Establishing Requirements

### Three Pillars of User/People-Centered Design (UCD)
1. **Early focus on users and tasks** (primary, secondary, and tertiary stakeholders).
2. **Empirical measurement** against quantifiable usability & UX criteria.
3. **Iterative design** (`Discover Requirements -> Design Alternatives -> Prototype -> Evaluate`), integrated tightly with Agile sprints.

### Five Requirement Categories (Check All 5)
1. **Functional**: What the system must do (e.g., transfer funds).
2. **Data**: Volume, accuracy, retention (e.g., 7-year transaction history).
3. **Environmental**: Physical/social/technical context (e.g., Dark Mode for night use, bright sunlight legibility).
4. **User**: Target group traits, digital literacy, accessibility needs.
5. **Usability**: Concrete measurable goals (e.g., locate primary action within 3 seconds).

### Agile User Stories, Personas, Scenarios & HTA
- **User Story**: `As a <role>, I want <behavior> so that <benefit>.`
- **Personas**: Create at least **Primary** (core user segment) and **Secondary** (additional/edge needs) personas grounded in research (goals, behaviors, context, pain points).
- **Scenarios**: Narrative context showing *persona + triggering event + environment + goal* (use *existing-system* scenarios to expose pain points; *planned-system* scenarios to envision ideal workflows).
- **Use Cases vs. Essential Use Cases**: Standard use cases trace concrete actor/system steps; **Essential Use Cases** separate pure *User Intention* from *System Responsibility* without locking prematurely into specific UI widgets.
- **Hierarchical Task Analysis (HTA)**: Decompose complex user goals into numbered sub-tasks (`0 -> 1, 2, 3 -> 3.1, 3.2...`) with explicit execution **Plans** (sequence, optionality, repetition) to make sure every sub-task has clean UI support and minimal friction.

---

## 5. Prototyping & Wireframing Strategy

- **Core ethos**: *"Fail early and fail often"* — prototypes answer design questions cheaply and let stakeholders react to tangible flows.
- **Match fidelity to design stage**:
  - **Low-fidelity** (sketches, storyboards, index cards, Wizard of Oz): Fast, cheap, throw-away; ideal for early exploration and generating multiple alternatives (e.g., via SCAMPER) without attachment bias.
  - **Mid-fidelity** (clickable wireframes): Balanced cost; validates page structure, IA, navigation, and basic interactivity.
  - **High-fidelity** (production-like interactive UI): Validates visual craft, micro-interactions, and detailed usability; beware that polish can make reviewers hesitant to critique core structural flaws.
- **Scope tradeoffs**:
  - **Horizontal prototype**: Broad feature coverage, shallow depth (validates overall IA and navigation).
  - **Vertical prototype**: Narrow feature slice, deep realistic functionality (validates critical/complex workflows).
- **Evolutionary vs. Throw-away**: Clarify upfront whether prototype code will be discarded or evolved into production.
