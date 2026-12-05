# Installation Guide

`learn-by-building` follows the [Agent Skills specification](https://agentskills.io/specification) and also ships a compact [`AGENTS.md`](AGENTS.md) for instruction-only coding agents.

## Pi

Install directly from GitHub:

```bash
pi install git:github.com/Jan-Kirschke/learn-by-building
```

Or try it for a single session without changing settings:

```bash
pi -e git:github.com/Jan-Kirschke/learn-by-building
```

Then invoke `/skill:learn-by-building`, `/skill:learn-review`, or `/skill:learn-quiz`.

## Agent Skills CLI (`skills.sh`)

Works with Claude Code, Codex, Cursor, Windsurf, OpenCode, and other Agent Skills-compatible tools:

```bash
npx skills add Jan-Kirschke/learn-by-building
```

## Manual Skill Install (Claude Code, Codex, OpenCode, Gemini, etc.)

Clone the repository and copy the `skills/` folders into your user or project skills directory:

```bash
git clone https://github.com/Jan-Kirschke/learn-by-building.git
cp -r learn-by-building/skills/* ~/.agents/skills/
```

For a single project only, copy into `.agents/skills/` inside your project root, then reload skills or start a new session.

## Instruction-Only Agents (Cursor, GitHub Copilot, Windsurf, Cline)

Copy [`AGENTS.md`](AGENTS.md) into the rules file your editor reads:

| Tool | Target location |
|------|-----------------|
| **Cursor** | `.cursor/rules/learn-by-building.mdc` or project `AGENTS.md` |
| **GitHub Copilot** | `.github/copilot-instructions.md` |
| **Windsurf** | `.windsurfrules` |
| **Cline / Roo Code** | `.clinerules` |
| **Generic / Chat UI** | Paste [`skills/learn-by-building/SKILL.md`](skills/learn-by-building/SKILL.md) as system/project instructions |

## Hard-Enforcing Read-Only Mode

Prompt instructions keep compliant models from editing files or running commands, but they are not a security sandbox. To enforce read-only learning technically:

- **Pi:** Start with read-only tools only: `pi --tools read,grep,find,ls` (or configure your profile/permission gate to deny `write`, `edit`, and `bash`).
- **Claude Code:** Use plan/read-only mode or deny `Edit`, `Write`, and `Bash` in your project `.claude/settings.json`.
- **Codex:** Run in read-only sandbox mode (`--sandbox read-only`).
- **Cursor / IDE Agents:** Switch to **Ask** mode instead of **Agent** mode so edits are never applied automatically.
