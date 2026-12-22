# Tests: Ein Test muss scheitern können

Ein Test, der nicht rot werden kann, versteckt Fehler und sieht trotzdem wie ein Beweis aus.

## Rot-Probe

- Jeder neue oder reparierte Test wird **einmal rot gesehen**: den Fehler herbeiführen (Code-Zeile entfernen, Konstante einsetzen) und beobachten, dass genau dieser Test fehlschlägt.
- Er muss aus dem richtigen Grund scheitern: an der Assertion, nicht an Absturz, Timeout oder Setup-Fehler. Den **Namen** des roten Tests lesen, nicht nur den Exit-Code der Suite.
- Leitfrage für Schreiben und Review: *Welche falsche Implementierung würde meine Tests bestehen?*

## Was den Test wirkungslos macht

- **Nachgebaute Logik:** Der Test importiert die Produktivfunktion. Baut er sie im Test nach, prüft er nur seine eigene Kopie. Ein Double ersetzt Abhängigkeiten, nie die Logik.
- **Ein Double, das nicht scheitern kann:** Es muss auch Fehler und Verzögerung liefern können, sonst bleibt der Fehlerpfad ungeprüft.
- **Zu arme Testdaten:**
  - eine zweite Instanz mit eigenen Daten, die unberührt bleiben muss (sonst besteht ein fehlender Filter)
  - zwei Datensätze je Art (sonst besteht `First()`/`Take(1)`)
  - übernommene Werte, die vom Default abweichen (sonst besteht eine hart codierte Konstante)
  - Werte, die in der Realität unabhängig sind, im Fixture nicht gleich setzen (Schlüssel und Index, ID und Position)
- **Summen statt Objekt:** Auf das eine Objekt prüfen, um das es geht, nicht auf eine Anzahl, die ein Nachbar allein schon erfüllt.

## Rote Tests

- Einen fehlschlagenden Test erst verstehen: Was behauptet er, stimmt die Erwartung noch? Dann eins von drei: Code reparieren, Test an eine bewusst geänderte Erwartung anpassen (im Commit begründen), oder löschen, nur mit Beleg, dass er nichts prüft, und mit Antwort, was die Lücke danach abdeckt.
- Verboten: `Skip`, Auskommentieren, Assertion abschwächen.
- Flakiness ist ein Fehler, kein Umstand. Ursache meist geteilter Zustand zwischen parallelen Tests. Mit Isolation reparieren, nicht mit Wiederholung.
- Solange ein Test rot ist, wird nichts nach `dev` oder `main` gemergt.

## Was ausgeliefert wird, wird getestet

- E2E und Bundle-Eigenschaften gegen den Produktions-Build, nicht gegen den Dev-Server.
- Ein Akzeptanzkriterium, das niemand prüfen kann, wird umformuliert oder als „nicht prüfbar“ markiert, nicht abgehakt.
