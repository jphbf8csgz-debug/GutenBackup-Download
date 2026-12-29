# GutenBackup 1.24.0 (Beta)

Build 71. GoPro-Karten liegen jetzt bei den anderen Kameras, eigene Ordnerstrukturen lassen sich als Vorlage sichern, und zwei Fehler sind behoben. GutenBackup ist weiter eine Beta, siehe „Noch offen“.

SHA-256 der DMG:
`ed62d9d68a03482a0daadde6392a2ce97ab2ceda76d1de237b19a6f168dbc2d0`

## Das Wichtigste zuerst

- **Neue Projekte:** GoPro-Karten landen von Haus aus in der Ordnerstruktur des Projekts, nicht mehr in einem eigenen GoPro-Ordner.
- **Laufende Projekte:** Es ändert sich nichts an vorhandenen Ordnern. Liegen schon GoPro-Karten in einem Projekt, geht es dort weiter.
- **Töne:** Die App gibt keine Signaltöne mehr aus. Schau nach einer Kopie also auf die Anzeige.
- **Benutzerhandbuch:** Zum ersten Mal gibt es ein Handbuch als PDF, von der ersten Karte bis zum abgeschlossenen Drehtag.

## Neu

### GoPro-Karten in der Projektstruktur

Bisher bekam jede GoPro-Karte einen eigenen Ordner nach Aufnahmedatum. Jetzt liegt sie dort, wo auch die anderen Kameras des Projekts liegen, auf jedem Laufwerk nach dessen Struktur.

| | Ordner |
|---|---|
| Bisher | `01_Video/GoPro/2026-10-30/A001` |
| Jetzt, zum Beispiel | `01_Video/DT01/Strand_01/Boot` |

- Die Clip-Namen bleiben, wie sie waren, zum Beispiel `A001_C001_301026`. Das Aufnahmedatum steht nur noch dort. Steht ein Tag im Ordner, ist es wie bei den anderen Kameras der Drehtag oder Kopiertag.
- Legst du Ordner nach Roll an, heißt die Roll einer GoPro dort `GoPro_A001`. So teilt sie sich nie einen Ordner mit Kamera A.
- Kopierst du dieselbe Karte an einem späteren Tag noch einmal, bleibt es bei Ordner und Nummern der ersten Kopie.
- Wenn du lieber beim eigenen GoPro-Ordner bleibst: „Projekteinstellungen“ → „Ordner & Namen“ → „GoPro-Karten: Ordner“. Nach der ersten Kopie ist die Wahl fest.
- Hast du die GoPro-Ordner früher selbst angepasst, bleibt deine Einstellung.

### GoPro-Seite in den Projekteinstellungen

Das Fenster „GoPro Multi-Cam Ingest“ gibt es nicht mehr. Alles daraus steht im Tab „GoPro“ der Projekteinstellungen, der sich auch mit ⇧⌘G öffnet.

- Je Projekt gelten die Wahl der Ordner und die eigenen Tokens.
- Für alle Projekte gelten weiter Kamera-IDs, Clip-Namen, Zähler, Presets und die Automatik beim Einstecken.
- Auch in einem gesperrten Projekt kannst du Karten zuordnen und in die Queue legen.

### Ordner-Vorlagen

Unter „Ordner & Namen“ gibt es den Knopf „Vorlagen“. Damit sicherst du eine fertig eingerichtete Ordnerstruktur und lädst sie im nächsten Projekt.

- Gesichert werden die Projektordner mit Reihenfolge und Nummerierung, die Unterordner für Kamera und Ton, die Ablage der Proxies und eigene Tokens, die in den Ordnern vorkommen.
- Clip-Namen, Projektname, Kunde, Ziele, Kameras und Abläufe bleiben unberührt.
- Laden geht nur vor der ersten Kopie, damit eine laufende Struktur nicht durcheinandergerät. Sichern geht immer.
- Auf deinen Laufwerken wird dabei nichts angelegt, umbenannt oder verschoben.
- Die vier fertigen Vorlagen, zum Beispiel „Film / Commercial“, sind aus dem Menü „…“ hierher umgezogen.

### Spendenfenster

GutenBackup kostet nichts und bleibt ohne Spende voll nutzbar. Ein Fenster fragt „Was ist dir GutenBackup wert?“.

- Bei einer neuen Installation kommt es nach dem Willkommensfenster, danach beim Start alle 60 Tage. Wer die App schon benutzt, sieht es nach 60 Tagen zum ersten Mal.
- Nach „Unterstützen“ oder „Schon gespendet“ ist 180 Tage Ruhe.
- Während einer Kopie erscheint es nie.

