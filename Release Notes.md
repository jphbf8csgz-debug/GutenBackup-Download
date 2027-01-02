# GutenBackup 1.28.0 (Beta)

Build 75. Abläufe baust du selbst aus Bausteinen, die App gibt es auch auf Englisch, Skripte erfahren den wirklichen Stand, und in den Projekteinstellungen schaltest du ab, was du nicht brauchst. Eine nicht lesbare Karte heißt nicht mehr „leer“, und halbe Proxies kommen nicht mehr aufs NAS. GutenBackup ist weiter eine Beta, siehe „Noch offen“.

SHA-256 der DMG:
`9536875d240fc44fa45faef3796ab6d3fb895eb99ae3b45a3b2e82c54252a3c5`

**Karten mit ARRIRAW oder CinemaDNG:** Bildsequenzen sind nur mit nachgebauten Dateien geprüft. Vergleiche vor dem Formatieren die Bilder auf den Zielen mit der Karte.

## Wichtig, wenn du von 1.27.0 oder älter kommst

- **„Karte ist leer“ konnte falsch sein.** Durfte die App eine Karte oder einen Ordner nicht lesen, stand dort „Karte ist leer“, obwohl Material darauf liegen konnte. War nur ein versteckter Kameraordner nicht lesbar, fiel es gar nicht auf, und die Karte konnte als formatierbar gelten. Formatiere eine Karte, die als leer gemeldet wurde, erst, wenn du im Finder nachgesehen hast.
- **Halbe Proxies auf dem NAS.** Bis 1.27.0 kam ein unvollständiger Proxy mit aufs NAS. Der gute lag später mit „_02“ oder „_03“ daneben, und der Tag galt als fertig. Kameradateien waren nicht betroffen. Liegen auf deinem NAS Proxies mit Nummer, sieh nach, welcher ganz ist. Die höchste Nummer ist nicht immer die richtige. 1.28.0 räumt alte Dateien dort nicht auf.
- **Skripte am Ende des Drehtags** bekamen immer „success“, auch wenn Karten fehlten. Meldet dir ein eigenes Skript, dass alles gesichert ist, verlass dich nicht auf Meldungen aus älteren Versionen.
- **„Ohne Projekt“ (früher Easy Mode) gibt es nicht mehr.** Aufträge, die noch in der Queue stehen, laufen zu Ende. War „Ohne Projekt“ beim Update aktiv, kopiert die App keine Karte von selbst, bis du ein Projekt wählst oder eine Karte von Hand startest. Die Fotoauswahl gibt es jetzt in jedem Projekt.
- **Sprache:** Die App folgt jetzt der Sprache deines Macs. Steht er nicht auf Deutsch, ist sie nach dem Update englisch. Zurückstellen: Settings → General → Language.
- **Deine Abläufe laufen unverändert weiter.** Sie gelten als global und stehen jetzt in den Projekteinstellungen unter „Abläufe“.

## Neu

### Abläufe aus Bausteinen

