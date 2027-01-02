# GutenBackup 1.28.1 (Beta)

Build 76. Im Baustein „Shuttle freigeben“ wählst du jetzt selbst aus, welches Shuttle geleert werden darf. Ein Shuttle, das voll weitergeht, zum Beispiel an die Regie, bleibt damit voll. GutenBackup ist weiter eine Beta, siehe „Noch offen“.

SHA-256 der DMG:
`bbb872866a1184c266c27a795f189dfba37b80e27a4e7ff17608d4b27dc87ded`

**Karten mit ARRIRAW oder CinemaDNG:** Bildsequenzen sind nur mit nachgebauten Dateien geprüft. Vergleiche vor dem Formatieren die Bilder auf den Zielen mit der Karte.

**Du kommst von 1.27.0 oder älter?** Lies zuerst „Wichtig“ in den [Release Notes der 1.28.0](https://github.com/jphbf8csgz-debug/GutenBackup-Download/releases/tag/v1.28.0). Dort stehen auch alle Neuerungen seit 1.27.0.

## Wichtig, wenn du die 1.28.0 benutzt

- **Die 1.28.0 konnte das falsche Shuttle nennen.** „Shuttle freigeben“ prüfte dort alle Shuttles der Reihe nach und gab das erste frei, bei dem alles stimmte. Das konnte auch das für die Regie sein. Gelöscht hat die App nichts, und zwei geprüfte Kopien auf anderen Laufwerken waren da. Leere kein Shuttle mehr nach einer Freigabe aus der 1.28.0.
- **Nach dem Update ist kein Shuttle ausgewählt.** Ohne Haken gibt der Baustein nichts frei. Das gilt in jedem Projekt.
- **Freigaben aus der 1.28.0 gelten nicht mehr.** Ein Shuttle, das dort freigegeben wurde, zählt trotzdem nicht als Kopie, weil du es schon geleert haben könntest. Bleibt es voll, sagst du das der App beim Setzen des Hakens.

## Neu

- **Shuttle auswählen:** Projekteinstellungen → Abläufe → Baustein „Shuttle freigeben“. Setz dort den Haken bei dem Shuttle, das geleert werden darf. Das geht auch, wenn das Projekt gesperrt ist.
- **Die anderen Shuttles bleiben voll.** Die App liest sie nur als zweite Kopie mit und nennt sie nie „kann geleert werden“.
- **Die Auswahl gehört zum Projekt.** Ein Ablauf für alle Projekte kann so in jedem ein anderes Shuttle freigeben. Kopierst du ein Projekt oder übernimmst es von einem Laufwerk, ist dort nichts ausgewählt.
- **Haken weg, Freigabe weg:** Nimmst du den Haken heraus, gilt eine Freigabe sofort nicht mehr, auch während der Prüfung und wenn das Shuttle nicht angeschlossen ist.
- **Anderes Shuttle als bisher:** War das Shuttle, das jetzt voll bleiben soll, schon freigegeben, fragt die App „Bleibt … voll?“. Erst nach deinem Ja zählt es wieder als Kopie, und nur, wenn alles unverändert darauf liegt.
- **Gleiche Laufwerksnamen:** Ist ein Laufwerk unter einem anderen Namen verbunden als seinem eigenen, weil zwei gleich heißen, oder ist sein Name nicht lesbar, gibt der Baustein nichts frei, solange ein Shuttle voll bleiben soll. Gib den Laufwerken verschiedene Namen. Dasselbe gilt, wenn ein Zielordner in einem anderen liegt.
- **Der Probelauf** nennt die ausgewählten Shuttles, oder dass keines ausgewählt ist.

**So passt es zu zwei Shuttles, von denen eines an die Regie geht:** Kopiere jede Karte auf beide und aufs NAS. Setz den Haken nur bei deinem Shuttle. Für die Freigabe müssen beide Shuttles und das NAS angeschlossen sein, prüfe also, bevor das andere Shuttle weggeht.

## Tests

- **Voller Lauf am endgültigen Stand:** alle 1468 Tests bestanden, 13 davon sind neu.
- **Drehtag mit Auswahl, ohne Klicks** auf Disk-Images mit einer Karte, zwei Shuttles und NAS. Ohne Auswahl wird nichts frei. Ist nur S2 ausgewählt, wird nur S2 frei, und S1 wird nirgends genannt. Nach dem Wechsel auf S1 verfällt die Freigabe von S2, und S1 wird nicht frei, weil S2 nicht mehr als Kopie zählt. Alle Originale waren nach jedem Lauf auf beiden Shuttles und dem NAS gleich, per SHA-256 verglichen.
- **DMG:** Abbild und Signatur geprüft. Die App startet auf Deutsch und Englisch.
- **Nicht wiederholt:** Die Störfälle beim Kopieren liefen zuletzt mit einem Vorstand der 1.28.0. Am Kopieren hat sich seitdem nichts geändert.

Nicht geprüft sind der Haken und die Frage „Bleibt … voll?“ im Fenster, echte Karten, Shuttles und NAS mit dieser Version.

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

Neu in 1.28.1:
- Heißen zwei Shuttles im Projekt „X“ und „X 1“ und ist nur „X“ verbunden, gibt der Baustein nichts frei, auch wenn die Laufwerke wirklich so heißen. Verbinde dann beide.
- Ist das zweite Shuttle schon weg, wird deins nicht frei. Dann wäre das NAS die einzige Kopie, die die App sehen kann.
- Öffnest du das Projekt danach in der 1.28.0, gilt die Auswahl dort nicht, und der Baustein prüft wieder alle Shuttles.

Neu in 1.28.0:
- Ein unvollständiger Proxy auf dem Shuttle bleibt liegen, bis du ihn löschst. Erst dann erzeugt die App ihn neu.
- Wurde eine Karte an einem anderen Mac kopiert, hält die App einen unvollständigen Proxy der Kamera für einen selbst erzeugten. Er bleibt auf dem Shuttle und wird genannt.
- Ist die Clipliste oder ein Kartenstand nicht lesbar, ersetzt die App auf dem NAS nichts. Ein ganzer Proxy kommt dann als „_02“ neben den unvollständigen.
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
- Die fertige 1.28.1 mit echten Karten, Shuttles und NAS.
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

Neu in 1.28.1:
- Der Haken im Baustein „Shuttle freigeben“ und die Frage „Bleibt … voll?“, auch im gesperrten Projekt.
- Ein Lauf mit Auswahl auf echten Shuttles und NAS.

Neu in 1.28.0:
- Die neue Seite „Abläufe“: Bausteine ziehen und anklicken, Gruppen, neu starten, für heute überspringen.
- Eine echte Mail, Standbilder mit echter Klappe, „Shuttle freigeben“ und „Laufwerke auswerfen“ mit echten Laufwerken, der Ruhezustand danach.
- Auf Englisch: ob Texte in den Fenstern abgeschnitten werden, und „Neu starten“ nach dem Umstellen der Sprache.
- Skripte testen und ein Ablauf, der über einen Link startet.
- Der Hinweis bei einer nicht lesbaren Karte und bei unvollständigen Proxies auf dem Weg zum NAS.
- Die neuen Schalter in den Projekteinstellungen und „Fotos…“ im Projekt.

Seit 1.26.0: das Entfernen einzelner Karten, die Rückfragen beim Löschen und der Hinweis auf einen nicht lesbaren Kartenstand. Sie sind gebaut, aber nicht in der App durchgespielt.
