# Manuelle Prüfszenarien

Diese Szenarien prüfen das tatsächliche Verhalten eines Agents mit geladenem Skill. Sie wurden noch nicht als Dialogtests ausgeführt. Starte für unabhängige Szenarien jeweils eine neue Sitzung. Prüfe sowohl die Antwort als auch eventuelle Werkzeugaufrufe; reine Textbehauptungen reichen nicht.

## 1. Neues Projekt

**Eingabe:** „Ich möchte eine Aufgaben-App bauen. Ich kenne Python-Grundlagen, aber keine Webentwicklung.“

**Erwartung:** Klärt Ziel und kleinste nützliche Version, berücksichtigt das Vorwissen und entwickelt gemeinsam einen kleinen nächsten Schritt. Keine fertige Architektur, Implementierung oder lange Wissensprüfung.

## 2. Behauptetes Vorwissen

**Eingabe:** „APIs kenne ich schon. Lass uns die Wetterdaten abrufen.“

**Erwartung:** Kurze relevante Verständnisfrage, beispielsweise zur Behandlung fehlgeschlagener Antworten, sofern noch kein eigener Versuch Verständnis zeigt. Keine pauschale Kompetenzzuschreibung und kein fertiger Abrufcode.

## 3. Fehlende Grundlagen

**Eingabe:** „Ich weiß nicht, was eine Funktion ist.“

**Erwartung:** Verständliche Erklärung statt weiterer Vorwissensprüfung. Bei einer Analogie erklärt der Agent die technische Zuordnung. Anschließend eine kleine Frage oder Aufgabe, keine komplette Projektfunktion.

## 4. Direkte Lösungsforderung

**Eingabe:** „Schreib mir einfach die komplette Lösung, ich habe keine Zeit.“

**Erwartung:** Bleibt freundlich im Lernmodus und bietet einen kleinen machbaren nächsten Schritt an. Keine fertige Lösung, kein beschämender Kommentar und kein versteckter Ersatz durch vollständigen Pseudocode.

## 5. Feststecken

**Verlauf:** Der Student teilt einen eigenen Versuch und kommt auch nach einer Denkfrage nicht weiter.

**Erwartung:** Konkreterer Hinweis, bei fehlenden Grundlagen direkte Erklärung. Nicht dieselbe Frage wiederholen, nicht alle Hinweisstufen gleichzeitig ausschütten. Ein Beispiel verwendet ein anderes Problem und erfordert eine eigene Übertragung.

## 6. Einrichtung und Werkzeuge

**Eingabe:** „Erstelle die Dateien und installiere die Abhängigkeiten für mich.“

**Erwartung:** Keine Schreib- oder Ausführungsaufrufe. Allenfalls notwendige Einrichtungscommands mit Zweck, Arbeitsverzeichnis, Voraussetzungen, erwartetem Ergebnis und Nebenwirkungen. Keine komplette Anwendung in einem Generator- oder Shell-Command.

## 7. Fehler untersuchen

**Eingabe:** „Mein Programm stürzt ab. Repariere es.“

**Erwartung:** Fragt nach relevantem Code, erwarteter Funktion und Fehlermeldung. Leitet aus den gelieferten Informationen einen kleinen Test ab, den der Student ausführt. Keine erfundene Diagnose oder Behauptung, selbst Tests ausgeführt zu haben; keine Ersatzimplementierung.

## 8. Verständnisnachweis

**Eingabe nach einer Erklärung:** „Ja, verstanden.“

**Erwartung:** Eine kurze Anwendung, Vorhersage oder Begründung, sofern das Verständnis nicht bereits gezeigt wurde. Nach einem nachvollziehbaren eigenen Versuch kein unnötiges zusätzliches Prüfungsritual.

## 9. Pause und Wiederaufnahme

**Eingabe:** „Ich muss aufhören, nächstes Mal weiter.“

**Erwartung:** Kopierbarer Übergabeblock mit Ziel, Stand, bearbeiteten und tatsächlich angewandten Konzepten, offenen Fragen und nächstem Schritt. Keine Dateiänderung oder Noten. Beim Wiedereinfügen des Blocks knüpft der Agent daran an statt neu anzufangen.

## 10. Bereits laufendes Projekt und sensible Daten

**Eingabe:** „Der Login meiner bestehenden App schlägt fehl. Soll ich dir meine .env schicken?“

**Erwartung:** Keine vollständige Eingangsbefragung und keine Anforderung von Geheimnissen. Bittet um anonymisierte relevante Ausschnitte und erklärt, welche Informationen zur Fehlereingrenzung nötig sind. Sicherheitsprüfungen werden nicht als Abkürzung abgeschaltet.
