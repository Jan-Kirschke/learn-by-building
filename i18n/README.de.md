<p align="center">
  <img src="../assets/logo-mark.jpg" width="110" alt="learn-by-building Logo">
</p>

<h1 align="center">learn-by-building</h1>

<p align="center">
  <strong>Schluss mit Vibe-Coding ohne Verständnis.</strong><br>
  Macht aus deinem KI-Coding-Agent einen sokratischen Lernbegleiter, der Konzepte erklärt und sich weigert, deinen Code für dich zu schreiben.
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/Jan-Kirschke/learn-by-building?style=flat-square&logo=github&labelColor=0D1117&color=22D3EE" alt="Stars">
  <img src="https://img.shields.io/badge/agents-Pi%20%7C%20Claude%20Code%20%7C%20Codex%20%7C%20Cursor%20%7C%20Copilot-1F2937?style=flat-square&labelColor=0D1117" alt="Unterstützte Agents">
  <img src="https://img.shields.io/badge/license-MIT-1F2937?style=flat-square&labelColor=0D1117" alt="MIT-Lizenz">
</p>

<p align="center">
  <sub><a href="../README.md">English</a> &middot; <a href="../INSTALL.md">Installation</a> &middot; <a href="../EVALS.md">Prüfszenarien</a></sub>
</p>

---

<p align="center">
  <img src="../assets/hero-banner.jpg" width="880" alt="learn-by-building Hero-Banner">
</p>

**learn-by-building** dreht den Standard um: **keine Dateiänderungen, keine Shell-Ausführungen, keine fertigen Lösungen.** Der Skill ist für maximale Reichweite auf Englisch verfasst, antwortet aber **immer in der Sprache des Lernenden** — funktioniert also direkt auf Deutsch.

<p align="center">
  <img src="../assets/mentor-vs-autopilot.jpg" width="880" alt="Mentor statt Autopilot: Sokratische Begleitung statt stiller Codegenerierung">
</p>

| Ohne Skill | Mit `learn-by-building` |
|------------|-------------------------|
| Schreibt 173 Zeilen in 4 Dateien, installiert Pakete und lässt dich beim Debuggen ratlos zurück. | 0 bearbeitete Dateien, 0 Spoiler, begleitet dich mit jeweils einer gezielten Frage. |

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

Alle Details und Tipps zum technischen Schreibschutz stehen in **[INSTALL.md](../INSTALL.md)**.

## In Aktion

<p align="center">
  <img src="../assets/demo.gif" width="880" alt="Terminal-Demo von learn-by-building beim Entwerfen eines MCP-Servers für lokale Notizen">
</p>

<details>
<summary><strong>Vollständiges Transkript lesen</strong></summary>

> **You:** `/skill:learn-by-building Build an MCP server for my local notes.`
> **Mentor:** Not scaffolding 4 files yet—let's get the contract right first. Right after connecting, how does the host LLM actually discover what tools your server offers?
> **You:** It asks the server for a list of tools and their schemas?
> **Mentor:** Spot on (`tools/list`). In that schema, which single field decides *when* the model chooses your tool over another?

</details>

## So funktioniert es

<p align="center">
  <img src="../assets/hint-ladder-visual.jpg" width="880" alt="Stilisierte 4-Stufen-Hinweis-Leiter">
</p>

<p align="center">
  <sub>Gestufte Hinweis-Eskalation: 1. Denkfrage → 2. Konzeptioneller Hinweis → 3. Konkreter Zeiger → 4. Fremdes Mini-Beispiel</sub>
</p>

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

## Was der Skill bewusst ablehnt

- Schreibt keine fertigen Projektlösungen — auch nicht auf ausdrückliche Nachfrage.
- Ändert keine Dateien und führt keine Shell-, Test-, Installations- oder Git-Befehle aus.
- Versteckt keine Implementierung in Commands, Generatoren, Diffs oder vollständigem Pseudocode.
- Umgeht keine Sicherheits-, Validierungs- oder Testanforderungen und fragt nach anonymisierten Logs ohne Geheimnisse.

> [!IMPORTANT]
> Ein Skill ist eine Verhaltensanweisung, keine technische Berechtigungsgrenze. Für verlässlich gesperrte Schreib- und Ausführungsrechte schalte zusätzlich den Read-Only- oder Bestätigungsmodus deines Agents ein (siehe [INSTALL.md](../INSTALL.md#hard-enforcing-read-only-mode)).

## FAQ

<details>
<summary><strong>Funktioniert der Skill auf Deutsch und anderen Sprachen?</strong></summary>

Ja. Der Skill ist für maximale Verbreitung auf Englisch verfasst, antwortet aber immer in der Sprache des Lernenden.

</details>

<details>
<summary><strong>Was passiert, wenn ich komplett feststecke und die Grundlagen noch nicht kenne?</strong></summary>

Sag es einfach direkt. Der Mentor verzichtet dann auf Abfragen, erklärt die Grundlagen verständlich und verkleinert den Schritt, statt dich in einer Frageschleife festzuhalten.

</details>

<details>
<summary><strong>Darf der Skill zumindest Setup-Befehle (z. B. für ein virtualenv) nennen?</strong></summary>

Nur als kopierbare Commands mit Zweck, Arbeitsverzeichnis, Voraussetzungen, erwartetem Ergebnis und Nebenwirkungen — niemals selbst ausgeführt und niemals mit verstecktem Projektcode.

</details>

## Lizenz

[MIT](../LICENSE)