- **Eigener Reiter:** Projekteinstellungen → „Abläufe“. Links stehen deine Abläufe, du legst beliebig viele an. Jeder hat Reihen von oben nach unten, was nebeneinander steht, läuft gleichzeitig. Bausteine setzt du mit Ziehen oder mit Klick ein. Fehlt etwas davor, sagt der Baustein es und setzt es auf Klick ein.
- **Dieses Projekt oder alle:** Ein neuer Ablauf gehört dem offenen Projekt. Unter „Gilt für“ machst du ihn global. Die globalen stehen gesammelt in den Preferences unter „Abläufe“. Global heißt nur, dass er überall zur Wahl steht. Er startet erst, wo du ihn zuweist.
- **Wann er startet:** nach jeder Karte, mit „Drehtag abschließen“, täglich zu einer Uhrzeit oder von Hand. Unter „Medien“ startest du ihn auch für Clips, die schon kopiert sind. Die Karte brauchst du dafür nicht.
- **Bericht per E-Mail:** schickt Prüfzertifikat, Kontaktbogen oder Tagesübersicht als PDF. Das Konto trägst du einmal unter Preferences → Mitteilungen → „E-Mail“ ein. Bei Google und iCloud brauchst du ein App-Passwort. Gesendet wird nur verschlüsselt.
- **Standbilder:** ein Bild oder drei je Clip als JPEG. Anfang und Ende lässt der Baustein aus, üblich sind 5 und 3 Sekunden. Auf Wunsch zeigt das erste Bild die Klappe.
- **Warten:** bis zu einer Uhrzeit, eine Dauer, bis ein Laufwerk da ist oder bis keine Karte mehr kopiert wird.
- **Shuttle freigeben:** liest jede Datei auf Shuttle und NAS neu und vergleicht sie. „kann geleert werden“ steht nur da, wenn danach zwei geprüfte Kopien auf zwei Laufwerken übrig bleiben. Von erzeugten Proxies und Dailies darf auf dem NAS eine andere, vollständige Fassung liegen, zum Beispiel mit Ton. Dann steht das dabei. Gelöscht wird nichts.
- **Sortieren für den Schnitt:** kopiert Dailies, sonst Proxies, in Ordner je Szene oder je Kamera.
- **Laufwerke auswerfen:** wirft am Ende die Shuttles aus, nach 60 Sekunden zum Abbrechen. Auf Wunsch schläft der Mac danach.
- **QC-Hinweise** nennen auch Sprünge im Timecode und fehlenden Ton, mit einem Haken auch deine Kommentare aus „Medien“.
- **Eigene Gruppen:** Bausteine, die du oft zusammen brauchst, sicherst du als Gruppe und setzt sie wie einen ein.
- **Beim Lauf** siehst du an jedem Baustein, ob er wartet, läuft, fertig ist oder nicht geklappt hat. Du startest ihn neu oder überspringst ihn für heute.
- **Probelauf** nennt auch die Dauer, sobald sie auf diesem Mac gemessen wurde.

### Englische Oberfläche

- Alle Fenster, Meldungen, Berichte und PDFs gibt es auf Deutsch und Englisch. Umstellen: Preferences → Allgemein → „Sprache“, danach „Neu starten“. Der Knopf ist aus, solange etwas läuft.
- Namen von Ordnern und Dateien bleiben in beiden Sprachen gleich. Ein Projekt lässt sich in beiden öffnen. Der Workflow-Plan behält seine eigene Sprachwahl.
- Kommandozeile, Handbuch und Release Notes bleiben deutsch.

### Skripte

- **Testen** zeigt die Ausgabe laufend, mit erfundenen Angaben oder denen einer schon kopierten Karte. Das Skript läuft dabei wirklich.
- **Protokoll:** die letzten 50 Läufe mit Ausgabe, auch aus Abläufen.
- **„Neu aus Beispiel“:** fünf fertige Skripte zum Anpassen.
- **Argumente und Zeitgrenze** stellst du je Skript ein. Häufige Fehler stehen in Klartext da, zum Beispiel, dass die Datei als RTF gesichert ist.
- **Originale im Blick:** Vor und nach jedem Skript vergleicht die App Größe und Änderungszeit der Originale. Fehlt danach etwas oder ist es anders, meldet sie es rot, und die Kopie zählt erst wieder nach einer Prüfung.
- **„Läuft“** im Ablauf: immer, nur wenn davor alles geklappt hat, oder nur wenn davor etwas nicht geklappt hat.
- **Werte:** Ein Skript gibt Werte an spätere Skripte, Mitteilungen und Mails weiter.
- **Von außen starten:** Ein Link startet einen Ablauf, zum Beispiel vom Stream Deck, wenn du es beim Ablauf erlaubst. Sonst ist das aus, weil auch eine Webseite einen Link öffnen kann.
- **Kommandozeile:** `gutenbackup-cli run --json` gibt das Ergebnis als JSON aus.

### Projekteinstellungen mit Schaltern

