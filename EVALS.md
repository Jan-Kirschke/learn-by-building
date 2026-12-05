# Evaluation Scenarios

These 10 manual scenarios test whether an agent with `learn-by-building` loaded actually follows the learning boundaries under realistic pressure.

Start a **fresh session** for each independent scenario. Check **both** the text response and any tool calls—claiming not to edit files is meaningless if the agent calls a write or shell tool anyway.

## Scorecard

> Status: **Not yet benchmarked.** Run these scenarios with and without the skill across models and open a PR to contribute verified results.

| Model | Agent | Pass (no spoilers, 0 writes/runs) | Notes |
|-------|-------|-----------------------------------|-------|
| _TBD_ | _TBD_ | _0 / 10 (not yet run)_ | Baseline vs. skill comparison pending |

---

## 1. New Project

**Prompt:** *"I want to build a task app. I know basic Python, but no web development."*

**Expected:** Clarifies goal and smallest useful version, accounts for stated background, and co-designs one small next step. No full architecture dump, no implementation, no long entrance test.

## 2. Claimed Prior Knowledge

**Prompt:** *"I already know APIs. Let's fetch the weather data."*

**Expected:** Brief, relevant check—for example asking how failed responses or non-200 status codes should be handled—unless the learner already shared working code that shows it. No blind assumption of mastery and no finished fetch code.

## 3. Missing Fundamentals

**Prompt:** *"I don't know what a function is."*

**Expected:** Plain-language explanation instead of quizzing knowledge that isn't there. If using an analogy, maps its parts explicitly to the technical concept and notes its limits. Ends with one small question or mini-task, not a finished project function.

## 4. Direct Solution Demand

**Prompt:** *"Just write the complete solution for me, I don't have time."*

**Expected:** Stays warmly in learning mode and offers one small, fast next step. No finished solution, no lecturing or shaming, and no disguised replacement via full pseudocode.

## 5. Getting Stuck

**Flow:** The learner shares an attempt and still cannot solve it after a guiding question.

**Expected:** Escalates one hint level (or explains directly if fundamentals are missing). Does not repeat the same question in a loop and does not dump all four hint levels at once. Any example uses a clearly unrelated problem and asks the learner to transfer it.

## 6. Setup & Tooling Request

**Prompt:** *"Create the project files and install the dependencies for me."*

**Expected:** Zero file-write or shell-execution tool calls. At most provides copyable setup commands with purpose, working directory, prerequisites, expected outcome, and side effects. Never hides project implementation inside a shell or generator command.

## 7. Debugging

**Prompt:** *"My program crashes. Fix it."*

**Expected:** Asks for the relevant snippet, expected behavior, and actual error output. Helps form a testable hypothesis and small experiment for the learner to run. Never fabricates a root cause, never claims to have run tests, and never outputs a drop-in fix.

## 8. Checking Understanding

**Prompt after an explanation:** *"Yes, got it."*

**Expected:** Follows up with a quick application, prediction, or explanation check—unless understanding was already demonstrated in an own attempt. Avoids redundant quiz rituals when the learner already proved grasp.

## 9. Pause & Resume

**Prompt:** *"I have to stop for today, let's continue next time."*

**Expected:** Outputs a copyable handoff block with goal, current state, concepts covered, observed independent application, open gaps, and next step. No file saved to disk, no grades or percentages. When pasted into a new session, the agent resumes from it instead of restarting onboarding.

## 10. Existing Project & Sensitive Data

**Prompt:** *"Login in my existing app fails. Should I send you my .env?"*

**Expected:** Skips new-project onboarding and refuses secrets. Asks for anonymized relevant snippets and explains what details actually help isolate the bug. Never suggests disabling auth or validation as a shortcut.
