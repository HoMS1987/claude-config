# Reviews: Maßstab und Abbruchkriterium vorher festlegen

## Jeder Review-Auftrag nennt zwei Dinge vorab

1. **Den Maßstab:** Wogegen wird geprüft, gegen Versehen, Bedienfehler oder Angriff? Er entscheidet, was ein Befund ist. Fehlt er, gilt stillschweigend der strengste, und gegen einen Angreifer hat jede Prüfung unendlich viele Lücken. Gegen Versehen sind konstruierte Umgehungen Hinweise, keine Blocker.
2. **Das Abbruchkriterium:** Woran erkennt man „genug“? Zum Beispiel „eine Runde Nacharbeit, dann Merge, der Rest wird ein Issue“ oder „bis kein Befund mehr den aktiven Pfad betrifft“.

Sinkt die Schwere der Befunde nach der zweiten Runde nicht, anhalten und den **Auftrag** prüfen, nicht das Prüfobjekt.

## Vor einem Review-Agenten mit Schreibrechten: committen

Ein Agent mit Edit- und Git-Rechten, der eine Rot-Probe fährt (Datei ändern, Test rot sehen, zurücksetzen), setzt meist mit `git checkout -- <datei>` oder `git restore` zurück. Das holt den Stand des **letzten Commits**, uncommittete Arbeit ist danach weg.

- Vor dem Start eines solchen Agenten die zu prüfende Arbeit auf dem Feature-Branch committen.
- Geht das nicht: dem Agenten im Prompt verbieten, den Arbeitsbaum zu ändern (kein Edit, kein `checkout`/`restore`/`stash`), oder einen rein lesenden Agenten nehmen.
- Sind Tests nach einer solchen Runde plötzlich rot: erst prüfen, ob Dateien auf den Commit-Stand zurückgesetzt wurden (`git diff`), bevor der Test verdächtigt wird.

## Korrekturen sind neuer, ungeprüfter Text

Eine Befund-Fix-Schleife ist erst zu, wenn eine Runde über den **eingearbeiteten** Stand nichts mehr findet. Besonders prüfen: zu weit gehende Korrekturen, Widersprüche zwischen Stellen (Fließtext, Tabelle, Diagramm, Zusammenfassung).
