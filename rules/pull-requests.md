# Pull Requests

## Ziel-Branch

PRs gehen gegen `dev`, nicht gegen `main`/`master` — `main` ist nur für
fertige Releases.

**Vorgehen:** Vor dem Erstellen prüfen, ob ein `dev`-Branch auf dem Remote
existiert (`git ls-remote --heads origin dev`). Falls ja → Base `dev`.
Falls nicht → Default-Branch des Repositories.

## Sprache

Titel und Beschreibung von PRs werden **immer auf Englisch** verfasst, ebenso
Review-Kommentare in PRs. Die Prinzipien aus `adler-communication-style.md`
gelten sinngemäß auch auf Englisch. In fremden Repositories gilt deren Sprache
(siehe `third-party-repositories.md`).

## Titel und Beschreibung

Titel und Beschreibung fassen den **gesamten Branch-Diff** gegenüber dem
Base-Branch zusammen — nicht nur den zuletzt erstellten Commit.

**Vorgehen:** Vor `gh pr create` immer

```bash
git log <base>..HEAD --reverse --oneline
git diff <base>...HEAD --stat
```

ansehen und Titel/Beschreibung am vollständigen Umfang ausrichten.

Für den Text der Beschreibung gilt `adler-communication-style.md`.

## Vor dem Öffnen und vor dem Merge

- **Serverstand messen:** Der PR zeigt den Stand auf dem Remote, nicht den lokalen. `git rev-parse HEAD` mit `git ls-remote --heads origin <branch>` vergleichen, sonst beschreibt der Text eine Korrektur, die der Diff nicht enthält.
- **Squash-Titel = PR-Titel:** Die Commit-Titel des Branches landen nicht in der Historie. Der PR-Titel folgt deshalb der Commit-Konvention (`[TYPE] …`).
- **PR-Text als Commit-Body:** Beim Squash-Merge die PR-Beschreibung als Commit-Nachricht übernehmen und vorher frisch lesen: Stehen noch Zahlen, Zustände oder offene Punkte von vor den Korrekturen darin? Nach dem Merge ist der Text nicht mehr korrigierbar.
- **Issue schließen:** GitHub wertet `closes #<N>` nur in PRs gegen den **Default-Branch** aus. Bei PRs gegen `dev` (wenn `main` Default ist) passiert beim Merge nichts. Dann das Schlüsselwort trotzdem eintragen (es wirkt beim späteren Release-PR nach `main`, wenn es dort wiederholt wird) oder das Issue nach dem Merge von Hand mit Verweis auf den PR schließen. Nach dem Merge prüfen, ob das Issue wirklich geschlossen ist.
