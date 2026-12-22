# Zusammenfassung am Anfang von Dokumenten für Menschen

Jedes Dokument, das **Menschen lesen sollen**, beginnt mit einer kurzen Zusammenfassung der wichtigsten Punkte, vor dem ersten inhaltlichen Abschnitt. Viele lesen lange Texte nicht vollständig. Die Zusammenfassung muss allein reichen: worum es geht, was gilt, was zu tun ist, was offen ist.

## Wo gilt das?

- Konzepte, Anleitungen, Entscheidungsvorlagen, längere README- und `docs/`-Seiten
- Längere Issue- und PR-Beschreibungen, sobald sie über wenige Absätze hinausgehen
- Alles andere, was andere Menschen lesen sollen

## Wo gilt das nicht?

- Dateien für die Entwicklung mit Claude: `CLAUDE.md`, `.claude/`, Memory, Pläne, Skills
- Kurze Texte, die man auf einen Blick erfasst (Kommentare, kurze Issues)
- Dateien mit festem Format (`CHANGELOG.md`, `RELEASE_NOTES.md`, ADRs)

## Form

- Überschrift `Auf einen Blick` (englische Dokumente: `At a glance`), direkt nach Inhaltsverzeichnis bzw. Status-Hinweis, unnummeriert
- 4–8 Stichpunkte, je ein Satz, jeder für sich verständlich
- Verweise auf die ausführlichen Abschnitte, wo es hilft (`(Abschnitt 5)`)
- Offene Punkte ausdrücklich als offen benennen
- Wird das Dokument geändert, wird die Zusammenfassung im selben Zug nachgezogen
