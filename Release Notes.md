# GutenBackup 1.25.0 (Beta)

Build 72. Die Oberfläche ist aufgeräumt, Clips lassen sich ignorieren, und viele Fehler rund um „Karte kann formatiert werden“ und beschädigte Clips sind behoben. GutenBackup ist weiter eine Beta, siehe „Noch offen“.

SHA-256 der DMG:
`c800ed96dfa7a9d1c090c909f24c2446fd9ce764945896640158a416957df964`

## Wichtig, wenn du von 1.24.0 kommst

- In 1.24.0 heißt die Mitteilung „Karte kann raus“ nicht, dass zwei Kopien auf zwei Laufwerken da sind. Verlässlich ist dort nur „Karte kann formatiert werden“ in der App. Ab 1.25.0 sagen Mitteilung, Menüleiste und App dasselbe.
- Kopierst du mit 1.24.0 eine Karte mit Lesefehlern noch einmal auf dasselbe Ziel, kann der schon gerettete Teil eines Clips verloren gehen. Nimm dafür 1.25.0.

## Neu

### Hauptseite
- **Der Startknopf sagt, was er tut:** zum Beispiel „A001 auf 2 Ziele kopieren“, oder was noch fehlt. Er nimmt die gewählte Karte immer mit, auch wenn schon eine Queue wartet oder läuft.
- **Karten und Laufwerke stehen links getrennt.** Bevor auf eine erkannte Kamerakarte geschrieben würde, zum Beispiel auf eine Blackmagic-SSD, fragt die App nach.
- **Nachholen:** Ist ein ausgefallenes Ziel wieder da und die Karte steckt, heißt der Knopf „Auf SHUTTLE_2 nachholen“. Die Karte behält ihre Roll.
- An der Karte steht zuerst, ob sie formatiert werden kann. Das NAS hat eine Zeile, der Rest steht im Menü.
- Ein Projektmenü für alles. Der Easy Mode heißt dort „Ohne Projekt“.

### Medien
- **Clips ignorieren:** Rechtsklick auf einen oder mehrere Clips und „Ignorieren“, oder „Roll ignorieren“ im Menü einer Roll. Sie fehlen dann in Liste, Dailies, Tages-Proxies, Übergabe und Exporten. Gelöscht wird nichts, und aufs NAS kommen sie weiterhin. Über „Ignoriert“ blendest du sie ein und holst sie zurück, ⌘Z geht auch. Fehlende, beschädigte oder ungeprüfte Clips bleiben immer sichtbar.
- Abspielen, Prüfen und Exportieren sind sichtbar, der Rest steht unter „Bearbeiten“.

### Projekteinstellungen
- Vier Reiter: Projekt, Ordner & Namen (mit GoPro), Nach dem Kopieren, Prüfung & Berichte.
- „Nach dem Kopieren“ zeigt auf einer Seite, was nach jeder Karte und was am Ende des Drehtags passiert. Watch-Folder stehen jetzt in den Preferences.
- „Neues Projekt“ legt es an und öffnet seine Projekteinstellungen.
- **Ordner & Namen:** Die vier fertigen Vorlagen sind weg, eigene bleiben. „Ordner nummerieren (01_, 02_ …)“ steht rechts unter „Sortieren“.

## Korrekturen

### Karte und Kopie
- **Teilweise lesbarer Clip:** Gibt die Karte einen Clip beim neuen Versuch nicht mehr her, bleibt der schon kopierte Teil liegen. Die übrigen Clips laufen weiter.
- **Nicht lesbarer Clip, der von der Karte verschwindet**, zum Beispiel nach einer Reparatur: Die Karte wird dadurch nicht mehr frei, und Drehtag und „Medien“ nennen ihn weiter, auch nach einem Abbruch oder Neustart. Ist er wirklich verloren oder anders gerettet, hakst du ihn unter „Medien“ im Menü der Roll ab: „Nicht lesbare Dateien als verloren abhaken…“.
- **Weitermachen nach einem Absturz** geht jetzt auch auf Shuttles mit ExFAT.
- **Neu bespielte Karte:** „Erneut einreihen“ machte den alten Auftrag grün, obwohl das erste Material auf dem ausgefallenen Ziel fehlte. Jetzt bricht es ab, und die Lücke bleibt offen.
- **Abgezogenes Ziel außerhalb von `/Volumes`:** Die Karte ging auf die Mac-Platte und zählte als kopiert. Jetzt gilt das Ziel als nicht verbunden.
- **Doppelte Roll:** Nach einer abgebrochenen Karte oder neben einer laufenden Kopie bekam die nächste Karte dieselbe Roll. Das ist behoben.

