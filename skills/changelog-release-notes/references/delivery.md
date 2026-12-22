# Auslieferung

Die Dateien nützen nur, wenn ihr Inhalt dort ankommt, wo Nutzer ihn lesen.

## Abschnitt einer Version ausschneiden

Ein Abschnitt reicht von `## [<version>]` bis zur nächsten `## [`-Überschrift. Mit `awk` (Git Bash, Linux, macOS):

```bash
version=1.3.0
awk -v v="$version" '
  index($0, "## [" v "]") == 1 { on = 1; next }
  on && /^## \[/ { exit }
  on { print }
' RELEASE_NOTES.md > release-text.md
```

Enthält `release-text.md` danach nichts außer Leerzeilen (`grep -q "[^[:space:]]" release-text.md` schlägt fehl), fehlt der Abschnitt oder ist leer. Dann abbrechen statt ein Release ohne Text anzulegen.

## GitHub-Releases

| Release | Text | Befehl |
|---|---|---|
| Pre-Release | Abschnitt aus `CHANGELOG.md` | `gh release create v1.3.0-rc.1 --prerelease --notes-file release-text.md` |
| final, Anwendung | Abschnitt aus `RELEASE_NOTES.md`, darunter ein Link auf `CHANGELOG.md` am Tag | `gh release create v1.3.0 --notes-file release-text.md` |
| final, Library | Abschnitt aus `CHANGELOG.md` | ebenso |

Die Pre-Release-Seiten bleiben bestehen, auch wenn der CHANGELOG die Pre-Release-Abschnitte beim finalen Release zusammenfasst. Wer die Zwischenstände braucht, findet sie dort.

## Android (Google Play)

- Der Text „What's new“ eines Releases kommt aus dem Abschnitt der Version in `RELEASE_NOTES.md`, gekürzt auf Highlights und die wichtigsten Einträge. Die Play Console begrenzt die Länge je Sprache, nach Drittquellen auf 500 Zeichen inklusive Leerzeichen und Zeilenumbrüchen (in der Console prüfen).
- Ohne Markdown einfügen: Überschriften entfallen, Aufzählungen als `•` oder `-`.
- Test-Tracks (intern, geschlossen, offen) bekommen den Pre-Release-Text aus dem CHANGELOG, in Nutzersprache umformuliert.
- Mit fastlane liegt der Text unter `fastlane/metadata/android/<locale>/changelogs/<versionCode>.txt`. Diese Datei aus `RELEASE_NOTES.md` erzeugen, nicht von Hand pflegen.
- Weitere Sprachen sind Übersetzungen des englischen Abschnitts; `RELEASE_NOTES.md` bleibt die Quelle.

## Anwendungen mit Installationspaket

Bei Desktop-Anwendungen gehören beide Dateien ins Release-Paket (Archiv, Installer), neben die ausführbare Datei. Für .NET in der `.csproj`:

```xml
<ItemGroup>
  <None Include="..\CHANGELOG.md" Link="CHANGELOG.md" CopyToOutputDirectory="PreserveNewest" />
  <None Include="..\RELEASE_NOTES.md" Link="RELEASE_NOTES.md" CopyToOutputDirectory="PreserveNewest" />
</ItemGroup>
```

## Libraries (NuGet)

- `CHANGELOG.md` ins Paket legen (`Pack` = `true`, `PackagePath` = `\`), ohne `CopyToOutputDirectory`: Sonst überschreibt die Datei den CHANGELOG der Anwendung, die die Library nutzt.
- `<PackageReleaseNotes>`: kurzer Hinweis plus Link auf `CHANGELOG.md` am Tag der Version.

## Prüfung in der CI (optional)

Wo ein Workflow Releases erzeugt, prüft er vor dem Tag bzw. Release:

1. `CHANGELOG.md` enthält einen nicht leeren Abschnitt `## [<version>]`.
2. Bei einer finalen Version enthält auch `RELEASE_NOTES.md` einen, und der CHANGELOG enthält keinen Abschnitt `## [<version>-…]` mehr (die Pre-Releases sind zusammengefasst).

Fehlt etwas, bricht der Lauf mit einer klaren Meldung ab, und es entsteht kein Release.
