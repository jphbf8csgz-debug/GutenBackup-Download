# GutenBackup 1.27.0 (Beta)

Build 74. Ein falsches „Drehtag vollständig“ ist behoben, Bildsequenzen sind ein Clip, halbe Clips räumt die App selbst auf, unvollständige Proxies gelten beim Drehtag nicht mehr als fertig, und die App sagt, wenn es eine neue Version gibt. GutenBackup ist weiter eine Beta, siehe „Noch offen“.

SHA-256 der DMG:
`c9b363953e0764d4c6bfefc8fa61ec1cf66b5b7e7b1d0638f9e78746a214580e`

**Karten mit ARRIRAW oder CinemaDNG:** Bildsequenzen sind nur mit nachgebauten Dateien geprüft. Vergleiche vor dem Formatieren die Bilder auf den Zielen mit der Karte.

## Wichtig, wenn du von 1.26.0 oder älter kommst

- **„Drehtag vollständig“ konnte falsch sein.** Fehlte auf einem angeschlossenen Shuttle der Projektordner, zählte die App das Shuttle als nicht angeschlossen und nannte den Tag vollständig. „Karte kann formatiert werden“ war nicht betroffen. Hattest du beim Abschließen alle Shuttles angesteckt und wurde trotzdem eines als nicht angeschlossen genannt, sieh dort nach, ob der Projektordner da ist.
- **Google Drive und andere Cloud-Ordner:** „Hochgeladen ✓“ hieß bisher nur, dass die Dateien im Ordner auf dem Mac liegen. Lief Google Drive nicht, war nichts in der Cloud. Sieh bei wichtigen Uploads einmal in Google Drive nach.
- **Ton unter Proxies und Dailies** lag bei 23,976 und 29,97 Bildern/s je nach Uhrzeit bis zu etwa zwei Bilder daneben. Schon erzeugte ändern sich nicht. Brauchst du sie bildgenau, lösche sie und erzeuge sie neu.
- **„Proxies fertig“ konnte zu viel sagen.** Bis 1.26.0 reichte es beim Drehtag, dass die Datei da ist. Wurde ein Shuttle beim Schreiben gezogen, konnte ein halber Proxy als fertig gelten. Die Originale waren davon nicht betroffen. Hast du Proxies weitergegeben, schließe den Drehtag in 1.27.0 noch einmal ab: Die App nennt unvollständige mit Pfad.
- **„Dateien umbenennen“ zerlegte Bildsequenzen.** Bei ARRIRAW und CinemaDNG bekam jedes Bild eine eigene Clipnummer. Der Inhalt blieb erhalten, die Namen passten nicht mehr zusammen.

## Neu

- **Bildsequenzen als ein Clip:** Die Bilder einer ARRIRAW- oder CinemaDNG-Aufnahme sind in „Medien“, in der Zählung, bei Notizen und in Berichten, ALE und CSV ein Clip. Kopiert, geprüft und im MHL versiegelt wird weiter jedes einzelne Bild. Eine Sequenz ist nie grüner als ihr schlechtestes Bild, zum Beispiel „3 von 2400 Bildern beschädigt“. Fotos im DNG-Format bleiben einzelne Dateien.
- **Ein Proxy je ARRIRAW-Clip** über das ARRI Reference Tool. Ist er kürzer als der Clip, wird er verworfen.
- **„Update verfügbar“:** Gibt es eine neuere Version, steht das oben auf der Hauptseite, mit „Ansehen“ und einem Kreuz. Solange die App kopiert, prüft, hochlädt oder Proxies und Dailies erzeugt, bleibt der Hinweis weg. Nach dem Kreuz kommt er erst bei der nächsten Version wieder.
- **Selbst nachsehen:** „Hilfe“ → „Nach Updates suchen…“. Abschalten lässt sich der Hinweis unter Preferences → Allgemein → „Updates“. Die App fragt höchstens einmal am Tag bei GitHub nach, lädt und installiert nichts und überträgt nichts über Projekte oder Karten.

## Korrekturen