- **„Drehtage verwenden“**, **„Dateifilter verwenden“** und **„Berichte erstellen“**. Aus heißt: Die Funktion wirkt nicht, deine Eingaben bleiben gespeichert. Bestehende Projekte verhalten sich wie vorher.
- **Ohne Drehtage** steht in neuen Ordner- und Dateinamen kein Drehtag, und aus „Drehtag abschließen“ wird „Projekt abschließen“. Liegen im Projekt schon Karten mehrerer Drehtage, bleibt es beim Abschließen je Tag, damit keine übersehen wird.
- **Shuttle-Rotation und ARRI** zeigen ihre Einzelheiten nur, wenn sie an sind. Aktive Kamera, Roll und Clip-Zähler stehen jetzt bei „Kameras & Ton“.
- **„Fotos…“** steht in jedem Projekt auf der Karte der Quelle, sobald Fotos darauf sind: ansehen, bewerten, auswählen, nach RAW und JPEG trennen.

## Korrekturen

- **Nicht lesbare Karte:** Überall steht „nicht lesbar, nicht formatieren“ statt „Karte ist leer“, auch wenn nur ein Ordner nicht lesbar ist.
- **Proxies und NAS:** Ein unvollständiger Proxy bleibt auf dem Shuttle und wird genannt. „Alles auf dem NAS“ kommt erst, wenn er ganz ist. Liegt ein halber auf dem NAS, den GutenBackup geschrieben hat, nimmt der ganze seinen Platz ein, sobald er geprüft ist. Fremde oder veränderte Dateien und alles von der Kamera werden nie ersetzt.
- **Uploads aus „Medien“,** „Standbilder“ und „Sortieren“ nehmen keine unvollständigen Proxies mehr.
- **Skripte am Ende des Drehtags** bekommen nur noch „success“, wenn die Prüfung nichts Fehlendes gefunden hat.
- **Beschädigte Kopien,** die während einer laufenden Prüfung gefunden werden, bleiben auch nach deren Ende vermerkt.
- **Tagesabschluss:** Scheitert der Upload, kommt die Abschlussmitteilung trotzdem und nennt ihn zuerst.
- **Offener Vortag:** Startet der Tagesabschluss von selbst und der Tag davor ist noch offen, sagt es eine Mitteilung.
- **Bildsequenzen,** deren Bilder nur eine Nummer tragen, heißen auch dann wie ihr Ordner, wenn die Kopie dort beginnt. Bisher wurden ihre Proxies nicht erkannt und neu gerechnet.
- **Hängende Schritte:** Proxies mit Ton, Standbilder und das Auslesen von Clips konnten unter hoher Last hängen bleiben, obwohl ein Hilfsprogramm schon fertig war. Das ist behoben.
- **Ton:** Tondateien haben jetzt den richtigen Start- und End-Timecode in Clipliste, Berichten und Exporten, bildgenau und mit ihrer eigenen Bildrate. DaVinci Resolve 21.1.1 ordnet sie beim Import der Metadaten zu. Schon kopierter Ton behält in seinem Projekt den alten Timecode, bis er noch einmal kopiert wird.

## Tests

- **Voller Lauf am endgültigen Stand:** alle 1455 Tests bestanden.
- **Ganzer Drehtag ohne Klicks** in Testordnern und auf Disk-Images: drei Karten auf zwei Shuttles und NAS, mit Ton, Proxies und Dailies. Alle 16 Originale sind auf beiden Shuttles und dem NAS gleich, per SHA-256 verglichen. Ein auf dem NAS beschädigter Proxy verhindert die Freigabe, eine geänderte Datei auf dem Shuttle hebt sie auf.
- **Störfälle auf Disk-Images:** alle 17 festen Fälle bestanden, dazu Bildsequenzen mit drei Abläufen und ein zufälliger. Sechs davon liefen nach den ersten Korrekturen noch einmal. Die letzten Korrekturen betreffen „Shuttle freigeben“ und das Warten auf Hilfsprogramme, dafür liefen die Störfälle nicht noch einmal.
- **Ton:** 162 erzeugte Tondateien haben in Resolve 21.1.1 denselben Timecode wie in GutenBackup.
- **DMG:** Abbild und Signatur geprüft. Die App startet auf Deutsch und Englisch.

Nicht geprüft sind echte Karten, Shuttles und NAS mit dieser Version, Aussehen und Bedienung der Fenster und ein echter Tonrecorder. BRAW ist nicht mit einem Clip aus einer echten Kamera geprüft.

