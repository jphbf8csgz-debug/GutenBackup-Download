# GutenBackup 1.26.0 (Beta)

Build 73. Ein nicht lesbarer Kartenstand gibt keine Karte mehr frei, einzelne Karten lassen sich aus der Queue entfernen, und Rückfragen und Wörter sind überall gleich. GutenBackup ist weiter eine Beta, siehe „Noch offen“.

SHA-256 der DMG:
`b8e461f3e22df53e49ae44d23e6b3acf50e228b5d5378a0f035a4c57c259a9ef`

## Wichtig, wenn du von 1.25.0 oder älter kommst

Zu jeder Karte merkt sich der Mac, was kopiert und was nicht lesbar war. Konnte die App diesen Stand selbst nicht lesen, zum Beispiel nach einem Plattenfehler, tat sie so, als gäbe es ihn nicht. War auf der Karte ein Clip nicht lesbar und ist er inzwischen von ihr verschwunden, konnte sie dadurch fälschlich „Karte kann formatiert werden“ zeigen. Ab 1.26.0 bleibt die Karte gesperrt, und die App sagt warum.

## Neu

- **Einzelne Karten aus der Queue entfernen:** über „…“ an der Karte, außer sie läuft oder hat noch offene Schritte. Ist sie nicht vollständig kopiert, fragt die App vorher nach.
- **Hinweis auf nicht lesbare Kartenstände:** Er steht oben auf der Hauptseite. Ist die Datei wirklich kaputt, kannst du sie nach einer Rückfrage abhaken. Sie bleibt dann unter anderem Namen liegen.

## Einheitlicher

- **Löschen fragt immer nach,** jetzt auch bei Abläufen, Kameras, Skripten, Watch-Foldern und Zugangsdaten. Return bricht ab.
- **Gleiche Wörter auf allen Seiten:** „Karte kann formatiert werden“, „Abbrechen…“ und „geprüft“.
- „Queue“ im Menü liegt auf ⇧⌘U.

## Korrekturen

- **Nicht lesbarer Kartenstand:** Karte, Roll, Drehtag und NAS werden nicht grün, solange er nicht geklärt ist. Ein Ablauf über die Kommandozeile endet mit Fehlercode, wenn es diese Karte betrifft.
- **Nie kopierte Dateien** bleiben auch nach einem halben Jahr bekannt. Bisher räumte die App diesen Stand nach 180 Tagen weg.

## Tests

- Voller automatischer Lauf: 1039 Tests bestanden, keiner fehlgeschlagen oder übersprungen.
- Alle 16 festen Störfälle mit Test-Images bestanden, zum Beispiel Karte gezogen, Shuttle ausgefallen, Programm abgeschossen, NAS weg oder voll.
- Mit echten Karten, Shuttles und NAS lief zuletzt die 1.25.0.

## Installation und Update

