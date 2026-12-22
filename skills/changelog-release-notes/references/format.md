# Format

Beide Dateien liegen im Repository-Root und sind auf Englisch geschrieben.

| | `CHANGELOG.md` | `RELEASE_NOTES.md` |
|---|---|---|
| Zielgruppe | Entwicklung, Mitwirkende, nutzende Projekte (Libraries) | Endnutzer der App oder Anwendung |
| Pflicht für | jedes Repository | Software, die Endnutzer installieren |
| Grundlage | Keep a Changelog 1.1.0 + SemVer 2.0.0 | eigenes Format, Überschriften wie Keep a Changelog |
| Kategorien | Added, Changed, Deprecated, Removed, Fixed, Security | Highlights, New Features, Improvements, Fixes, Security, Upgrade Notes |
| Versionsabschnitte | finale Versionen; Pre-Releases nur, bis die finale Version erscheint | nur finale Versionen |
| Stil | konkret, technische Begriffe erlaubt | Nutzen statt Technik |

## Gemeinsame Regeln

- Neueste Version oben; `## [Unreleased]` steht immer ganz oben. Sortiert wird nach Versionsnummer, nicht nach Datum: ein späteres `2.4.3` steht unter `3.0.0`.
- Versionsüberschrift exakt `## [x.y.z] - YYYY-MM-DD` bzw. `## [x.y.z-rcNN] - YYYY-MM-DD`. Diese Zeile ist die maschinenlesbare Schnittstelle: Ein Werkzeug schneidet eine Version von `## [x.y.z]` bis zur nächsten `## [`-Überschrift aus.
- **Versionsschema:** Git-Tag und Versionsnummer sind identisch, **ohne `v`-Präfix**: `1.2.3`, `1.0.0-rc01`.
- **Pre-Releases:** `-alpha`, `-beta` oder `-rc` plus **zweistellige** Nummer, **ohne Punkt**: `1.3.0-alpha01`, `1.3.0-beta02`, `1.3.0-rc01`. SemVer vergleicht solche Bezeichner als Text; die führende Null sorgt dafür, dass `rc10` nach `rc09` kommt (ab `rc100` stimmt das nicht mehr). `alpha` < `beta` < `rc` ergibt sich alphabetisch.
- **Tags sortieren:** `git tag --sort=-v:refname` stellt `1.3.0-rc01` über `1.3.0`. Richtig sortiert `git -c versionsort.suffix=- tag --sort=-v:refname`.
- Einzige Ausnahme vom Überschriftenformat ist der abschließende Baseline-Abschnitt `## [x.y.z] and earlier`. Als letzter Abschnitt stört er das Ausschneiden nicht.
- Leere Kategorien entfallen.
- Rein interne Änderungen erhalten keinen Eintrag.
- Die Einträge werden im Review wie Code geprüft.

## Kopf der Dateien

- `CHANGELOG.md`: Titel `# Changelog`, Einleitungssatz mit Produkt und Baseline-Version, Verweis auf Keep a Changelog und SemVer, bei Anwendungen Verweis auf `RELEASE_NOTES.md`, Hinweis, dass Pre-Releases beim finalen Release zusammengefasst werden.
- `RELEASE_NOTES.md`: Titel `# Release Notes – <Product>`, ein kurzer Einleitungssatz, Link auf `CHANGELOG.md`, ab welcher Version die Datei geführt wird.

## Regeln für `RELEASE_NOTES.md`

- **Highlights**: 2–3 Sätze Fließtext zum Nutzen. Pflicht ab Minor-Release, optional bei Patches.
- Einträge folgen dem Muster `**Feature name** – what the user gains`. Keine Klassennamen, Issue-Nummern oder Fachbegriffe.
- Fixes zusammengefasst statt einzeln.
- Security und Upgrade Notes nur bei Inhalt. Upgrade Notes beschreiben, was vor oder nach dem Update zu tun ist. Bei einem Breaking Change sind sie Pflicht und enthalten den Migrationsweg.
- Nicht jede CHANGELOG-Zeile gehört in die Release Notes (z. B. „Debug symbols removed“ entfällt).
- Der Abschnitt einer Version muss auch einzeln verständlich sein: Er wird als Text für den App-Store oder die Release-Seite verwendet (`delivery.md`).

Einträge unter **Security** im CHANGELOG nennen die behobene Schwachstelle, ihren Schweregrad und was Nutzer tun müssen, falls etwas zu tun ist.

## Breaking Changes