- Kabel von Hand gezogen, mit 1.27.0 und nicht mit dieser Version: eine SD-Karte beim Kopieren, ein Shuttle beim Kopieren und eines beim Prüfen. Keine Karte wurde zu früh freigegeben, nach dem Fortsetzen waren alle Clips gleich.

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
- Ein Proxy gilt als fertig, wenn er auf einem der Laufwerke vollständig ist, nicht auf jedem.
- Während die App nach halben Clips sucht, steht bei der Karte weiter „MHL-Siegel schreiben“. Liegt auf dem Ziel ein halber Clip, der zu nichts passt, kann das bei jeder Karte mit Bildsequenzen bis zu zwei Minuten dauern.

Neu in 1.28.0:
- Ein unvollständiger Proxy auf dem Shuttle bleibt liegen, bis du ihn löschst. Erst dann erzeugt die App ihn neu.
- Wurde eine Karte an einem anderen Mac kopiert, hält die App einen unvollständigen Proxy der Kamera für einen selbst erzeugten. Er bleibt auf dem Shuttle und wird genannt.
- Ist die Clipliste oder ein Kartenstand nicht lesbar, ersetzt die App auf dem NAS nichts. Ein ganzer Proxy kommt dann als „_02“ neben den unvollständigen.
- „Shuttle freigeben“ prüft immer alle Shuttles des Projekts der Reihe nach. Gibst du eines davon voll weiter, kann auch dieses als „kann geleert werden“ dastehen. Lass den Baustein dann aus.
- „Shuttle freigeben“ lässt eine andere Fassung nur bei Proxies und Dailies gelten, die die App auf diesem Mac selbst erzeugt und aufs NAS gebracht hat. Alles andere muss gleich sein, auch Proxies der Kamera und von Hand geänderte Listen. Haben zwei Karten Clips mit demselben Namen, gilt es nur für Proxies im Ordner ihrer Karte. Sonst bleibt das Shuttle behalten.
- Ein zum Leeren freigegebenes Shuttle, das nicht angeschlossen ist, hält den Drehtag offen: Die App weiß nicht, ob es schon leer ist. Beginnst du die Liste der freigegebenen Shuttles neu, vergisst sie das.
- Nach einem Neustart prüft die App eine ältere Freigabe nicht mehr von selbst nach. Lass das Shuttle vor dem Leeren noch einmal prüfen, wenn du die App dazwischen beendet hast.
- Antwortet ein Laufwerk nicht, gilt „kann geleert werden“ solange nicht. Hilft neu verbinden nicht, starte die App neu.
- Nimmt das NAS schon jede Karte beim Kopieren mit und bekommt ein Proxy danach erst seinen Ton, kann auf dem NAS der ohne Ton bleiben.
- Nennt eine Tondatei keine Bildrate, zählt die App mit 25 Bildern/s.
- Ein Proxy mit „_02“, den eine ältere Version aufs NAS gelegt hat, bleibt dort liegen.
- Der Probelauf nennt einen einzelnen nicht lesbaren Ordner nicht, das Kopieren schon.
- Ändert ein Skript eine Datei und lässt Größe und Änderungszeit gleich, fällt das erst bei einer Prüfung auf. Andere Ordner und Karten beobachtet die App nicht.
- Schaltest du „Drehtage verwenden“ mitten im Projekt um, rechnet die App manche Proxies neu. Ersetzt wird nichts.
- Ohne Drehtage legt die App Ton nur an, wenn Bild und Ton höchstens zwölf Stunden auseinander geschrieben wurden. Was sie auslässt, nennt sie.
- Abläufe und Uhrzeiten laufen nur, solange die App und das Projekt offen sind. „Warten“ hält den Mac nicht wach.
- Öffnest du ein Projekt danach in 1.27.0 oder älter, fehlen dort die neuen Bausteine, und was darunter steht, läuft nicht. Die neuen Schalter gelten dort als an. Sicherst du den Ablauf dort, gehen „Läuft“ und die Argumente verloren.
- Schon gespeicherte Meldungen und deine eigenen Namen bleiben in der Sprache, in der sie entstanden sind.