Die Installation steht Schritt für Schritt in der [README](https://github.com/jphbf8csgz-debug/GutenBackup-Download#installation).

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
- Ist ein Ziel zu klein oder die Kopie dort nur angefangen, steht bei der Karte „Noch nicht kopiert“, auch wenn alle Clips auf dem anderen Shuttle liegen.
- Fehlt auf einem angeschlossenen Shuttle nur der Projektordner, steht dort „Ziel nicht erreichbar“.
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

Seit 1.24.0:
- Kommen auf eine schon kopierte, nicht formatierte GoPro-Karte neue Clips dazu, gehen sie in den Ordner des ersten Tages.
- Ist ein Laufwerk nicht verbunden, dessen GoPro-Ordner dieser Mac nicht kennt, geht eine GoPro-Karte in die Projektstruktur.
- Beim Überfahren einer GoPro-Karte steht die Roll als „A001“ da, im Ordner heißt sie „GoPro_A001“.
- Hat ein einzelnes Laufwerk eigene Ordner, werden Tokens wie {Client} dort jetzt eingesetzt. Wurde mit einer älteren Version schon kopiert, bleibt es im Projekt bei den bisherigen Namen, damit alle Clips gefunden werden. In einem älteren Projekt ohne Kopien gilt es, sobald du die eigenen Ordner einmal änderst.
- Mit eingeschaltetem NAS bleibt „NAS ✓“ unter „Medien“ stehen, auch wenn das NAS gerade nicht verbunden ist.

Neu in 1.25.0:
- Wählst du eine abgebrochene Karte neu, statt „Erneut einreihen“ zu nehmen, kann sie eine neue Roll bekommen, und die alte fällt aus. Der Startknopf zeigt die Nummer vorher.
- Kommt statt des ausgefallenen Shuttles ein anderes ins Projekt, wird die Karte neu kopiert und bekommt die nächste Roll.
- „Nachholen“ gibt es nur bis zum Beenden der App. Danach geht „Erneut einreihen“.
- Öffnest und bearbeitest du ein Projekt danach in 1.24.0 oder älter, sind ignorierte Clips dort wieder sichtbar.
- Welche Clips auf einer Karte nicht lesbar waren, weiß nur der Mac, der sie kopiert hat.
- Verschwinden alle Clips einer Karte, die nie ganz kopiert wurde, hält die App sie für neu bespielt. Der Drehtag bleibt offen, sobald einer ihrer Clips kopiert war.
- Ein angefangener Clip, der nicht zur Karte passt, bleibt als versteckte Datei „.copypro.… .part“ auf dem Ziel, damit nichts verloren geht. Die App räumt ihn nicht weg, auch wenn der ganze Clip später dort liegt, und er belegt Platz. Das passiert zum Beispiel, wenn eine Kopie abbricht und dann eine andere Karte mit gleichen Clipnamen in denselben Ordner kommt.
- „Proxies fertig“ beim Drehtag prüft nur, ob die Datei da ist, nicht ihre Länge.
- Das Benutzerhandbuch beschreibt noch 1.24.0.

Neu in 1.26.0:
- Kommt eine Kopie aufs NAS, während der Stand der Karte gerade nicht lesbar ist, zählt sie danach nicht für die Karte. Sie bleibt dann gesperrt, bis sie noch einmal kopiert wird.
- Ist ein Kartenstand nicht lesbar, melden Skript und Webhook der Kommandozeile trotzdem die fertige Kopie. Gesperrt wird die Karte über den Exit-Code und die Ausgabe.
- Nach einem fehlenden Leserecht lässt sich der Hinweis nicht abhaken. Die Datei kann in Ordnung sein, deshalb muss erst das Recht wieder stimmen.

## Noch offen

Das ist noch nicht oder nicht vollständig geprüft:
- Was in 1.26.0 neu ist, von Hand in der App: einzelne Karten entfernen, die Rückfragen beim Löschen und der Hinweis auf einen nicht lesbaren Kartenstand.
- 1.26.0 mit echten Karten, Shuttles und NAS. Zuletzt war das die 1.25.0.
- Die Oberfläche seit 1.25.0 von Hand: Fenster der Menüleiste, Sätze zum Formatieren, der gelbe Hinweis bei einem später hinzugefügten Shuttle, „Ignorieren“ und „Als verloren abhaken“.
- Ein echtes Kabel beim Schreiben ziehen. Geprüft ist das Auswerfen per Software.
- Große Datenmengen auf dem NAS und der Tagesabschluss mit echten Karten.
- GoPro-Karten aus einer echten Kamera.
- Echte Uploads ins Netz und das Auswerfen einer echten Karte durch die App.
- Reports und ALE in Resolve oder Avid einlesen.
- Proxies mit eigener Bitrate aus echtem Kameramaterial, in H.264 und bei fertigen Dailies.
- „Skript hinzufügen…“ mit der Dateiauswahl und das Einfügen des Skript-Schritts im Ablauf-Editor.
- Log-Umrechnung mit weiteren Kameras und ein Drehtagwechsel über eine echte Nacht.