- **Drehtag-Ende:** Fehlt auf einem angeschlossenen Shuttle der Projektordner, wird die Karte als fehlend genannt, und der Tag bleibt offen.
- **Upload in einen Ordner:** Es steht „Im Ordner ✓“ statt „Hochgeladen ✓“ da, mit dem Hinweis, dass erst das Programm der Cloud hochlädt.
- **Ton** sitzt bei 23,976 und 29,97 Bildern/s den ganzen Tag bildgenau.
- **Überwachte Ordner:** Starten zwei in derselben Sekunde, bekommt jeder eine eigene Roll. Bisher teilten sich gleichnamige Clips die Notizen, und ein Daily konnte ohne Hinweis fehlen.
- **Halbe Clips:** Nach einem Abbruch konnte der Anfang eines Clips als versteckte Datei für immer auf dem Shuttle bleiben. Jetzt entfernt ihn die App, sobald der ganze Clip geprüft auf demselben Ziel liegt. Sie vergleicht dafür jedes Byte. Was abweicht oder nicht lesbar ist, bleibt liegen, und bei „Nur Dateigröße“ entfernt sie nichts.
- **Proxies beim Drehtag** zählen nur noch, wenn sie vollständig sind und ihre Länge zum Clip passt, bei Bildsequenzen auch die Zahl der Bilder. Einen unvollständigen nennt die App mit Pfad und löscht ihn nicht.
- **Neue Proxies** bekommen ihren Namen erst, wenn sie ganz auf dem Laufwerk liegen.
- **Umbenennen und gleiche Namen:** Eine Bildsequenz bleibt zusammen und behält ihre Bildnummern, auch wenn sie wegen eines gleichen Namens „_02“ bekommt.

## Tests

- Voller automatischer Lauf: 1092 Tests, 1090 bestanden. Zwei Tests zu Skripten haben auf dem ausgelasteten Mac ihre Zeitgrenze überschritten. Einzeln wiederholt bestanden beide dreimal.
- Alle 17 festen Störfälle mit Test-Images bestanden, zum Beispiel Karte gezogen, Shuttle ausgefallen, Programm abgeschossen, NAS weg oder voll.
- Ganzer Drehtag mit dieser Version in Testordnern und auf Test-Images: alle Dateien per SHA-256 auf jedem Laufwerk gleich.
- Mit echter SD-Karte, zwei Shuttles, NAS (auch 50 GB mit Abbruch) und Google Drive lief ein ganzer Drehtag kurz vor dem Zusammenführen dieser Version: alle Dateien gleich.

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
- Ein angefangener Clip, der nicht zur Karte passt, bleibt als versteckte Datei „.copypro.… .part“ auf dem Ziel, bis der ganze Clip geprüft dort liegt. Sehr große (auf Festplatten ab etwa 10 GB) können auch danach liegen bleiben, weil die App dafür höchstens zwei Minuten sucht. Sie belegen nur Platz.

Neu in 1.26.0:
- Kommt eine Kopie aufs NAS, während der Stand der Karte gerade nicht lesbar ist, zählt sie danach nicht für die Karte. Sie bleibt dann gesperrt, bis sie noch einmal kopiert wird.
- Ist ein Kartenstand nicht lesbar, melden Skript und Webhook der Kommandozeile trotzdem die fertige Kopie. Gesperrt wird die Karte über den Exit-Code und die Ausgabe.
- Nach einem fehlenden Leserecht lässt sich der Hinweis nicht abhaken. Die Datei kann in Ordnung sein, deshalb muss erst das Recht wieder stimmen.

