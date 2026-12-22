---
name: changelog-release-notes
description: Pflege von CHANGELOG.md und RELEASE_NOTES.md (Keep a Changelog, SemVer), inklusive Zusammenfassen der Pre-Releases beim finalen Release. Nutze vor dem Erstellen eines Pull Requests, beim Abschluss eines Features oder Bugfixes, beim Version-Bump, beim Veröffentlichen eines Releases (GitHub, App-Store) und beim erstmaligen Einführen eines Changelogs in einem Repository.
---

# Changelog und Release Notes

## Versionsschema

Git-Tag = Versionsnummer, **ohne `v`-Präfix**: `1.2.3`. Pre-Releases mit zweistelliger Nummer **ohne Punkt**: `1.0.0-alpha01`, `1.0.0-beta01`, `1.0.0-rc01`. Details und Sortierung: `references/format.md`.

## Welche Dateien

- `CHANGELOG.md`: in **jedem** Repository, technisch, nach [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/) und [SemVer 2.0.0](https://semver.org/).
- `RELEASE_NOTES.md`: nur für Software, die Endnutzer installieren (App, Desktop-Anwendung, Tool mit Releases). Nutzenorientiert, ohne Technik. Libraries führen nur den CHANGELOG.
- Beide auf Englisch, im Repository-Root. Format: `references/format.md`.

## Grundsatz: Wer ein finales Release lädt, sieht keine Pre-Releases

Pre-Releases (`x.y.z-alphaNN`, `-betaNN`, `-rcNN`, z. B. `1.3.0-rc01`) sind Zwischenstände für Tester. Ein Nutzer, der von der letzten finalen Version auf die nächste wechselt, will nur wissen, was sich **zwischen diesen beiden finalen Versionen** geändert hat. Deshalb:

- Beim finalen Release werden alle Pre-Release-Abschnitte dieser Version im CHANGELOG zu **einem** Abschnitt zusammengefasst und entfernt (Ablauf unten).
- `RELEASE_NOTES.md` bekommt nie einen Pre-Release-Abschnitt. Ihr Inhalt sammelt sich unter `[Unreleased]`, bis die finale Version erscheint.
- Die Pre-Releases bleiben über ihre Git-Tags und ihre Release-Seiten (z. B. GitHub-Pre-Release) nachvollziehbar.

## In jedem Pull Request

1. Die Änderung im **selben PR** unter `## [Unreleased]` eintragen: im CHANGELOG und, falls Nutzer sie bemerken, in den RELEASE_NOTES.
2. Rein interne Änderungen (`REFACTOR`, `TEST`, `CI`, `CHORE`, `STYLE`, `DOCS`) bekommen keinen Eintrag. In die PR-Beschreibung kommt dann die Zeile `No changelog entry: internal change`.
3. Prüfen, ob die Änderung ein **Breaking Change** ist (Definition: `references/format.md`). Wenn ja: Der CHANGELOG-Eintrag beginnt mit `**BREAKING:**`, die RELEASE_NOTES bekommen Upgrade Notes mit dem Migrationsweg. Ist die nächste Version kein Major-Release (und nicht `0.x`), darauf hinweisen, statt den Eintrag stillschweigend zu schreiben.

## Woher die Inhalte kommen (in dieser Reihenfolge)

1. Aus dem Arbeitskontext der Sitzung.
2. Reicht das nicht: aus den Commit-Messages seit dem letzten Tag bzw. seit der Abzweigung vom Ziel-Branch (`git log --no-merges <basis>..HEAD`).
3. Nur wenn eine Commit-Message nichts Brauchbares enthält: aus dem Diff dieses Commits.
4. Nur Belegtes eintragen. Ist der Nutzen einer Änderung unklar, nachfragen statt erfinden.

## Beim Version-Bump (eigener `[CHORE]`-Commit)

### Pre-Release (`x.y.z-rcNN` o. ä.)

- CHANGELOG: `[Unreleased]` wird zu `## [x.y.z-rcNN] - YYYY-MM-DD`, darüber ein neues leeres `## [Unreleased]`.
- RELEASE_NOTES: bleiben unverändert unter `[Unreleased]`.
- Text für die Pre-Release-Seite bzw. den Test-Track: der Abschnitt aus dem CHANGELOG.

### Finales Release (`x.y.z`) nach Pre-Releases: zusammenfassen

1. Alle Abschnitte `## [x.y.z-…]` dieser Version und den Inhalt von `[Unreleased]` sammeln.
2. Je Kategorie (Added, Changed, …) zu einer Liste zusammenführen. Bezugspunkt ist die **letzte finale Version**, nicht das letzte Pre-Release:
   - Ein Fix für etwas, das erst in einem Pre-Release dieser Version entstand, **entfällt**. Der Nutzer der letzten finalen Version hatte den Fehler nie.
   - Eine Änderung an einem Feature, das in diesem Zyklus neu ist, wird in dessen `Added`-Eintrag eingearbeitet und steht nicht zusätzlich unter `Changed`.
   - Was im Zyklus hinzukam und wieder entfernt oder zurückgenommen wurde, **entfällt** ganz.
   - Doppelte oder überholte Einträge zu einem Eintrag verschmelzen; der Text beschreibt den Endstand.
   - `**BREAKING:**` nur, wenn die Änderung gegenüber der letzten finalen Version bricht. Ein Bruch zwischen zwei Pre-Releases ist für den Nutzer keiner.
3. Den Ergebnisabschnitt als `## [x.y.z] - YYYY-MM-DD` eintragen und die Pre-Release-Abschnitte **löschen**. Darüber ein neues leeres `## [Unreleased]`.
4. RELEASE_NOTES: `[Unreleased]` wird zu `## [x.y.z] - YYYY-MM-DD`, darüber ein neues leeres `[Unreleased]`. Dieselben Regeln aus Schritt 2 anwenden (die Einträge stammen oft aus mehreren Pre-Release-Runden). Highlights schreiben oder schärfen (Pflicht ab Minor).
5. Vor dem Commit das Ergebnis vorlegen: welche Einträge entfallen oder verschmolzen sind und warum. Das Zusammenfassen löscht Text; der Nutzer entscheidet über Grenzfälle.

### Finales Release ohne Pre-Releases

`[Unreleased]` wird in beiden Dateien zu `## [x.y.z] - YYYY-MM-DD`, darüber ein neues leeres `[Unreleased]`.

Eine finale Version ohne nutzerrelevante Änderungen bekommt in den RELEASE_NOTES trotzdem einen Abschnitt mit dem Satz `Maintenance release without user-facing changes.`

## Patch für eine ältere Versionslinie

1. Auf dem Wartungs-Branch wie gewohnt unter `[Unreleased]` eintragen; beim Bump wird daraus `## [2.4.3] - YYYY-MM-DD`. In der Regel nur `Fixed` und `Security`.
2. Danach denselben Abschnitt **unverändert** in `CHANGELOG.md` und `RELEASE_NOTES.md` des Haupt-Branches übernehmen, eigener PR, nach Versionsnummer einsortiert (unter `3.0.0`, über `2.4.2`). Darauf hinweisen, falls dieser PR noch fehlt.

## Erstmalige Einführung

**Nicht selbst entscheiden, ab welcher Version begonnen wird.** Die Tags auflisten (`git -c versionsort.suffix=- tag --sort=-v:refname`) und fragen:

- „Ab welcher Version sollen CHANGELOG und RELEASE_NOTES starten?“ Hinweis: so weit zurück wie möglich, mindestens bis zur ältesten Version, die noch genutzt wird. Vorhandene Release-Texte (GitHub-Releases, Store-Einträge) werden übernommen.
- „Wo wurden Änderungen bisher dokumentiert?“ (z. B. GitHub-Releases, Store-Texte, nur Git-Historie)

Beide Dateien enden mit dem Abschnitt `## [x.y.z] and earlier`, der zusammenfasst, was vor der Baseline gilt. Wo frühere Unterlagen liegen, steht nur im CHANGELOG; die RELEASE_NOTES sagen nur, dass ältere Versionen nicht Teil der Datei sind.

Gerüste: `templates/CHANGELOG.md`, `templates/RELEASE_NOTES.md`. Auslieferung (GitHub-Release, App-Store, Paket): `references/delivery.md`.

## Häufige Fehler

- Release Notes mit Klassennamen, Issue-Nummern oder Fachbegriffen. Immer den Nutzen formulieren.
- Pre-Release-Abschnitte nach dem finalen Release stehen gelassen, oder Fixes für Fehler aus demselben Zyklus im finalen Abschnitt.
- `[Unreleased]` beim Bump vergessen.
- Breaking Change ohne `**BREAKING:**`-Markierung oder ohne Migrationsweg.
- Breaking Change in einem Minor- oder Patch-Release (außer `0.x` und Sicherheitskorrekturen).

## Schreibstil

1. Kurze, direkte Sätze.
2. Ein Schritt, eine Aktion.
3. Ein Begriff für ein Konzept, keine Synonyme.
