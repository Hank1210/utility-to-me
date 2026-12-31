# Utility to me Community installieren

[English version](COMMUNITY_INSTALLATION_EN.md)

Utility to me ist kostenlos und erscheint nur als Community-Ausgabe. Sie ist ad hoc signiert und nicht von Apple
notarisiert. macOS zeigt deshalb beim ersten Start eine Sicherheitswarnung.

Voraussetzung: ein Mac mit Apple Silicon und macOS 14 oder neuer.

## Download prüfen

1. Laden Sie aus demselben [GitHub Release](https://github.com/Hank1210/utility-to-me/releases) die ZIP-Datei
   `Utility-to-me-<Version>-Community-macOS.zip` und die gleichnamige `.sha256`-Datei.
2. Öffnen Sie das Terminal, wechseln Sie in den Download-Ordner und prüfen Sie das Archiv, zum Beispiel für 1.0.0:

   ```sh
   cd ~/Downloads
   shasum -a 256 -c Utility-to-me-1.0.0-Community-macOS.zip.sha256
   ```

3. Das Terminal muss `OK` melden. Installieren Sie die App nicht, wenn die Prüfung fehlschlägt.

## Installieren

1. Entpacken Sie die ZIP-Datei.
2. Ziehen Sie „Utility to me“ in den Ordner „Programme“.
3. Öffnen Sie die App mit einem Doppelklick. macOS blockiert sie beim ersten Mal; der nächste Abschnitt hilft weiter.

## Wenn macOS die App nicht öffnet

Beim ersten Öffnen erscheint meist diese Meldung:

> Apple konnte nicht überprüfen, ob „Utility to me“ frei von Schadsoftware ist, die deinen Mac beschädigen oder deine
> Privatsphäre verletzen kann.

Das bedeutet nicht, dass Schadsoftware gefunden wurde. Apple hat die App nur nicht geprüft, weil sie nicht notarisiert
ist. So öffnen Sie sie trotzdem:

1. Klicken Sie in der Meldung auf „Fertig“, nicht auf „In den Papierkorb legen“.
2. Öffnen Sie „Systemeinstellungen → Datenschutz & Sicherheit“ und scrollen Sie nach unten zu „Sicherheit“.
3. Klicken Sie neben dem Hinweis zu „Utility to me“ auf „Dennoch öffnen“ und bestätigen Sie mit Ihrem Passwort oder Touch ID.
4. Falls die Meldung noch einmal erscheint, klicken Sie dort auf „Dennoch öffnen“.

Unter macOS 14 geht es auch kürzer: Klicken Sie in „Programme“ mit der rechten Maustaste auf „Utility to me“, wählen Sie
„Öffnen“ und bestätigen Sie erneut mit „Öffnen“.

Geben Sie die App nur frei, wenn Sie sie von der GitHub-Seite des Projekts geladen haben und die Prüfsumme stimmt.

## Erster Start

Wählen Sie im Startfenster ein Werkzeug. Es öffnet sich als eigenes Programm mit eigenem Symbol im Dock.

Einzelne Werkzeuge fragen beim ersten Start nach Berechtigungen, zum Beispiel Paper to me nach dem Zugriff auf das lokale
Netzwerk, um Ihren Scanner zu finden.

Haben Sie ein Werkzeug schon einzeln installiert, startet die neuere Version.

## Aktualisieren

Es gibt keine automatische Aktualisierung. Neue Versionen erscheinen auf GitHub Releases.

1. Beenden Sie Utility to me und die geöffneten Werkzeuge mit ⌘Q.
2. Prüfen und entpacken Sie die neue Version wie oben beschrieben.
3. Ziehen Sie „Utility to me“ in „Programme“ und ersetzen Sie die alte App.
4. macOS kann die Freigabe aus „Wenn macOS die App nicht öffnet“ erneut verlangen, weil jede Community-Ausgabe neu
   signiert ist. Aus demselben Grund fragen Werkzeuge eventuell noch einmal nach Ordnern oder Berechtigungen.

## Entfernen

1. Beenden Sie Utility to me und die geöffneten Werkzeuge.
2. Ziehen Sie „Utility to me“ aus „Programme“ in den Papierkorb. Die enthaltenen Werkzeuge werden damit entfernt.

Einstellungen und Daten der Werkzeuge bleiben erhalten, denn einzeln installierte Werkzeuge nutzen dieselben. Wie Sie
sie löschen, steht in der Anleitung des jeweiligen Werkzeugs.

## Selbst bauen

Statt die Community-Ausgabe zu laden, können Sie die App selbst aus dem Quellcode bauen. Die Anleitung steht im
[README](README.md#building-from-source).