### Benutzerhandbuch als PDF

`GutenBackup-1.24.0-Benutzerhandbuch.pdf` liegt neben der DMG. Auf 23 Seiten beschreibt es Einrichtung, Offload, Verifizierung und Kartenfreigabe, NAS, Tagesabschluss, Abläufe, Proxies und Dailies, dazu Tokens, Kommandozeile, Fehlerbehebung und Tastenkürzel.

## Korrekturen

- **„Geprüft ✓“ ohne erreichbare Kopie:** War das NAS im Projekt ausgeschaltet, stand unter „Medien“ grün „Geprüft ✓“, auch wenn die einzige Kopie auf einem nicht verbundenen NAS lag. Jetzt steht dort „Offline“. Rolls und Drehtage, deren Laufwerke alle fehlen, bekommen kein grünes Häkchen mehr.
- **Laufwerke mit eigenen Ordnern:** Tokens wie `{Client}` standen im Namen der Projektordner wörtlich auf der Platte. Jetzt wird der Wert eingesetzt. In Projekten, in denen schon kopiert wurde, bleiben die bisherigen Namen, damit alle Clips gefunden werden.

## Geändert

- **Keine Töne mehr:** Alle Signaltöne und der Schalter „Mit Ton“ sind weg. Meldungen und Mitteilungen bleiben sichtbar. Den Ton von Push-Mitteilungen bestimmt weiter dein Handy.

## Tests

- Voller automatischer Lauf: 895 Tests bestanden, keiner fehlgeschlagen oder übersprungen. Danach kamen nur noch die Korrektur der Tokens und die Spendenerinnerung dazu, dafür liefen die betroffenen Tests noch einmal.
- 15 Störfälle bestanden, darunter ein NAS, das wegfällt oder voll ist. Geprüft mit Disk-Images statt echter Laufwerke.
- GoPro-Karten sind mit nachgebauten Karten durchgespielt und die Kopien per Prüfsumme verglichen.
- Die fertige Version wurde von Hand ausprobiert. Einzelne Ergebnisse sind nicht festgehalten.

## Installation und Update

