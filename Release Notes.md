# GutenBackup 1.23.2 (Beta)

Build 70. Erste Version in diesem Repository. Die App ist eine Beta, siehe „Noch offen“.

SHA-256 der DMG:
`42d73dbb80fcdf033cf61dff0667fbd9af5bf0599f374a0b994e7f668ca641e7`

## Korrekturen

- **Shuttle entfernen:** Die Rückfrage zählte eine Kopie als Sicherung, die schon als beschädigt erkannt war, wenn ihr Laufwerk gerade nicht angeschlossen war. Jetzt zählt sie nicht mehr. Dasselbe gilt für Kopien aus älteren Listen, von denen nur die Größe bekannt ist, und auf angeschlossenen Laufwerken für solche, die nur gefunden wurden.
- **„Kann ausgeworfen werden“** steht bei einer Karte nur noch, wenn die App weiß, dass alles auf allen heutigen Zielen liegt. Wurde nur die Dateigröße geprüft, steht es gelb und mit diesem Zusatz da.
- **`gutenbackup-cli offload`** endet mit Exit-Code 3, wenn ein Ziel fehlt oder Dateien auf der Karte nicht lesbar waren, und mit 4, wenn nur die Reports scheitern. Unbekannte oder unvollständige Angaben werden abgewiesen, bevor etwas kopiert wird. Skripte mit Tippfehlern, die bisher liefen, brechen jetzt ab. Auch die Ziele sind während der Kopie gegen Auswerfen gesperrt.
- **MHL prüfen:** Zeigt ein Eintrag auf eine Datei außerhalb des Ordners, wird sie nicht angefasst. Die Prüfung meldet das und ist nie grün.
- **Projekte von einem Laufwerk** bringen keine zusätzlichen Report-Ordner eines anderen Macs mehr mit. Eigene bitte in den Projekteinstellungen neu eintragen.
- **BRAW-Proxies:** Hängt ein Clip, endet sein Proxy nach etwa 30 Sekunden als fehlgeschlagen, statt alles aufzuhalten.
- **Skripte:** Beim Abbruch und bei Zeitüberschreitung enden auch Programme, die das Skript gestartet hat.
- **Schlüssel für Push und Uploads** werden beim Speichern neu angelegt. Fragt macOS nach einem Update danach, hilft es, den Schlüssel einmal neu einzutragen.
- Ungültige Upload-Adressen und beschädigte Zeilen in der Datenbank für Zwischenstände bringen die App nicht mehr zum Absturz.

## Tests

- 1.23.2 wurde von Hand ausprobiert. Einzelne Ergebnisse sind nicht festgehalten, und ein voller automatischer Testlauf fehlt für diese Version.
- Der letzte festgehaltene volle Lauf war bei 1.23.0: 858 Tests bestanden.

## Installation

Steht in der [README](README.md#installation). Beim Update GutenBackup vorher beenden und die alte Version in „Programme“ ersetzen.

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

## Noch offen

Das ist noch nicht oder nicht vollständig geprüft:
- Kopieren, NAS-Kopie und Tagesabschluss mit echten Kamerakarten, echten Shuttles und einem echten NAS, auch mit großen Datenmengen.
- Die Projektsperre nach der ersten Kopie mit echter Karte, echtem Shuttle und NAS.
- Eine SSD genau beim Schreiben abziehen. Mit einem Disk-Image ist es geprüft.
- Echte Uploads ins Netz und das Auswerfen einer echten Karte.
- Reports und ALE in Resolve oder Avid einlesen.
- Proxies mit eigener Bitrate aus echtem Kameramaterial, in H.264 und bei fertigen Dailies.
- „Skript hinzufügen…“ mit der Dateiauswahl und das Einfügen des Skript-Schritts im Ablauf-Editor.
- Log-Umrechnung mit weiteren Kameras und ein Drehtagwechsel über eine echte Nacht.
