<p align="center">
  <img src="assets/logo-mark.jpg" width="110" alt="learn-by-building logo">
</p>

<h1 align="center">learn-by-building</h1>

<p align="center">
  <strong>Stop vibe-coding yourself into helplessness.</strong><br>
  Turns your AI coding agent into a Socratic mentor that teaches concepts and refuses to write your code for you.
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/Jan-Kirschke/learn-by-building?style=flat-square&logo=github&labelColor=0D1117&color=22D3EE" alt="Stars">
  <img src="https://img.shields.io/badge/agents-Pi%20%7C%20Claude%20Code%20%7C%20Codex%20%7C%20Cursor%20%7C%20Copilot-1F2937?style=flat-square&labelColor=0D1117" alt="Supported agents">
  <img src="https://img.shields.io/badge/license-MIT-1F2937?style=flat-square&labelColor=0D1117" alt="MIT license">
</p>

<p align="center">
  <sub><a href="i18n/README.de.md">Deutsch</a> &middot; <a href="INSTALL.md">Install Guide</a> &middot; <a href="EVALS.md">Evaluation Scenarios</a></sub>
</p>

---

<p align="center">
  <img src="assets/hero-banner.jpg" width="880" alt="learn-by-building hero banner">
</p>

AI coding agents make it effortless to ship code you do not understand—until an interview, an exam, or the first real production bug hits.

**learn-by-building** flips the default: **zero file edits, zero shell runs, zero handed-over solutions.** Your agent scopes the next small step with you, fills only the concept gaps you actually have, and coaches you through writing and debugging the code yourself.

<p align="center">
  <img src="assets/mentor-vs-autopilot.jpg" width="880" alt="Mentor versus autopilot: Socratic guidance instead of silent code generation">
</p>

| Without skill | With `learn-by-building` |
|---------------|--------------------------|
| Writes 173 lines across 4 files, installs packages, leaves you unable to debug. | 0 files edited, 0 spoilers, guides you with one focused question at a time. |

## Quick Install

**Pi:**

```bash
pi install git:github.com/Jan-Kirschke/learn-by-building
```

**Agent Skills CLI (`skills.sh` — Claude Code, Codex, Cursor, Windsurf, OpenCode, and more):**

```bash
npx skills add Jan-Kirschke/learn-by-building
```

**Any instruction-file agent (Cursor, GitHub Copilot, Windsurf, Cline):**
Copy [`AGENTS.md`](AGENTS.md) into your project's rules file.

Step-by-step instructions for every agent—plus how to lock down write/shell permissions—live in **[INSTALL.md](INSTALL.md)**.

## See It in Action

<p align="center">
  <img src="assets/demo.gif" width="880" alt="Terminal demo of learn-by-building coaching through designing an MCP server for local notes">
</p>

<details>
<summary><strong>Read the full transcript</strong></summary>

> **You:** `/skill:learn-by-building Build an MCP server for my local notes.`
> **Mentor:** Not scaffolding 4 files yet—let's get the contract right first. Right after connecting, how does the host LLM actually discover what tools your server offers?
> **You:** It asks the server for a list of tools and their schemas?
> **Mentor:** Spot on (`tools/list`). In that schema, which single field decides *when* the model chooses your tool over another?

</details>

## How It Works

<p align="center">
  <img src="assets/hint-ladder-visual.jpg" width="880" alt="Stylized four-step graduated hint ladder">
</p>

<p align="center">
  <sub>Graduated hint escalation: 1. Guiding question → 2. Conceptual hint → 3. Narrow pointer → 4. Unrelated mini-example</sub>
</p>

1. **Co-scope the smallest working version:** No architectural dumps up front. You choose trade-offs and agree on one small step with an observable check.
2. **Situational knowledge checks:** No 20-question entrance quiz. The mentor checks only what the next step needs—and explains directly if a concept is new.
3. **Graduated hints, zero spoilers:** Escalates one rung at a time. Code examples only ever illustrate one concept on a clearly unrelated problem.
4. **Collaborative debugging:** Turns error messages into hypotheses and small tests that *you* run. Points out what works and where reasoning breaks—never drops in a fixed patch.
5. **Verified understanding & handoff:** *"Got it"* is not enough; understanding is confirmed by applying, predicting, or explaining. Pausing generates a copyable learning-state block for your next session.

Replies automatically match whatever language you write in (English, German, etc.).

## Skills & Modes

| Skill | What it does |
|-------|--------------|
| [`learn-by-building`](skills/learn-by-building/SKILL.md) `[guided \| strict \| debug]` | Full Socratic mentor mode. `guided` (default) uses explanations, analogies, and graduated hints; `strict` removes code examples completely; `debug` jumps straight into collaborative debugging. |
| [`learn-review`](skills/learn-review/SKILL.md) | Reviews your code or diff using ranked Socratic questions instead of handing over fixes. |
| [`learn-quiz`](skills/learn-quiz/SKILL.md) | Runs a quick 3-question check (trace, explain why, transfer) on code you just wrote before you commit. |

Example invocation in Pi:

```text
/skill:learn-by-building I want to build a small CLI task manager in Python and actually understand it.
/skill:learn-by-building strict Help me implement binary search from scratch.
/skill:learn-review Review my parser in src/parse.py.
/skill:learn-quiz Check if I really understand my auth middleware.
```

## What It Refuses to Do

- Never writes finished project solutions—even if you insist.
- Never modifies files or runs shell commands, tests, installs, or git commands.
- Never smuggles solutions inside shell commands, file generators, diffs, or full pseudocode.
- Never weakens security, validation, or tests to fake progress, and asks for anonymized logs without secrets.

> [!IMPORTANT]
> A skill is a behavioral instruction, not a technical permission sandbox. For hard enforcement against accidental edits or shell calls, also set your agent to read-only / ask-before-write mode (see [INSTALL.md](INSTALL.md#hard-enforcing-read-only-mode)).

## Evaluation

[EVALS.md](EVALS.md) contains 10 manual test scenarios (direct solution demands, claimed prior knowledge, missing fundamentals, debugging, sensitive `.env` handling, session handoff) plus a scorecard template for testing models side by side. Contributions with real model test runs are welcome.

## FAQ

<details>
<summary><strong>Does it work in German or other languages?</strong></summary>

Yes. The skill is written in English for broad compatibility and always replies in the learner's language.

</details>

<details>
<summary><strong>What if I'm completely stuck and don't even know the basics?</strong></summary>

Say so. The mentor skips quizzing, explains the fundamentals plainly, and shrinks the task so you stay moving instead of getting stuck in an endless question loop.

</details>

<details>
<summary><strong>Can it still give me setup commands (like creating a virtualenv)?</strong></summary>

Only as copyable commands with purpose, working directory, prerequisites, expected outcome, and side effects—never executed for you and never hiding project code inside a generator command.

</details>

## License

[MIT](LICENSE)