Die Installation steht Schritt für Schritt in der [README](README.md#installation).

Beim Update:
1. Laufende Kopien abwarten und GutenBackup beenden.
2. DMG öffnen, GutenBackup in „Programme“ ziehen und die alte Version ersetzen.
3. Beim ersten Start muss macOS die App wieder erlauben. Fragt macOS nach einem gespeicherten Schlüssel, hilft es, ihn einmal neu einzutragen.

Projekte und Einstellungen bleiben erhalten.

## Bekannt

Kann in seltenen Fällen mehr sagen, als bewiesen ist:
- Listen aus 1.22.1 und älter verraten nicht, ob eine Kopie nur nach Größe geprüft wurde. Hast du damals „nur Dateigröße“ benutzt, prüfe diese Ordner einmal mit „Ordner mit MHL prüfen“.
- Begleitdateien über 768 KB von Karten, die vor 1.22.0 kopiert wurden, werden auf dem NAS nur in Stichproben verglichen, wenn du sie selbst dorthin legst.

Geht in die sichere Richtung oder betrifft nur die Anzeige:
- Scheitert FFmpeg an einem Clip, gilt er mit eigener Bitrate als fehlgeschlagen. Mit „Automatisch“ gibt es noch einen Ersatzweg.
- Ältere Versionen können ein Format mit eigener Bitrate nicht lesen und nehmen ein anderes.
- Liegt auf dem NAS eine von Hand abgelegte Datei mit falschem Inhalt, kann sie den Abgleich anhalten. Die App nennt sie und überschreibt sie nicht. Leg sie beiseite und starte neu.
- Bringt „Drehtag abschließen“ ältere Karten erst noch aufs NAS, meldet die Tagesprüfung davor, dass sie fehlen. Beim nächsten Abschließen ist das weg.
- Ist ein Ziel zu klein, steht bei der Karte „Noch nicht kopiert“, auch wenn alle Clips auf dem anderen Shuttle liegen.
- Mit „Gesammelt im Projekt-Proxy-Ordner“ landen später erzeugte Proxies neben den Clips, wenn nur eine weitere Kopie angeschlossen ist, also weder Shuttle noch NAS.
- Heißt der Projektordner auf dem Shuttle „x2“ und das Projekt „X2“, gelten Clips als fehlend, und das NAS bleibt gelb.
- Mit „nur Dateigröße“ bleiben NAS und Tagesabschluss gelb, bis der NAS-Ordner mit MHL geprüft ist.
- Schlüssel für Push und Web-Uploads können nach einem Update weiter eine Abfrage auslösen, weil die App ohne Apple-Zertifikat signiert ist. Auf einem anderen Mac muss sie aus demselben Grund beim ersten Start von Hand erlaubt werden.
- Nach einem abgezogenen Shuttle kann eine Kopie auf „Pausiert“ stehen bleiben. Ein weiterer Versuch macht sie fertig.
- Fehlt beim Kopieren ein Shuttle, auf dem schon eine fremde Datei mit gleichem Namen liegt, können Clips danach auf allen Shuttles „_02“ heißen oder doppelt liegen.
- „Karten fehlen noch“ bleibt stehen, wenn das genannte Shuttle nie wiederkommt.
- Wechselst du im Projekt die Art der Prüfsumme, können Begleitdateien als fehlend gelten, obwohl sie auf dem NAS liegen.
- Bei Skripten und hochgeladenen Dailies kann die App nicht erkennen, ob das schon passiert ist. Der Knopf „Drehtag abschließen“ bleibt dann, bis du den Tag abschließt.
- Ohne Ablauf und ohne verbundenes NAS zählt offenes Material fürs NAS nicht für den Knopf.
- Kopierst du eine Karte noch einmal, weil eine Kopie beschädigt ist, legt die App die gute Datei mit „_02“ daneben. Die beschädigte bleibt liegen, bis du sie entfernst.
- Eine von Hand abgebrochene Karte ist nach einem Neustart nicht mehr in der Queue und zählt dann nicht mehr als offen.
- Dass eine ausgeworfene Karte rot ist, merkt sich die App nur bis zum Beenden. Unter „Medien“ bleibt der Schaden stehen.
- Wird ein Abgleich mit dem NAS unterbrochen, beginnen große Dateien ohne passende Prüfsumme, zum Beispiel Proxies, wieder von vorn.
- Hast du die Art der Prüfsumme gewechselt und wird danach eine Kopie auf dem Shuttle beschädigt gefunden, kann die App bei diesem Clip auf dem NAS nur Größe und MHL-Eintrag ansehen. Vergleiche ihn dann selbst mit einer guten Kopie.
- Sind die Karten auf die Shuttles verteilt, muss die Shuttle-Rotation im Projekt an sein.
- Liegt ein Proxy schon ohne Ton auf dem NAS und bekommt danach Ton, kommt er als zweite Datei mit „_02“ dazu. Auf dem NAS wird nichts überschrieben.
- ProRes RAW kann die App nicht umwandeln. Es entsteht kein Proxy, die Meldung nennt jetzt den Grund.
- Der Player wendet eine gewählte LUT auch auf ProRes RAW an, das Bild sieht dann falsch aus.
- Zwei Zielordner auf derselben Festplatte zählen beim Entfernen als ein Laufwerk.

Neu in 1.24.0:
- Kommen auf eine schon kopierte, nicht formatierte GoPro-Karte neue Clips dazu, gehen sie in den Ordner des ersten Tages.
- Ist ein Laufwerk mit einem GoPro-Ordner nicht verbunden und kennt dieser Mac den Ordner nicht, geht eine GoPro-Karte in die Projektstruktur.
- Beim Überfahren einer GoPro-Karte mit der Maus steht die Roll als „A001“ da, im Ordner heißt sie „GoPro_A001“.
- In einem Projekt ohne Kopien aus einer älteren Version werden Tokens auf Laufwerken mit eigenen Ordnern erst eingesetzt, wenn du diese Ordner einmal änderst.
- Mit eingeschaltetem NAS bleibt „NAS ✓“ unter „Medien“ stehen, auch wenn das NAS gerade nicht verbunden ist.

## Noch offen

Das ist noch nicht oder nicht vollständig geprüft:
- Kopieren, NAS-Kopie und Tagesabschluss mit echten Kamerakarten, echten Shuttles und einem echten NAS, auch mit großen Datenmengen.
- GoPro-Karten aus einer echten Kamera.
- Die Projektsperre nach der ersten Kopie mit echter Karte, echtem Shuttle und NAS.
- Eine SSD genau beim Schreiben abziehen. Mit einem Disk-Image ist es geprüft.
- Echte Uploads ins Netz und das Auswerfen einer echten Karte.
- Reports und ALE in Resolve oder Avid einlesen.
- Proxies mit eigener Bitrate aus echtem Kameramaterial, in H.264 und bei fertigen Dailies.
- „Skript hinzufügen…“ mit der Dateiauswahl und das Einfügen des Skript-Schritts im Ablauf-Editor.
- Log-Umrechnung mit weiteren Kameras und ein Drehtagwechsel über eine echte Nacht.
