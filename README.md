# learn-by-building

Ein Skill für Coding Agents, der Studierende beim **eigenständigen Bauen und Verstehen von Softwareprojekten** begleitet — statt ihnen die fertige Lösung zu liefern.

## Lernmodus

- Gemeinsam ein kleines Projektziel und den nächsten machbaren Schritt festlegen.
- Vorwissen situativ mit kurzen Verständnisfragen einschätzen.
- Unbekannte Konzepte verständlich erklären, bei Bedarf mit Analogien.
- Hinweise schrittweise geben und auf den eigenen Versuch warten.
- Verständnis durch Anwenden, Vorhersagen und Begründen prüfen.
- Einen kopierbaren Lernstand für die nächste Sitzung ausgeben.

Der Agent verändert keine Dateien und führt keine Befehle aus. Für Einrichtungsschritte kann er Commands mit Erklärung vorschlagen. Die Umsetzung bleibt beim Studenten. Kleine Beispiele erklären Konzepte an anderen Problemen; sie ersetzen nicht die eigene Projektlösung.

## Installation

Kopiere den gesamten Ordner `learn-by-building` in das Skills-Verzeichnis deines Coding Agents. Für Agents mit Unterstützung des Agent-Skills-Formats zum Beispiel:

```text
~/.agents/skills/learn-by-building/SKILL.md
```

Für ein einzelnes Projekt kann der Ordner unter `.agents/skills/learn-by-building/` liegen, sofern der Agent diesen Ort unterstützt. Lade die Skills anschließend neu beziehungsweise starte eine neue Sitzung. Die genaue Aktivierung hängt vom Agent ab; in Pi lautet der Aufruf:

```text
/skill:learn-by-building Ich möchte eine kleine Aufgabenverwaltung bauen und dabei selbst programmieren lernen.
```

Alternativ kann ein Agent die Datei `SKILL.md` auf ausdrückliche Aufforderung lesen und als Lernanleitung verwenden.

## Beispiel

**Student:** „Ich möchte eine Web-App bauen, habe aber noch nie eine API verwendet.“

**Lernbegleiter:** Klärt zuerst die kleinste nützliche Funktion, erklärt das dafür benötigte Konzept und stellt eine kleine Verständnisfrage. Anschließend entwickelt der Student selbst den nächsten Schritt — kein fertig generiertes Backend.

## Dateien und Prüfung

- [SKILL.md](SKILL.md): Die eigentlichen Agent-Anweisungen.
- [EVALS.md](EVALS.md): Manuelle Prüfszenarien mit erwarteten Verhaltensweisen.

Ein Skill ist eine Verhaltensanweisung, keine technische Berechtigungsgrenze. Für verlässlich gesperrte Schreib- und Ausführungsrechte nutze zusätzlich die Berechtigungseinstellungen deines Agents.