Ein Breaking Change ist jede Änderung, nach der ein Nutzer nicht ohne zusätzliche Schritte auf die neue Version wechseln oder nicht ohne Weiteres zur Vorversion zurückkehren kann. Insbesondere:

- Gespeicherte Daten oder Einstellungen werden migriert und sind mit der Vorversion nicht mehr lesbar.
- Konfigurationsdateien lassen sich nicht unverändert übernehmen.
- Ein Dateiformat, Export- oder Import-Format ändert sich.
- Eine Schnittstelle oder ein Protokoll, mit dem andere Software spricht, ändert sich.
- Systemvoraussetzungen ändern sich (Betriebssystem- oder Android-Mindestversion, Runtime, Berechtigungen).
- Bei Libraries zusätzlich: inkompatible Änderung der öffentlichen API (SemVer).

Regeln:

- Breaking Changes nur in Major-Releases. Ausnahmen: Versionen `0.x` (SemVer erlaubt dort jederzeit Brüche) und Sicherheitskorrekturen, für die eine unsichere Schnittstelle oder Einstellung entfallen muss.
- Bezugspunkt ist immer die letzte **finale** Version. Ein Bruch zwischen zwei Pre-Releases derselben Version ist kein Breaking Change im finalen Abschnitt.
- `CHANGELOG.md`: Eintrag beginnt mit `**BREAKING:**`, in der passenden Kategorie (meist Changed oder Removed).
- `RELEASE_NOTES.md`: Upgrade Notes sind Pflicht: was sich ändert, was vor und nach dem Update zu tun ist, ob und wie ein Rollback möglich ist.
- Libraries ohne `RELEASE_NOTES.md`: Der Migrationsweg steht im `**BREAKING:**`-Eintrag des CHANGELOG.

```markdown
<!-- CHANGELOG.md -->
### Changed

- **BREAKING:** Local data is stored in database schema version 3; the database is migrated on first start and can no longer be opened by 2.x afterwards

<!-- RELEASE_NOTES.md -->
### Upgrade Notes

- **Data migration** – Your data is converted automatically on first start. Export a backup beforehand: after the migration, version 2.x can no longer open it.
```

## Beispiel: Pre-Releases beim finalen Release zusammenfassen

Vorher:

```markdown
## [Unreleased]

### Fixed

- Sync no longer stalls on slow connections

## [1.3.0-rc02] - 2026-11-10

### Changed

- Offline mode also caches images

### Fixed

- Offline mode lost changes made while the app was in the background

## [1.3.0-rc01] - 2026-11-03

### Added

- Offline mode: lists can be edited without a connection and sync later
- Experimental CSV export

### Fixed

- Crash when opening an empty list

## [1.2.0] - 2026-10-01
```

Annahme: Der CSV-Export wurde in `rc02` wieder entfernt, der Absturz bei leeren Listen bestand schon in `1.2.0`, das Hängen der Synchronisation erst seit `rc01`.

Nachher:

```markdown
## [Unreleased]

## [1.3.0] - 2026-11-17

### Added

- Offline mode: lists and images are available without a connection, and changes sync later

### Fixed

- Crash when opening an empty list

## [1.2.0] - 2026-10-01
```

- „Offline mode also caches images“ ist in den `Added`-Eintrag eingearbeitet.
- Die beiden Offline- bzw. Sync-Fixes entfallen: Die Fehler gab es in `1.2.0` nicht.
- Der CSV-Export entfällt ganz, weil er im Zyklus kam und wieder ging.
- Der Absturz-Fix bleibt: Nutzer von `1.2.0` hatten den Fehler.

## Zuordnung Commit-Typ → Kategorie

Orientierung; maßgeblich ist, was die Änderung für Nutzer bedeutet.

| Commit-Typ | CHANGELOG | RELEASE_NOTES |
|---|---|---|
| `FEATURE` | Added (Changed bei Erweiterung) | New Features / Improvements |
| `BUGFIX` | Fixed (Security, wenn sicherheitsrelevant) | Fixes (zusammengefasst) / Security |
| `PERF` | Changed | Improvements, wenn spürbar |
| `REVERT` | betroffenen Eintrag entfernen oder korrigieren | ebenso |
| `REFACTOR`, `STYLE`, `TEST`, `DOCS`, `CI`, `CHORE` | kein Eintrag | – |
| `BUILD` | nur wenn für Nutzer sichtbar → Changed | – |
| Wegfall / Abkündigung | Removed / Deprecated | Upgrade Notes |
| Breaking Change (jeder Typ) | Eintrag beginnt mit `**BREAKING:**` | Upgrade Notes mit Migrationsweg |
