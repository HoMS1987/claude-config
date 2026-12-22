---
paths:
  - "**/*.md"
  - "**/README*"
  - "**/docs/**"
---

# Dokumentations-Standards

## Markdown-Konventionen

- **Keine horizontalen Linien** (`---`) verwenden — Überschriften statt Trennlinien
- **Keine harten Zeilenumbrüche** im Fließtext: ein Absatz, eine Zeile. Harte Umbrüche brechen in Issues, PRs und Chat an falschen Stellen um und erzeugen bei jeder Änderung große Diffs. Bestehende Dateien werden nicht nur dafür umformatiert.

## README auf GitHub: immer Englisch

- Liegt ein Repository auf GitHub, ist das `README.md` **immer auf Englisch**, auch wenn die übrige
  Doku (`docs/`, ADRs) oder die Oberfläche deutsch ist.
- Ein bestehendes deutsches README wird beim nächsten Anfassen vollständig übersetzt, nicht gemischt.

- In fremden Repositories gilt stattdessen deren Sprache (siehe `third-party-repositories.md`).

## Code-Dokumentation

- XML-Kommentare für öffentliche APIs
- README.md pro Projekt: Beschreibung, Setup, Beispiele, Limitationen

## Architektur-Dokumentation

- `docs/architecture.md` für Architekturbeschreibung
- API-Dokumentation mit Swagger/OpenAPI
- Datenbank-Schema-Dokumentation
