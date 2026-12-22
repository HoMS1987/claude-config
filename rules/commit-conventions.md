# Commit- und Branch-Konvention

## Commit-Message

Erste Zeile: Typ in eckigen Klammern, optional die Issue-Nummer, dann eine
Beschreibung, die das Ergebnis der Analyse nennt — nicht das Symptom.

```
[TYPE] [#Issue] Beschreibung
```

```
# ❌ FALSCH
[BUGFIX] Average does not work

# ✅ RICHTIG
[BUGFIX] [#42] Average calculation handles empty series instead of dividing by zero
```

Weitere Zeilen (Body) erklären bei Bedarf das Warum. Für Bugfixes gilt
zusätzlich das Format aus dem Skill `bugfix-tdd-first` (Cause, 5-Why, Test).

## Sprache

Commit-Nachrichten (Betreff und Body) werden **immer auf Englisch** verfasst,
auch wenn Doku, Code-Kommentare oder die Unterhaltung deutsch sind. Bereits
vorhandene deutsche Commits werden nicht umgeschrieben. In fremden Repositories
gilt deren Sprache (siehe `third-party-repositories.md`).

## Typen

| Typ | Wofür | Branch |
|-----|-------|--------|
| `FEATURE` | Neue Funktion oder deutliche Erweiterung | `feature/<issue>-<slug>` |
| `BUGFIX` | Fehlerbehebung | `bugfix/<issue>-<slug>` |
| `DOCS` | Nur Dokumentation (README, Kommentare) | `docs/…` |
| `STYLE` | Formatierung ohne Logikänderung | `style/…` |
| `REFACTOR` | Strukturverbesserung ohne neues Verhalten | `refactor/…` |
| `PERF` | Performance-Verbesserung | `perf/…` |
| `TEST` | Tests hinzufügen oder ändern | `test/…` |
| `CHORE` | Wartung, Abhängigkeiten aktualisieren | `chore/…` |
| `CI` | CI/CD-Konfiguration, Dockerfiles, Deploy-Skripte | `ci/…` |
| `BUILD` | Build-System, NuGet-/npm-Pakete, Compiler-Flags | `build/…` |
| `REVERT` | Macht einen früheren Commit rückgängig | `revert/…` |

Ohne Issue entfällt die Nummer im Branch-Namen (`feature/<slug>`).

## Ablauf

1. Branch vom Ziel-Branch abzweigen (siehe `pull-requests.md`)
2. Vor dem PR den Ziel-Branch per `git rebase` nachziehen — lineare Historie
3. PR als **Squash-Merge** abschließen: ein Commit pro Branch im Ziel-Branch

## Inhalt prüfen, nicht den Hash

`git commit` liefert einen Hash, sobald *irgendetwas* gestaged war. Der Hash sagt nichts über den Inhalt.

- Nach jedem Commit `git show --stat --format="" HEAD` und `git status --porcelain` ansehen.
- `git stash pop` stellt den Index nicht wieder her; der nächste Commit enthält dann nur, was vorher gestaged war. Nach `pop` immer `git status` lesen, besser `git stash pop --index`.
- Commit-Nachrichten mit `-F <datei>` oder Heredoc mit Anführungszeichen übergeben, nicht mit `-m "…"` (Backticks, siehe `shell-pitfalls.md`).
