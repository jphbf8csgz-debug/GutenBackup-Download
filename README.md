# GutenBackup

GutenBackup sichert Kameramaterial am Mac: Karten auf mehrere Laufwerke kopieren, jede Kopie per Prüfsumme prüfen und zu Hause aufs NAS bringen.

> **Beta.** GutenBackup ist noch nicht vollständig geprüft. Offen sind vor allem die neue Oberfläche, Bildsequenzen (ARRIRAW, CinemaDNG) aus echten Kameras und Uploads zu Webdiensten. Verlass dich nicht allein auf die App: Prüfe deine Kopien selbst, bevor du eine Karte formatierst.

## Download

Die aktuelle Version liegt unter [Releases](../../releases). Lade dort die Datei `GutenBackup-….dmg`.

Wie du damit arbeitest, von der ersten Karte bis zum Tagesabschluss, steht im [Benutzerhandbuch (PDF)](GutenBackup-1.28.1-Benutzerhandbuch.pdf).

## Was die App kann

- Eine Karte in einem Durchgang auf mehrere Ziele kopieren und jede Kopie zurücklesen und vergleichen (xxHash, SHA-256, MD5 und weitere)
- MHL-Dateien schreiben und vorhandene Ordner damit prüfen
- GoPro-Karten nach Kamera und Nummer benennen und in die Ordner des Projekts legen
- Ordnerstrukturen als Vorlage sichern und in neuen Projekten laden
- Clips in der Liste ignorieren, ohne etwas zu löschen
- Anzeigen, welche Clips auf welchem Laufwerk liegen und was noch fehlt
- Shuttles aufs NAS abgleichen und den Drehtag abschließen
- ARRIRAW- und CinemaDNG-Aufnahmen als einen Clip führen
- Proxies und Dailies erzeugen, auf Wunsch mit LUT und Burn-ins
- Reports als PDF und CSV
- Abläufe aus Bausteinen, die nach jeder Karte, am Ende des Drehtags oder zu einer Uhrzeit laufen
- Eigene Skripte in Abläufen
- Oberfläche auf Deutsch und Englisch

Was noch nicht geht oder ungeprüft ist, steht in den [Release Notes](Release%20Notes.md) unter „Bekannt“ und „Noch offen“.

## Voraussetzungen

- Mac mit Apple Silicon (M1 oder neuer). Intel-Macs werden nicht unterstützt.
- macOS 15 oder neuer

## Installation

1. DMG öffnen und GutenBackup in „Programme“ ziehen.
2. GutenBackup öffnen. macOS blockiert die App beim ersten Start, weil sie ohne Apple-Zertifikat signiert ist. Schließe den Hinweis, ohne die App in den Papierkorb zu legen.
3. „Systemeinstellungen“ → „Datenschutz & Sicherheit“ öffnen, nach unten zum Abschnitt „Sicherheit“ scrollen und bei GutenBackup auf „Dennoch öffnen“ klicken.
4. Mit dem Anmeldepasswort bestätigen. Danach startet die App normal.

„Dennoch öffnen“ steht dort nur etwa eine Stunde nach dem Startversuch. Fehlt der Knopf, die App noch einmal öffnen.

Ob deine Datei vollständig ist, zeigt die Prüfsumme in den Release Notes:

```
shasum -a 256 ~/Downloads/GutenBackup-1.28.1.dmg
```

## Nutzungsbedingungen

- Du darfst GutenBackup kostenlos nutzen, privat und beruflich.
- Du darfst die DMG unverändert und kostenlos weitergeben, zusammen mit den Lizenztexten darin.
- Verkaufen oder verändert weitergeben darfst du die App nicht.

Für die Bausteine Dritter gelten ihre eigenen Lizenzen, sie gehen diesen Bedingungen vor. Die FFmpeg-Bibliotheken darfst du austauschen und die App dafür zurückentwickeln, um Fehler bei eigenen Änderungen daran zu suchen.

## Haftung

GutenBackup wird ohne jede Gewährleistung bereitgestellt. Soweit gesetzlich zulässig, wird keine Haftung für verlorenes oder beschädigtes Material, Produktionsausfälle oder andere Schäden übernommen. Halte immer mindestens zwei geprüfte Kopien auf getrennten Laufwerken, bevor du eine Karte löschst.

## Lizenzen

Der Quellcode von GutenBackup ist nicht Teil dieses Repositorys. Die App enthält FFmpeg 9.0.2 (LGPL 2.1 oder neuer), OpenColorIO 2.6.0 und xxHash (BSD) sowie die API-Bibliothek von Blackmagic RAW.

- Alle Lizenztexte: Ordner [Lizenzen](Lizenzen/Lizenzen.txt), in der App unter „Hilfe“ → „Lizenzen…“
- **Quellcode von FFmpeg:** `ffmpeg-9.0.2.tar.xz` liegt bei jedem Release neben der DMG und zusätzlich in der App unter `Contents/Resources/Lizenzen/FFmpeg/source`. FFmpeg ist unverändert übersetzt. [Build-Skript](Lizenzen/FFmpeg/build_ffmpeg.sh) und [Optionen](Lizenzen/FFmpeg/CONFIGURE.txt) liegen bei.
- Die FFmpeg-Bibliotheken liegen einzeln in `GutenBackup.app/Contents/Frameworks` und dürfen durch eigene, kompatible Versionen ersetzt werden.

Alle genannten Produkt- und Firmennamen gehören ihren Inhabern. GutenBackup steht in keiner Verbindung zu ihnen. GoPro ist eine Marke der GoPro, Inc. GutenBackup ist kein Produkt von GoPro, Inc. und wird von ihr weder unterstützt noch geprüft.

## Unterstützen

GutenBackup kostet nichts. Wenn es dir hilft: [Buy me a coffee](https://buymeacoffee.com/gutenbackupdev)
