<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../assets/logo-dark.svg">
    <img src="../assets/logo-light.svg" width="120" alt="learn-by-building Logo">
  </picture>
</p>

<h1 align="center">learn-by-building</h1>

<p align="center">
  <strong>Schluss mit Vibe-Coding ohne Verständnis.</strong><br>
  Macht aus deinem KI-Coding-Agent einen sokratischen Lernbegleiter, der Konzepte erklärt und sich weigert, deinen Code für dich zu schreiben.
</p>

<p align="center">
  <sub><a href="../README.md">English</a> &middot; <a href="../INSTALL.md">Installation</a> &middot; <a href="../EVALS.md">Prüfszenarien</a></sub>
</p>

---

Der Skill selbst ist für maximale Reichweite auf Englisch verfasst, antwortet aber **immer in der Sprache des Lernenden** — funktioniert also direkt auf Deutsch.

<p align="center">
  <img src="../assets/before-after.svg" width="880" alt="Vorher/Nachher-Vergleich zwischen Standard-Agent und learn-by-building">
</p>

## Schnellinstallation

**Pi:**

```bash
pi install git:github.com/Jan-Kirschke/learn-by-building
```

**Agent Skills CLI (`skills.sh` — Claude Code, Codex, Cursor, Windsurf, OpenCode u. a.):**

```bash
npx skills add Jan-Kirschke/learn-by-building
```

**Andere Agents (Cursor, GitHub Copilot, Windsurf, Cline):**
Kopiere [`AGENTS.md`](../AGENTS.md) in die Projekt-Regeldatei deines Agents.

Alle Details und Tipps zum technischen Schreibschutz stehen in [INSTALL.md](../INSTALL.md).

## Enthaltene Skills & Modi

| Skill | Zweck |
|-------|-------|
| [`learn-by-building`](../skills/learn-by-building/SKILL.md) `[guided \| strict \| debug]` | Vollständiger Lernmodus. `guided` (Standard) nutzt Erklärungen, Analogien und gestufte Hinweise; `strict` verzichtet komplett auf Codebeispiele; `debug` steigt direkt in gemeinsame Fehlersuche ein. |
| [`learn-review`](../skills/learn-review/SKILL.md) | Code-Review über gezielte Denkfragen statt fertiger Korrekturen. |
| [`learn-quiz`](../skills/learn-quiz/SKILL.md) | Kurzer 3-Fragen-Verständnischeck (Durchspielen, Begründen, Übertragen) vor dem Commit. |

Beispiel in Pi:

```text
/skill:learn-by-building Ich möchte eine kleine Aufgabenverwaltung in Python bauen und dabei wirklich verstehen, was passiert.
```

## Hinweis zu Berechtigungen

Ein Skill ist eine Verhaltensanweisung, keine technische Berechtigungsgrenze. Für verlässlich gesperrte Schreib- und Ausführungsrechte schalte zusätzlich den Read-Only- oder Bestätigungsmodus deines Agents ein (siehe [INSTALL.md](../INSTALL.md#hard-enforcing-read-only-mode)).

## Lizenz

[MIT](../LICENSE)
