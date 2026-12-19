# HCI Evaluation, Questionnaires, SUS & Usability Testing (HCI Ch. 9)

## 1. The DECIDE Evaluation Framework

Plan every UI evaluation using the 6-step **DECIDE** checklist:
1. **D — Determine the goals**: Define high-level, measurable evaluation objectives (e.g., *"Evaluate whether elderly users can complete a fund transfer independently without confusion"*, or compare Prototype A vs. B).
2. **E — Explore the questions**: Break each goal into specific questions covering Comprehension, Navigation & Control, System Feedback, and Attitude/Trust.
3. **C — Choose the evaluation methods**: Select methods (or a triangulated combination) matching the questions, budget, timeline, and stage:
   - **Controlled settings with users**: Usability Testing (5–10 users, find issues), Controlled Experiments (larger N, test causal hypotheses statistically).
   - **Natural settings with users**: Field studies / contextual inquiry (real-world behavior, high ecological validity).
   - **Settings without direct users**: Heuristic Evaluation (experts inspecting against Nielsen's 10 Heuristics), Cognitive Walkthroughs, Analytics.
4. **I — Identify the practical issues**: Recruiting representative participants, devices/environment (glare, noise, screen size), schedule, facilitator expertise—**always run a Pilot Study first** to catch broken instructions or setup flaws.
5. **D — Decide how to deal with ethical issues**: Protect physical/emotional safety and data privacy; provide an **Informed Consent Form** guaranteeing participants' rights to know the study purpose, how data is used, confidentiality, polite treatment, and withdrawal at any time.
6. **E — Evaluate, analyze, interpret, and present the data**: Guard rigorously against threats to study quality:
   - **Reliability**: Consistent results across occasions/evaluators.
   - **Validity**: Measuring actual comprehension/performance, not just self-reported confidence.
   - **Biases**: Avoid leading prompts from facilitators or skewed convenience samples (e.g., only tech-savvy students).
   - **Scope**: State generalizability limits honestly.
   - **Ecological validity & Hawthorne effect**: Account for lab artificiality and users altering behavior simply because they know they are observed.

---

## 2. Questionnaire Design Dos & Don'ts

### Core Rules for Effective Questions
- **Clarity**: Specify concrete time/frequency ranges instead of vague words (*"How often in a week: Daily / 3–4× / 1–2× / Rarely"* instead of *"How often?"*).
- **Neutrality**: Eliminate leading bias (*"How easy or difficult..."* with balanced 5-point Likert scale instead of *"Don't you think it's easy?"*).
- **Simplicity**: Replace technical jargon (*"How quickly does the app respond?"* instead of *"Evaluate UI responsiveness"*).
- **Relevance**: Keep every item tied strictly to the evaluation goals.

### Common Mistakes to Eliminate
- **Double-barreled questions**: Never ask *"How easy and visually appealing is the app?"* — split into two separate items.
- **Ambiguity**: Define metrics explicitly (*"How many times per week?"* instead of *"Do you use it often?"*).
- **Unnecessary length**: Respect respondent fatigue.

---

## 3. Standardized Usability Questionnaires & SUS Scoring

| Instrument | Items | Cost | Best Use Case | Strengths / Limits |
| --- | --- | --- | --- | --- |
| **SUS** (System Usability Scale) | 10 | Free | Quick overall usability score & benchmarking | Industry standard, fast, high reliability; gives single composite score rather than diagnostic detail. |
| **PSSUQ** (Post-Study Usability Questionnaire) | 16 | Free | Post-task satisfaction & perceived usability | Great for task-specific feedback; less holistic than SUMI. |
| **SUMI** (Software Usability Measurement Inventory) | 50 | Commercial license | Deep software evaluation (Efficiency, Affect, Helpfulness, Control, Learnability) | Comprehensive diagnostic depth; longer to administer and paid. |

### Exact SUS Scoring Formula (1–5 Likert Scale: 1 = Strongly Disagree, 5 = Strongly Agree)
1. **Odd items (`1, 3, 5, 7, 9`)**: `Adjusted = RawScore - 1`
2. **Even items (`2, 4, 6, 8, 10`)**: `Adjusted = 5 - RawScore`
3. **Composite Score**: `SUS = Sum(all 10 adjusted scores) × 2.5` (range `0–100`)

### SUS Benchmark Grading Table
| SUS Score | Grade | Adjective Rating | Action Guidance |
| --- | --- | --- | --- |
| `> 80.3` | **A** | Excellent | Promoter-level usability; maintain and polish. |
| `68 – 80.3` | **B** | Good | Above average; target remaining friction points. |
| `68` | **C** | Okay | Barely passing benchmark; prioritize UX improvements. |
| `51 – 68` | **D** | Poor | Significant usability defects; redesign key flows. |
| `< 51` | **F** | Awful | Critical failure; immediate foundational rework needed. |

---

## 4. Usability Testing vs. Controlled Experiments

| Dimension | Usability Testing (UT) | Controlled Experiment |
| --- | --- | --- |
| **Goal** | Identify UI defects to improve the product | Test causal hypotheses & discover generalizable knowledge |
| **Participants** | Few (typically **5–10** per user group) | Many (statistically powered) |
| **Control & Replication** | Controlled as practical; diagnostic | Strictly controlled; must be replicable |
| **Output** | Actionable design fixes for product team | Statistically validated findings |

### Variables & Experimental Design Controls
- **Independent Variable (IV)**: Manipulated factor and its levels (e.g., Date Picker vs. Dropdown; Typeface A vs. B).
- **Dependent Variable (DV)**: Measured usability goals — **Speed** (task completion time), **Accuracy** (attempts / error count), **Overall Success** (% completed), **Satisfaction** (Likert / SUS).
- **Control Variable (CV)**: Held constant (device, browser, screen size, text difficulty, font size, native language, vision).
- **Mitigating Order Effects (Learning & Fatigue)**:
  - **Between-Subject**: Each participant tests only one condition (no learning carryover, needs more participants).
  - **Within-Subject (Counterbalanced)**: Participants test all conditions in **randomized/balanced order** (half A->B, half B->A) using equivalent-difficulty tasks/texts to neutralize learning and fatigue bias.

### Writing Realistic User Tasks (Critical Rule)
Every usability test task must contain **3 parts** and NEVER dictate UI clicks:
1. **Short Scenario** (realistic context & motivation)
2. **User Goal** (desired outcome, *not* menu/button instructions)
3. **Clear Finish Condition** (unambiguous completion criteria)

- **Bad (Leading UI instructions)**: *"From HomePage, click the Cycle menu, tap '+', enter your cycle, then open Exercise Recommendations."*
- **Good (Goal-oriented scenario)**: *"Imagine your period started three days ago. You downloaded CycleFit to get workouts matched to how you feel. Enter your cycle details and find which exercise the app recommends for you today."*

### 5-Phase Usability Testing Procedure
1. **Plan**: Goals, target users, scenario-based tasks, metrics, recruitment.
2. **Prepare**: Stable prototype, consent form, demographic survey, facilitator script, recording setup, pilot test.
3. **Conduct**: Welcome -> Informed consent -> Demographics -> Brief + trial run -> Think-aloud tasks one-by-one (with breaks) -> Post-test SUS & debrief interview.
4. **Analyze**: Aggregate completion rates, times, error counts, and recurring friction patterns.
5. **Report**: Prioritize top usability problems backed by concrete evidence and actionable UI redesign recommendations.
