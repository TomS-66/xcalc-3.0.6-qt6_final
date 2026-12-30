# XCALC 3.0.5 - Qt6-Port

UPN-Rechner (Reverse Polish Notation) im HP-Stil, ursprünglich von Bernt Ribbum
(http://www.tordivel.no/xcalc/), 1992-2012, zuletzt als Qt4-Version 3.0.5.

Dieses Repository enthält einen **Port auf Qt6** (Stand 2026). Der Funktionsumfang
ist unverändert, es wurden ausschließlich die für Qt6 notwendigen Anpassungen gemacht.

## Lizenz

GNU GPL v3, siehe `copying.txt` (der Original-Lizenztext des Autors).
Der Port ist eine Modifikation der Original-Quellen; die Herkunft und Autorenschaft
des Originals bleiben unverändert gekennzeichnet.

## Was wurde für Qt6 geändert?

| Bereich | Alt (Qt4) | Neu (Qt6) |
|---|---|---|
| Module | `QT += core gui`, `#include <QtGui>` | `QT += widgets`, `#include <QtWidgets>` |
| QApplication | `#include <QtGui/QApplication>` | `#include <QApplication>` |
| Zeichencodes | ca. 25x `.toAscii()` | `.toLatin1()` |
| QSignalMapper | Mapper-Objekt für Buttons/Actions | Direkt-Connects per Lambda (`funcslot(kid)`) |
| Signal/Slot | 6x String-Makros `SIGNAL()/SLOT()` | Pointer-Syntax (`&Klasse::methode`) |
| Textkodierung | `QTextStream::setCodec("UTF-8")` | `setEncoding(QStringConverter::Utf8)` |
| Mausrad | `QWheelEvent::delta()` | `QWheelEvent::angleDelta().y()` |
| Formatierung | `QString::sprintf()` | `QString::asprintf()` |
| wchar_t | Implizite Konversion zu QChar/QString | Explizit `QChar(ushort(...))` (Qt6 mehrdeutig) |
| QMessageBox | Veraltetes 6-Argument-Format | Standard-Signatur |
| Build | qmake only | CMake (primär) + qmake `.pro` (alternativ) |
| x87-Flag | `-mfpmath=387` global | Nur noch für 32-Bit-GCC-Builds (siehe `.pro`) |
| Windows-App-Pfad | `g_appPath` (wurde im Original nie gesetzt) | `GetModuleFileNameA` in `util.cpp` (Icon/Hilfe pfad funktionieren jetzt) |
| Ini-Einlesen | `QTextStream` über rohen `FILE*` | `QFile` (EOF-Erkennung von `QTextStream(FILE*)` hängt unter Windows/MinGW in einer Endlosschleife fest) |

Besonderheit: `typedef.h` definiert `LD` als `long double` (80-Bit-x87-Genauigkeit)
auf Linux; auf Windows ist `LD` wie im Original `double`. Der MinGW-Build verhält
sich damit exakt wie die Original-Windows-Builds des Autors.

## Bauen mit GitHub Actions (empfohlen, ohne lokale Installation)

1. Dieses Repository auf GitHub pushen (oder hochladen).
2. Tab **Actions** öffnen: Der Workflow `Build XCalc` startet bei jedem Push automatisch.
3. Nach ca. 3-5 Minuten: Run anklicken, unten unter **Artifacts** liegt
   `xcalc-windows-x64` (portable ZIP mit exe + allen Qt-DLLs) und `xcalc-linux-x64`.
4. Optional: Für eine echte GitHub-Release mit Download einen Tag setzen:
   `git tag v3.0.6 && git push --tags` - die Release-Seite erscheint dann automatisch.

## Lokal bauen

**Voraussetzung:** Qt 6.x (z. B. über den Qt Online Installer) mit `QtWidgets` und CMake.

```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

Alternativ mit qmake (Qt Creator kann `xcalc.pro` direkt öffnen):

```bash
qmake xcalc.pro
make
```

Unter Windows zusätzlich `windeployqt build/xcalc.exe` ausführen, um die Qt-DLLs
neben die exe zu kopieren.

## Hinweise

- `html/` und `images/` (Handbuch) und `xcalc.gif` (Icon) müssen im Originalzustand
  neben der exe bleiben; das CI-Paket legt sie automatisch dazu.
- Das Programm speichert seine Konfiguration in `xcalc.ini` im Programmverzeichnis.