Neu in 1.27.0:
- CinemaDNG bekommt keinen Proxy. ARRIRAW bekommt nur einen, wenn das ARRI Reference Tool installiert ist.
- Bildsequenzen fehlen in der Resolve-Timeline, und ihre Originale kommen nicht in die Dailies. Die App und die LIESMICH sagen das.
- Weicht am Ziel ein Bild einer Sequenz ab, wird die ganze Sequenz unter „_02“ neu kopiert und braucht entsprechend Platz.
- Haben zwei Clips denselben Namen, aber verschiedene Bildnummern, und landen ohne „Dateien umbenennen“ im selben Ordner, hält die App sie für einen Clip. Alle Bilder bleiben erhalten. Mit einem Ordner je Roll passiert das nicht.
- Kopierst du aus einer CinemaDNG-Aufnahme nur ein einzelnes oder wenige Bilder mit „Dateien umbenennen“, gelten sie als Fotos und verlieren die Bildnummer. Das kann auch bei überwachten Ordnern passieren.
- Dailies, die nur aus Bildsequenzen bestehen, gelten mit „Originale kopieren“ als fertig, sobald der Bericht des Tages da ist, auch wenn danach noch eine Karte dazukam.
- Ein unvollständiger Proxy kann auf dem NAS unter dem richtigen Namen liegen bleiben, der neue liegt dann mit Nummer daneben, zum Beispiel „_02“. Die App nennt beim Abschließen auch immer nur eine kaputte Kopie. Nennt sie eine, lösche den Proxy auf allen Shuttles und auf dem NAS und schließe den Drehtag dann neu ab.
- Ein Proxy gilt als fertig, wenn er auf einem der Laufwerke vollständig ist, nicht auf jedem.
- Startest du aus „Medien“ einen Ablauf mit Upload, aber ohne den Schritt „Proxies“, geht ein vorhandener Proxy ungeprüft mit, auch ein unvollständiger. Der Tagesabschluss erkennt ihn.
- Während die App nach halben Clips sucht, steht bei der Karte weiter „MHL-Siegel schreiben“. Liegt auf dem Ziel ein halber Clip, der zu nichts passt, kann das bei jeder Karte mit Bildsequenzen bis zu zwei Minuten dauern.

Im Drehtag-Test gefunden, noch nicht behoben:
- Neu gerenderte Dailies liegen auf dem NAS als „_02“ neben den alten. Sind sie genau gleich groß, bleiben ohne Hinweis die alten.
- „Drehtag abschließen“ per Uhrzeit holt einen offenen Vortag nicht nach, wenn der neue Tag schon Karten hat. Schließe ihn dann von Hand ab.
- Karten aus überwachten Ordnern heißen „WF_“ und die Uhrzeit und passen deshalb zu keiner Roll im Bericht.
- Tondateien mit 23,976 Bildern/s stehen mit falschem Timecode in der Liste und in der ALE.
- Der Take auf Klappen wird oft nicht gelesen.
- Wird eine Datei auf dem NAS nach der Prüfung bei gleicher Größe beschädigt, merkt das erst eine gründliche Prüfung.
- Ziele außerhalb von „/Volumes“, zum Beispiel über eine Verknüpfung im Benutzerordner, gelten getrennt als „fehlt“ statt „nicht angeschlossen“. Dasselbe gilt für ein anderes Laufwerk mit gleichem Namen.
- Liegt ein Zielordner in einem anderen Zielordner, zählt dessen Kopie für beide.

## Noch offen

Das ist noch nicht oder nicht vollständig geprüft:
- Was in 1.27.0 neu ist, von Hand in der App: der Hinweis „Update verfügbar“, die Meldungen zu unvollständigen Proxies und die Texte zum Upload in einen Ordner.
- Echtes ARRIRAW und CinemaDNG und ein echter Lauf des ARRI Reference Tools.
- Die fertige 1.27.0 mit echten Karten, Shuttles und NAS.
- Einzelne Karten entfernen, die Rückfragen beim Löschen und der Hinweis auf einen nicht lesbaren Kartenstand (seit 1.26.0), von Hand in der App.
- Die Oberfläche seit 1.25.0 von Hand: Fenster der Menüleiste, Sätze zum Formatieren, der gelbe Hinweis bei einem später hinzugefügten Shuttle, „Ignorieren“ und „Als verloren abhaken“.
- Ein echtes Kabel beim Schreiben ziehen. Geprüft ist das Auswerfen per Software.
- Abgebrochene Verbindung und volles NAS mit einem echten NAS.
- GoPro-Karten aus einer echten Kamera.
- Uploads zu S3, Frame.io und MASV und das automatische Auswerfen einer echten Karte.
- Export und ALE in Resolve oder Avid einlesen, echte Berichte von Script und Ton und eine echte Klappe.
- Proxies mit eigener Bitrate aus echtem Kameramaterial, in H.264 und bei fertigen Dailies.
- „Skript hinzufügen…“ mit der Dateiauswahl und das Einfügen des Skript-Schritts im Ablauf-Editor.
- Log-Umrechnung mit weiteren Kameras und ein Drehtagwechsel über eine echte Nacht.
