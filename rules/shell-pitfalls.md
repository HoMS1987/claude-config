# Shell-Fallen: Befehl meldet Erfolg und hat seine Arbeit nicht getan

## Backticks in Argumenten in doppelten Anführungszeichen

In `git commit -m "…"`, `gh pr create --title "…" --body "…"` und Ähnlichem führt die Shell den Text zwischen Backticks aus und setzt die (leere) Ausgabe ein. Das Wort verschwindet ohne Fehlermeldung.

- Sicher: `git commit -F <datei>`, `--body-file`, Heredoc mit Anführungszeichen (`<<'EOF'`), einfache Anführungszeichen.
- Nicht sicher: doppelte Anführungszeichen, Heredoc ohne Anführungszeichen.
- Nach dem Senden das Ergebnis zurücklesen (`git log -1 --format=%B`, `gh pr view`).

## Eine Pipe verschluckt den Exit-Code

Der Exit-Code einer Pipe kommt vom **letzten** Glied. `cmd | tail`, `| head`, `| grep` melden ihren eigenen Erfolg; ein `||`-Fallback danach hängt am Filter, nicht am Befehl.

- Lange Ausgabe in eine Datei schreiben, dann `tail` auf die Datei.
- Oder `${PIPESTATUS[0]}` prüfen bzw. `set -o pipefail` setzen.
- Schritte mit Wirkung (Migration, Deploy) ohne Pipe ausführen und bei Fehler abbrechen.

## `pkill -f <muster>` trifft die eigene Shell

`pkill -f` vergleicht die ganze Kommandozeile jedes Prozesses, auch der Shell, die den Aufruf ausführt. Steht das Muster im selben Bash-Block, beendet sich der Aufruf selbst (Exit 144, keine Ausgabe). Dasselbe gilt für `pgrep -f` in Warteschleifen: Die Schleife findet sich selbst und endet nie.

- Eigene Hintergrund-Tasks über ihre Task-ID beenden.
- Fremde Prozesse: PID mit `pgrep` holen, dann `kill <pid>`; oder `pgrep -x <name>`.
- Prozesse beenden ist eine destruktive Aktion (siehe `destructive-actions-confirmation.md`).

## `grep -r` sieht nicht alles

- `grep -r` folgt keinen Symlinks (`-R` schon). Je nach Umgebung respektiert `grep` auch `.gitignore` und überspringt ausgeschlossene Pfade ohne Warnung (`type grep` zeigt, ob es eine Funktion ist).
- `git grep` sieht keine verschachtelten Repositories.
- Vor einer Aussage „kommt nirgends vor“: Positivkontrolle (siehe `verify-before-assert.md`), im Zweifel `find … | xargs grep`.
