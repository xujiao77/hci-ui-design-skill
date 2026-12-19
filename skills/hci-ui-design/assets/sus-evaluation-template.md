# Usability Testing Protocol & SUS Evaluation Template (DECIDE Framework)

## 1. DECIDE Evaluation Plan

- **D — Evaluation Goals**:
  - *Effectiveness*: >= ___% of participants complete core tasks without assistance.
  - *Efficiency*: Median task completion time <= ___ seconds/minutes.
  - *Safety*: <= ___ critical errors per participant; all errors recoverable.
  - *Satisfaction*: Mean **SUS score >= 68** (Target >= 80.3 for Grade A).
- **E — Key Evaluation Questions**:
  1. Comprehension: Do users understand labels, icons, and visualizations?
  2. Navigation & Control: How many steps/attempts to locate primary features?
  3. Feedback: Do users immediately notice and trust system responses?
  4. Attitude & Trust: Would users adopt/recommend this product?
- **C — Method**: Lab/Remote Moderated Usability Testing (5–10 representative users, Think-Aloud) + Post-Test SUS Questionnaire + Brief Debrief Interview.
- **I — Practical Issues & Pilot**:
  - Target device/browser: `________________`
  - Pilot test completed with 1–2 internal testers? `[ ] Yes`
  - Task order counterbalanced / randomized to avoid learning & fatigue bias? `[ ] Yes`
- **D — Ethics & Informed Consent**:
  - Informed consent signed (explains purpose, voluntary withdrawal, privacy/anonymization, screen/audio recording).
- **E — Metrics & Analysis Plan**:
  - Record per task: Success (`Pass / Pass w/ hint / Fail`), Completion Time (s), Error Count, Critical Think-Aloud Quotes, plus composite SUS score.

---

## 2. Goal-Oriented User Tasks (Scenario + Goal + Finish Condition)

> Write realistic scenarios with clear outcomes—NEVER instruct participants which button or menu to click.

| Task # | Scenario & Goal (Read to Participant) | Clear Finish Condition |
| --- | --- | --- |
| **T1** | *Imagine you are [context]... You want to [goal] using the app.* | *Participant reaches [target screen/state] and states [expected answer].* |
| **T2** | *...* | *...* |
| **T3** | *...* | *...* |

---

## 3. Standard System Usability Scale (SUS) Questionnaire

Rate each statement from **1 (Strongly Disagree)** to **5 (Strongly Agree)**:

| # | Statement | 1 | 2 | 3 | 4 | 5 | Adjusted Score |
| --- | --- | :-: | :-: | :-: | :-: | :-: | --- |
| 1 | I think that I would like to use this system frequently. | ○ | ○ | ○ | ○ | ○ | `score - 1` |
| 2 | I found the system unnecessarily complex. | ○ | ○ | ○ | ○ | ○ | `5 - score` |
| 3 | I thought the system was easy to use. | ○ | ○ | ○ | ○ | ○ | `score - 1` |
| 4 | I think that I would need the support of a technical person to be able to use this system. | ○ | ○ | ○ | ○ | ○ | `5 - score` |
| 5 | I found the various functions in this system were well integrated. | ○ | ○ | ○ | ○ | ○ | `score - 1` |
| 6 | I thought there was too much inconsistency in this system. | ○ | ○ | ○ | ○ | ○ | `5 - score` |
| 7 | I would imagine that most people would learn to use this system very quickly. | ○ | ○ | ○ | ○ | ○ | `score - 1` |
| 8 | I found the system very cumbersome to use. | ○ | ○ | ○ | ○ | ○ | `5 - score` |
| 9 | I felt very confident using the system. | ○ | ○ | ○ | ○ | ○ | `score - 1` |
| 10 | I needed to learn a lot of things before I could get going with this system. | ○ | ○ | ○ | ○ | ○ | `5 - score` |

### Scoring & Benchmark Interpretation
- **Formula**: `Total SUS = Sum(Adjusted Scores 1..10) × 2.5`
- **Grade Reference**:
  - `> 80.3` -> **Grade A (Excellent)**
  - `68 – 80.3` -> **Grade B (Good)**
  - `68` -> **Grade C (Okay)**
  - `51 – 68` -> **Grade D (Poor)**
  - `< 51` -> **Grade F (Awful)**