Im Drehtag-Test gefunden, noch nicht behoben:
- Neu gerenderte Dailies liegen auf dem NAS als „_02“ neben den alten. Sind sie genau gleich groß, bleiben ohne Hinweis die alten.
- „Drehtag abschließen“ per Uhrzeit holt einen offenen Vortag nicht nach, wenn der neue Tag schon Karten hat. Eine Mitteilung sagt es, schließe ihn dann von Hand ab.
- Karten aus überwachten Ordnern heißen „WF_“ und die Uhrzeit und passen deshalb zu keiner Roll im Bericht.
- Der Take auf Klappen wird oft nicht gelesen.
- Wird eine Datei auf dem NAS nach der Prüfung bei gleicher Größe beschädigt, merkt das erst eine gründliche Prüfung.
- Ziele außerhalb von „/Volumes“, zum Beispiel über eine Verknüpfung im Benutzerordner, gelten getrennt als „fehlt“ statt „nicht angeschlossen“. Dasselbe gilt für ein anderes Laufwerk mit gleichem Namen.
- Liegt ein Zielordner in einem anderen Zielordner, zählt dessen Kopie für beide.

## Noch offen

Das ist noch nicht oder nicht vollständig geprüft:
- Die fertige 1.28.0 mit echten Karten, Shuttles und NAS.
- Der Knopf „Nachholen“, nachdem ein Shuttle wirklich abgezogen wurde.
- ALE in Resolve oder Avid einlesen. Die Timelines (FCPXML) ließen sich am 2. Januar 2027 in Resolve importieren.
- Echte Berichte von Script und Ton (ZoeLog, ScriptE, Tonrecorder) und eine echte Klappe.
- Drehtag von Hand abschließen mit echten Laufwerken, das Verbinden mit dem NAS und die eine Frage von macOS zum Schlüsselbund.
- Die Verbindung zum NAS bricht beim Kopieren ab, oder es ist voll. Mit echtem NAS ist nur geprüft, dass die App nach einem Absturz fortsetzt.
- Proxies mit eigener Bitrate aus echtem Kameramaterial, in H.264 und bei fertigen Dailies.
- „Skript hinzufügen…“ mit der Dateiauswahl.
- Uploads zu S3, Frame.io und MASV und das automatische Auswerfen einer echten Karte.
- Alles, was schon bei 1.21.0 offen war: Log-Umrechnung mit weiteren Kameras, ein Drehtagwechsel über eine echte Nacht und echte GoPro-Karten.
- „Vorlagen“ unter „Ordner & Namen“ sichern und laden, „Offline“ statt „Geprüft ✓“ bei getrenntem NAS und die GoPro-Vorschau bei vorhandenem GoPro-Ordner.

Neu in 1.27.0:
- Echtes ARRIRAW und CinemaDNG und ein echter Lauf des ARRI Reference Tools.
- Der Hinweis „Update verfügbar“: „Ansehen“, das Kreuz, „Nach Updates suchen…“ und der Schalter in den Preferences.
- Die Meldungen zu unvollständigen Proxies beim Tagesabschluss und die neuen Texte zum Upload in einen Ordner.

Neu in 1.28.0:
- Die neue Seite „Abläufe“: Bausteine ziehen und anklicken, Gruppen, neu starten, für heute überspringen.
- Eine echte Mail, Standbilder mit echter Klappe, „Shuttle freigeben“ und „Laufwerke auswerfen“ mit echten Laufwerken, der Ruhezustand danach.
- Auf Englisch: ob Texte in den Fenstern abgeschnitten werden, und „Neu starten“ nach dem Umstellen der Sprache.
- Skripte testen und ein Ablauf, der über einen Link startet.
- Der Hinweis bei einer nicht lesbaren Karte und bei unvollständigen Proxies auf dem Weg zum NAS.
- Die neuen Schalter in den Projekteinstellungen und „Fotos…“ im Projekt.

Seit 1.26.0: das Entfernen einzelner Karten, die Rückfragen beim Löschen und der Hinweis auf einen nicht lesbaren Kartenstand. Sie sind gebaut, aber nicht in der App durchgespielt.