### Farbe und Text sagen dasselbe
- Die Menüleiste ist nur grün, wenn die Karte formatiert werden darf. In Ruhe zeigt sie keinen Haken mehr.
- „Kopien auf dem Shuttle prüfen“ ist nur grün, wenn jede Kopie gelesen und verglichen wurde.
- Fehlen auf einem später hinzugefügten Shuttle frühere Karten, sagt die App es gelb, mit Ziel und Anzahl.
- „Nicht automatisch kopiert“ ist ein gelber Hinweis, der stehen bleibt.

### Drehtag, NAS und Abläufe
- Uploads gehen nach nachgeholten Proxies noch einmal los, und „Drehtag abschließen“ bleibt offen, bis alles geprüft ist.
- Ein gleichnamiger fremder Ordner auf dem NAS wird nicht mehr als Ziel des Projekts genommen.
- NAS verbinden: „Abbrechen“ beendet auch eine laufende Verbindung.

## Tests

- Voller automatischer Lauf: 1022 Tests bestanden, keiner fehlgeschlagen oder übersprungen.
- Zum ersten Mal mit echten Laufwerken geprüft: eine SD-Karte und eine SATA-SSD als Karte, zwei NVMe-SSDs als Shuttles, echte Clips einer DJI Ronin (19,8 und 17,8 GB), automatisch gesteuert. Jede Datei wurde außerhalb der App per SHA-256 verglichen.
  - Karte oder Shuttle mitten in der Kopie per Software ausgeworfen, Programm abgeschossen, Kopie beschädigt: Die Karte war erst mit zwei guten Kopien frei.
  - Ein nicht lesbarer Clip hält die Karte gesperrt, auch wenn er danach verschwindet. Eine neu formatierte Karte mit gleichen Clipnamen überschreibt nichts.
  - Eine kleine Karte (714 MB) kam per WLAN vollständig aufs NAS, auch nach einem Abbruch und mit einer nachträglich fehlenden Datei.
- 16 feste Störfälle mit jeder der beiden Karten bestanden. Von zehn zufälligen Störfällen sind neun bestanden. In einem blieb ein halber Clip als versteckte Datei liegen, ohne Verlust und ohne falsche Freigabe, siehe „Bekannt“.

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
- Lässt sich der gespeicherte Stand einer Karte auf dem Mac nicht lesen, zum Beispiel nach einem Plattenfehler, sagt die App das nicht. Meist bleibt die Karte dann gesperrt. War auf ihr aber ein Clip nicht lesbar und ist er inzwischen verschwunden, weiß die App davon nichts mehr. Formatiere eine Karte mit Lesefehlern deshalb nie allein nach der Anzeige.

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

## Noch offen

Das ist noch nicht oder nicht vollständig geprüft:
- Die neue Oberfläche von Hand: Fenster der Menüleiste, Sätze zum Formatieren, der gelbe Hinweis bei einem später hinzugefügten Shuttle, „Ignorieren“ und „Als verloren abhaken“.
- Ein echtes Kabel beim Schreiben ziehen. Geprüft ist das Auswerfen per Software.
- Große Datenmengen auf dem NAS und der Tagesabschluss mit echten Karten.
- GoPro-Karten aus einer echten Kamera.
- Echte Uploads ins Netz und das Auswerfen einer echten Karte durch die App.
- Reports und ALE in Resolve oder Avid einlesen.
- Proxies mit eigener Bitrate aus echtem Kameramaterial, in H.264 und bei fertigen Dailies.
- „Skript hinzufügen…“ mit der Dateiauswahl und das Einfügen des Skript-Schritts im Ablauf-Editor.
- Log-Umrechnung mit weiteren Kameras und ein Drehtagwechsel über eine echte Nacht.
