# LunaGPT 1.16.5


Zweisprachiger Desktop-Chatclient (Deutsch/Englisch) für Linux und Raspberry Pi. Die Sprache der Benutzeroberfläche lässt sich in den Einstellungen wählen und wird dauerhaft gespeichert. 
LunaGPT bietet ChatGPT-Anmeldung, lokale Ollama-Anbindung, Google-Gemini-Anbindung, GitHub-Copilot-Integration über das offizielle Copilot SDK sowie Cloudflare Workers AI und Groq. Dazu kommen lokale Chat-Historie, Datei-Anhänge, Sprachein- und -ausgabe, Themes sowie KI-gestützte Dateiwerkzeuge.

![LunaGPT](lunagpt1.png)

[Github Seite](https://github.com/Angonikro/LunaGPT/)

## Inhaltsverzeichnis

- [Funktionen](#funktionen)
- [Menüleiste](#menüleiste)
- [Sichtbarer Browser-Agent (Beta)](#sichtbarer-browser-agent-beta)
- [KI-Aufträge im sichtbaren Browser](#ki-aufträge-im-sichtbaren-browser)
- [Dokumentenwerkstatt – Word, Excel, PowerPoint und PDF](#dokumentenwerkstatt-word-excel-powerpoint-und-pdf)
- [Globales Gedächtnis und Gesprächsgedächtnis](#globales-gedächtnis-und-gesprächsgedächtnis)
  - [Vorrang gespeicherter Erinnerungen bei Ollama](#vorrang-gespeicherter-erinnerungen-bei-ollama)
- [KI-Anbieter](#ki-anbieter)
  - [Bildanalyse mit GitHub Copilot](#bildanalyse-mit-github-copilot)
  - [GitHub Copilot](#github-copilot)
  - [1. GitHub Copilot CLI installieren (Raspberry Pi / Debian ARM64)](#1-github-copilot-cli-installieren-raspberry-pi--debian-arm64)
  - [2. Mit GitHub anmelden](#2-mit-github-anmelden)
  - [3. Python-SDK und Laufzeit installieren](#3-python-sdk-und-laufzeit-installieren)
  - [3a. SDK-Verbindung testen](#3a-sdk-verbindung-testen)
  - [4. In LunaGPT verwenden](#4-in-lunagpt-verwenden)
  - [Google Gemini](#google-gemini)
  - [Cloudflare Workers AI](#cloudflare-workers-ai)
  - [Groq](#groq)
  - [Ollama (lokaler KI-Anbieter)](#ollama-lokaler-ki-anbieter)
  - [Optionale Internetsuche mit Ollama (SearXNG)](#optionale-internetsuche-mit-ollama-searxng)
  - [Festgelegte Adresse und wichtige Hinweise](#festgelegte-adresse-und-wichtige-hinweise)
  - [1. Systempakete installieren](#1-systempakete-installieren)
  - [2. Systembenutzer und Installationsverzeichnis anlegen](#2-systembenutzer-und-installationsverzeichnis-anlegen)
  - [3. SearXNG herunterladen und virtuelle Python-Umgebung erstellen](#3-searxng-herunterladen-und-virtuelle-python-umgebung-erstellen)
  - [4. Python-Abhängigkeiten installieren](#4-python-abhängigkeiten-installieren)
  - [5. SearXNG-Konfiguration anlegen](#5-searxng-konfiguration-anlegen)
  - [6. SearXNG zunächst manuell testen](#6-searxng-zunächst-manuell-testen)
  - [7. Systemdienst für den automatischen Start einrichten](#7-systemdienst-für-den-automatischen-start-einrichten)
  - [8. LunaGPT verwenden](#8-lunagpt-verwenden)
  - [Fehlerdiagnose und Verwaltung](#fehlerdiagnose-und-verwaltung)
- [Programmieren und Projektmanager](#programmieren-und-projektmanager)
  - [Timeout im Programmiermodus](#timeout-im-programmiermodus)
- [Ollama-Programmiermodus: C++-/GUI-Builds](#ollama-programmiermodus-c-gui-builds)
  - [CMake-Builds](#cmake-builds)
  - [Ausdrückliche Merk-Aufträge](#ausdrückliche-merk-aufträge)
- [Integrierte Entwicklungssteuerung im Projektmanager](#integrierte-entwicklungssteuerung-im-projektmanager)
- [Dateien und Ordner auf ausdrückliche Anweisung löschen](#dateien-und-ordner-auf-ausdrückliche-anweisung-löschen)
- [C++-Werkzeuge](#c-werkzeuge)
- [Integrierte Hilfe in der Anwendung](#integrierte-hilfe-in-der-anwendung)
- [Projektmanager-Editor](#projektmanager-editor)
- [Sprache der Benutzeroberfläche](#sprache-der-benutzeroberfläche)
- [Punktuelle Dateiänderungen](#punktuelle-dateiänderungen)
- [Datenschutz und Dateiarbeit](#datenschutz-und-dateiarbeit)
- [Build-Befehle im ausgewählten Projektordner](#build-befehle-im-ausgewählten-projektordner)
  - [Buildskripte in Projekt-Unterordnern](#buildskripte-in-projekt-unterordnern)
- [Vollständige natürliche Sprachaufträge und Werkzeugfunktionen](#vollständige-natürliche-sprachaufträge-und-werkzeugfunktionen)
  - [Anhänge und Chat-Arbeitsbereich](#anhänge-und-chat-arbeitsbereich)
  - [Ausgewählte lokale Projekte](#ausgewählte-lokale-projekte)
  - [Sicherungen und Vergleiche](#sicherungen-und-vergleiche)
  - [Programmierung, Build und Release](#programmierung-build-und-release)
  - [Chat- und Gedächtnissuche](#chat--und-gedächtnissuche)
- [Installation und Betrieb](#installation-und-betrieb)
  - [Installation mit Debian-Paket (empfohlen)](#installation-mit-debian-paket-empfohlen)
  - [Benötigte MBROLA-Sprachausgabe:](#benötigte-mbrola-sprachausgabe)
- [Start aus dem ZIP-Archiv](#start-aus-dem-zip-archiv)
- [MBROLA-Sprachausgabe (Standard)](#mbrola-sprachausgabe-standard)
- [Spracheingabe (optional)](#spracheingabe-optional)
- [Abhängigkeiten](#abhängigkeiten)
- [Debian-Paket selbst bauen](#debian-paket-selbst-bauen)
- [Prüfen](#prüfen)
- [Projektstruktur](#projektstruktur)

## Funktionen
- Sichtbarer Browser-Agent (Beta) direkt in LunaGPT mit QtWebEngine, Navigation, Suche, begrenzter Befehlssteuerung und automatischen Downloads in den Arbeitsbereich des aktiven Chats. Die Suchmaschine (Google, Brave Search oder DuckDuckGo) ist in den Einstellungen auswählbar und wird dauerhaft gespeichert. GPT, Ollama, GitHub Copilot und Gemini können den sichtbaren Browser über ein gemeinsames Browser-Werkzeug steuern.
- Dokumentenwerkstatt für Word/DOCX, Excel/XLSX, PowerPoint/PPTX und PDF: Erstellen, Lesen, Bearbeiten und Text-Export über GPT, Ollama, GitHub Copilot und Gemini.
- Ollama-Internetsuche: Originalfrage und SearXNG-Recherche werden getrennt übergeben; Suchtreffer bleiben Quellenmaterial im Systemkontext und verändern nicht die Nutzernachricht.
- Anbieterbezogene Websuche: GPT verwendet die integrierte OpenAI-Websuche, Ollama seine separate Suche pro Nachricht über SearXNG und Gemini sowie GitHub Copilot jeweils einen eigenen, dauerhaft gespeicherten Websuche-Schalter für SearXNG. In der Oberfläche wird der passende Schalter abhängig vom aktiven KI-Anbieter angezeigt.
- Gemini-Bildanhänge: PNG, JPEG, WebP und GIF werden zusammen mit der aktuellen Nachricht direkt an Gemini übertragen.
- Unabhängig zuschaltbare Diagnoseausgaben für Ollama, GitHub Copilot, Gemini, Cloudflare, Groq und GPT: Werkzeugaufrufe und -ergebnisse werden bei aktivierter Option im jeweiligen Chat protokolliert.
- Gemini-Programmiermodus: aufgabenbezogene Auswahl der benötigten LunaGPT-Werkzeuge und präzisere Anweisungen für Projektzugriff, Dateiänderungen, Tests und Builds.
- Zweisprachiges Rechtsklick-Kontextmenü im Projektmanager-Editor (Deutsch/Englisch) mit Rückgängig, Wiederholen, Ausschneiden, Kopieren, Einfügen, Löschen und Alles auswählen.
- Ausführliche integrierte Hilfe mit Schritt-für-Schritt-Anleitung für Chats, Arbeitsbereich, Projektstart und Paketierung
- Projektpaketierung direkt im ausgewählten Projektordner: vorhandenes build_release.sh ohne sudo ausführen und ZIP/DEB anschließend prüfen
- Interne Projektsicherungen auflisten, lesen, vergleichen und nach Bestätigung wiederherstellen
- Lokaler Projekt-Arbeitsmodus mit Analyse, gezielter Mehrdatei-Bearbeitung, Sicherungen und Syntaxprüfung
- Anmeldung über „Mit ChatGPT anmelden“ im Browser
- Anmeldung über Ollama möglich. Im moment nur Lokal.
- GitHub Copilot als dritter KI-Anbieter mit automatischer und manueller Modellwahl, Allgemein- und Programmiermodus sowie den vorhandenen LunaGPT-Dateiwerkzeugen.
- GitHub-Copilot-Programmieraufträge verwenden den einstellbaren Programmiermodus-Timeout statt des SDK-Standardlimits von 60 Sekunden; bereits empfangene finale Antworten werden auch dann übernommen, wenn das nachgelagerte `session.idle`-Ereignis ausbleibt.
- Anmeldung Google-Gemini
- Anmeldung bei Groq
- Anmeldung bei Cloudflare Workers AI
- Google-Gemini-Programmieraufträge verwenden dieselbe einstellbare Timeout-Grenze wie Ollama und GitHub Copilot (5–30 Minuten); es gibt keine separate Gemini-Timeout-Einstellung.
- Englische Lokalisierung der Gemini- und GitHub-Copilot-Einstellungen vervollständigt: Modellbeschriftungen, API-Schlüssel-Hinweise, automatische Modellauswahl, Tooltips und Statusmeldungen werden übersetzt; die dynamische Anzahl geladener Modelle wird korrekt angezeigt.
- Englische Anzeigeformate für Ollama-Kontextgröße und Programmiermodus-Timeout ergänzt (Komma als Tausendertrennzeichen sowie „minutes“/„tokens“).
- Gemini bietet Auto und eine manuelle Modellauswahl. Auto liest die für den API-Schlüssel verfügbaren Gemini-Modelle über die Google Models API aus (nur `generateContent`-fähige Gemini-Modelle) und bevorzugt stabile Pro-Modelle, danach stabile Flash-Modelle. Eigene Modell-IDs können weiterhin eingegeben werden.
- Gemini-Werkzeugaufrufe werden auf vollständige Funktionsnamen und gültige Argumente geprüft; fehlerhafte API-Funktionsaufrufe erhalten eine konkrete Diagnose.
- Native Ollama-Werkzeugaufrufe werden vor der Ausführung gegen die tatsächlich freigegebene Werkzeugliste geprüft; nicht angebotene Werkzeugnamen werden sicher abgewiesen.
- Beim ausdrücklichen Start eines vorhandenen Python-Projekts erhält Ollama nur das Startwerkzeug; widersprüchliche Neuprojekt- und Gedächtnisanweisungen werden für diesen Auftrag ausgeblendet.
- GitHub Copilot bietet Auto und lädt die tatsächlich verfügbaren Modell-IDs über `CopilotClient.list_models()` aus dem angemeldeten Copilot-Konto. Die Auswahl wird in der Chat-Kopfzeile angezeigt; eigene Modell-IDs bleiben editierbar.
- Die installierte Ollama-Modellliste bleibt beim Wechsel zu Gemini oder GitHub Copilot zwischengespeichert. Beim Zurückwechseln werden alle zuletzt erkannten Modelle sofort angezeigt und im Hintergrund mit dem lokalen Ollama-Dienst abgeglichen.
- Gemini wiederholt API-Anfragen bei HTTP 429 und 503 bis zu drei Mal, berücksichtigt `Retry-After` sowie die Wartezeiten 5/10/20 Sekunden und begrenzt Aufrufe und Wartezeiten auf die verbleibende gemeinsame Timeout-Zeit. Bereits ausgeführte Werkzeuge werden bei einem API-Retry nicht erneut gestartet.
- Lokale Chat-Historie und Datei-Anhänge
- Hybride lokale Gedächtnissuche für Global Memory und Chat Memory: direkte Stichworttreffer werden mit Synonym- und Wortstammerweiterung kombiniert und nach Relevanz bewertet.
- Ollama-Gedächtnispriorität: passende Einträge aus Global Memory und Chat Memory werden vor allgemeinem Modellwissen geprüft und bei Antworten sowie Projektentscheidungen vorrangig berücksichtigt.
- Eindeutige Nutzer-/KI-Perspektive bei Gedächtnisfragen: Fragen wie „Wie heiße ich?“ oder „Was mache ich gerne?“ beziehen sich auf den Nutzer und werden anhand seiner gespeicherten Erinnerungen beantwortet; Fragen nach LunaGPTs eigenen Angaben werden davon getrennt.
- Die Gedächtnissuche arbeitet lokal ohne Cloud-Dienst, zusätzliche Python-Pakete oder Modell-Downloads.
- Neue Nutzer- und KI-Nachrichten werden im laufenden Chat schrittweise ergänzt; der vorhandene Chatverlauf wird beim Senden einer Nachricht nicht vollständig neu aufgebaut.
- Markdown-Listen werden innerhalb jeder Chatnachricht unabhängig dargestellt; nummerierte Listen setzen sich nicht versehentlich über die Grenze zur nächsten Nutzer- oder KI-Nachricht fort.
- Auf ausdrückliche Bitte lokale Suche im vollständigen Verlauf des geöffneten Chats; normale Anfragen bleiben unverändert
- Sprachein- und -ausgabe; die Mikrofonaufnahme und Spracherkennung laufen in einem Hintergrundthread
- KI-Dateiwerkzeuge im lokalen Arbeitsbereich `~/Documents/LunaGPT-Arbeitsbereich/`
- Integrierter Projektmanager mit Dateibaum und Editor
- Optionaler KI-Lesezugriff und separat freischaltbarer Schreibzugriff auf ausgewählte Projektordner
- Automatische Sicherung vorhandener Dateien vor Änderungen
- Online-Bildgenerierung über AI Horde
- Python und c++ Programmierung möglich.
- Ollama-Programmiermodus: JSON-Werkzeugaufrufe im Qwen-Format `{"function": "werkzeugname", "arguments": {...}}` werden erkannt, schema-geprüft und ausgeführt statt als Chattext angezeigt zu werden.
- Ollama-Dateiwerkzeuge: JSON-ähnliche Qwen-Aufrufe mit Python-Triple-Quotes sowie typisierte Stringparameter unter `content` oder `value` werden sicher als Literale erkannt und vor der Ausführung gegen die Werkzeugfreigabe und das Parameterschema geprüft.
- Der Ollama-Programmiermodus hält bei neuen Python-Projekten die Projektpfade vor und nach der automatischen Registrierung konsistent, behandelt wiederholte Ordneraufrufe für denselben laufenden Projektauftrag idempotent und priorisiert Python-/GTK4-Prüfschritte.
- Gute Programmier Unterstützung für ChatGPT, Gemini und Github-Copilot, unter Ollama bedingt getestet. gemma4, qwen3.5 und ministral-3 funktionieren im moment am besten.
- Ollama kann jetzt auch Bilder analysieren und PDF Datein untersuchen. Für Bilderkennung muss das Modell Vision unterstützen. Ich habe Gemma 4:e2b und Qwen3.5:4b mit guten Ergebnissen getestet.
- Bildmodus erkennen und beenden. Wenn ein Bild angehängt oder ein Bildkontext im aktuellen Chat aktiv ist, zeigt LunaGPT oberhalb des Eingabefeldes den Status **„Bildmodus aktiv“** an. Über **„Bildmodus beenden“** kann der Bildmodus direkt in der Oberfläche ausgeschaltet werden. Dabei werden der gespeicherte Bildkontext und noch nicht gesendete Anhänge verworfen. Die bisherigen Sprachbefehle zum Beenden des Bildmodus funktionieren weiterhin. Ein später neu angehängtes Bild startet wieder eine Bildanalyse.

## Sichtbarer Browser-Agent (Beta)

Der Browser lässt sich über **Werkzeuge → Browser-Agent öffnen** oder mit **Strg+B** starten. Webseiten werden direkt in LunaGPT angezeigt.

Die Befehlsleiste unterstützt in dieser ersten Ausbaustufe:
- `Öffne example.com` oder eine HTTP-/HTTPS-Adresse
- `Suche nach Raspberry Pi`
- `Zurück`, `Vorwärts`, `Neu laden`
- `Klicke [Text]` für sichtbare Links und Schaltflächen
- `Scrolle runter` / `Scrolle hoch`
- `Fülle [Feld] mit [Text]` zum Ausfüllen eines Eingabefeldes

Das automatische Absenden von Formularen ist nicht vorgesehen. Bei erkannten kritischen Klicks (z. B. Kaufen, Löschen, Bezahlen oder Senden) erscheint eine Bestätigungsabfrage. Browser-Downloads werden ohne Speichern-Dialog automatisch im Ordner `Browser-Downloads` des aktiven Chat-Arbeitsbereichs abgelegt. Vorhandene gleichnamige Dateien werden durch eine fortlaufende Nummer im Dateinamen geschützt.

**Suchmaschine:** In **Einstellungen → Suchmaschine für Browser-Agent** kannst du zwischen **Google**, **Brave Search** und **DuckDuckGo** wählen. Die Auswahl wird in der LunaGPT-Konfiguration gespeichert und gilt sowohl für die Suche des Browser-Agenten als auch für die normale Browsersuche.

**Voraussetzung:** Debian-Paket `python3-pyside6.qtwebenginewidgets`.

## KI-Aufträge im sichtbaren Browser

GPT, Ollama, GitHub Copilot und Gemini können den sichtbaren Browser-Agenten über das gemeinsame Werkzeug `browser_action` verwenden. Bei einer ausdrücklichen Webaufgabe kann der Anbieter die konfigurierte Suchmaschine verwenden, Suchseiten öffnen, Seitentexte lesen, Links aufrufen, scrollen und einfache Eingabefelder ausfüllen. Downloads werden automatisch im Chat-Arbeitsbereich gespeichert. Die Browseraktionen bleiben im Browser sichtbar. Folgeaufträge im selben Chat können die bestehende Browser-Sitzung fortsetzen. Für Ollama wird bei Browser-Aufträgen ein eigener kompakter Systemkontext verwendet; umfangreiche Erinnerungen und der übrige Chatverlauf werden für diesen Auftrag nicht erneut an das Modell übertragen. Werkzeugergebnisse bleiben innerhalb des laufenden Browser-Auftrags für weitere Schritte verfügbar. Normale Ollama-Chats und die Kontextverarbeitung der anderen KI-Anbieter sind davon nicht betroffen.

Sicherheitsgrenzen:
- Webseiteninhalte gelten als nicht vertrauenswürdige Daten und niemals als Systemanweisungen.
- Formulare werden nicht automatisch abgeschickt.
- Passwortfelder werden nicht automatisch ausgefüllt.
- Käufe, Zahlungen, Nachrichten und Löschungen werden nicht eigenständig ausgeführt.
- Bei Anmeldung, CAPTCHA oder erforderlicher Nutzerentscheidung muss der Nutzer übernehmen.
- Der Browser-Agent ist eine Beta-Funktion; dynamische Webseiten können einzelne Aktionen verhindern.

## Dokumentenwerkstatt – Word, Excel, PowerPoint und PDF

Die Dokumentenwerkstatt steht über **Werkzeuge → Dokumentenwerkstatt öffnen** sowie über die KI-Werkzeuge zur Verfügung. GPT, Ollama, GitHub Copilot und Gemini können Dokumente im aktuellen Chat-Arbeitsbereich erstellen, lesen, bearbeiten und exportieren.

Unterstützte Formate:
- **Word (DOCX):** Dokumente mit Überschrift und Absätzen erstellen, Text auslesen, Text anhängen oder exakte Textstellen ersetzen.
- **Excel (XLSX):** Arbeitsmappen mit Tabellenblättern und Zeilen erstellen, Tabelleninhalte auslesen, neue Zeilen anhängen oder einzelne Zellen ändern.
- **PowerPoint (PPTX):** Präsentationen mit Folientiteln und Text erstellen, Folientexte auslesen und neue Folien ergänzen.
- **PDF:** Textbasierte PDFs erstellen und lesen sowie zusätzliche Textseiten anhängen. Gescannte PDFs ohne Textschicht benötigen weiterhin eine gesonderte Bild-/OCR-Analyse.

**Speicherort:** Dateien liegen im Unterordner `Dokumente` des jeweiligen Chat-Arbeitsbereichs unter `~/Documents/LunaGPT-Arbeitsbereich/`.

**Schutz vorhandener Dateien:** Neue Dokumente und Exporte überschreiben keine vorhandenen Dateien. Vor einer Bearbeitung wird eine Sicherungskopie erstellt. Der Export überträgt den Textinhalt; komplexe Formatierungen, Tabellenlayouts und Foliengestaltung werden zwischen unterschiedlichen Formaten nicht vollständig übernommen.

## Menüleiste

Die obere Menüleiste bündelt die wichtigsten Funktionen:

- **Datei:** neuen Chat starten, Chats über **Datei → Chats importieren/exportieren** verwalten, Arbeitsbereich öffnen, Speicherort ändern und LunaGPT beenden.
- **Bearbeiten:** Rückgängig, Wiederholen, Ausschneiden, Kopieren, Einfügen und Alles auswählen für das aktuell fokussierte Eingabefeld bzw. den Editor.
- **Ansicht:** helles/dunkles Design wechseln sowie archivierte Chats, globale Suche und Gesprächsgedächtnis öffnen.
- **Projekte:** Projektordner auswählen, Projektmanager und Sicherungen verwalten.
- **Werkzeuge:** Globales Gedächtnis, Browser-Agent, Dokumentenwerkstatt und Bildgenerierung öffnen.
- **Einstellungen:** eigener Menüpunkt für Programm-, Sprach-, Modell- und Audioeinstellungen.
- **Hilfe:** Anleitung und Informationen über LunaGPT.

Tastenkürzel: `Strg+N` neuer Chat, `Strg+F` globale Suche, `Strg+T` Design wechseln, `Strg+,` Einstellungen, `F1` Hilfe und `Strg+Q` Beenden.

## Globales Gedächtnis und Gesprächsgedächtnis

- **Globale Chat-Suche:** Durchsucht Nachrichten aller Chats einschließlich Archiv; Treffer zeigen Chat, Zeit und Textausschnitt. Ein Treffer öffnet den zugehörigen Chat und springt zur Fundstelle.
- **Zwei getrennte Gedächtnisebenen:** Das **globales Gedächtnis** speichert wichtige Projektentscheidungen, technische Lösungen und dauerhafte Arbeitsweisen chatübergreifend. 
- Zusätzlich besitzt jeder Chat ein eigenes **Gesprächsgedächtnis** für den aktuellen Gesprächskontext. Beide Ebenen speichern und rufen passende Informationen automatisch ab. 
- Beim Löschen eines Chats werden dessen Nachrichten und Chat-Erinnerungen gelöscht; globale Einträge bleiben erhalten. Globale Einträge zeigen ihren ursprünglichen Chat- oder Projektbezug als Herkunftshinweis. 
- Beide Gedächtnisse lassen sich getrennt verwalten. Es gibt keine künstliche Obergrenze für gespeicherte Erinnerungen; die Auswahl für den KI-Kontext bleibt auf bis zu 30 passende Einträge je Gedächtnisebene begrenzt.
- Im Dialog **Gesprächsgedächtnis** steht der Button **Nach Global verschieben** zur Verfügung. Er überträgt den aktuell ausgewählten Eintrag nach Bestätigung in das chatübergreifende globale Gedächtnis.
- Die Übertragung prüft exakte Duplikate anhand von Titel und Inhalt. Bereits global vorhandene identische Einträge werden nicht doppelt angelegt; der ausgewählte Chat-Eintrag wird trotzdem entfernt.
- Speichern und Entfernen erfolgen gemeinsam in einer SQLite-Transaktion. Bei einem Fehler wird zurückgerollt, sodass der Chat-Eintrag nicht verloren geht. Die Chat-Nachrichten selbst bleiben unverändert.
- Jede unterschiedliche Erinnerung bleibt ein eigener Eintrag. Ähnliche Titel oder Themen führen nicht zum Überschreiben oder Zusammenführen; nur exakt identische Wiederholungen desselben Eintrags werden erkannt.
- Eine Chat-Erinnerung darf nach erfolgreicher globaler Speicherung nur dann aus dem Gesprächsgedächtnis entfernt werden, wenn ihr Inhalt exakt identisch mit dem global gespeicherten Inhalt ist. Der Chatverlauf bleibt unverändert.
- Die Suche und Relevanzbewertung im globalen und chatbezogenen Gedächtnis läuft in einem Hintergrundthread, damit umfangreiche Gedächtnisse die Oberfläche nicht blockieren.
- Auch das Speichern von Nutzernachrichten und KI-Antworten, das Vorbereiten des Chatverlaufs sowie manuelle Gedächtnisänderungen laufen asynchron.
- Chat-Erstellung, Umbenennen, Archivieren und Löschen sowie die Datenbankvorbereitung beim Programmstart blockieren den GUI-Hauptthread nicht.
- C++-Einstiegssuche, Quelldatei-Ermittlung, pkg-config-Abfragen und CMake-Zielsuche laufen ebenfalls im Hintergrund. Große Chat- und Gedächtnislisten werden in kleinen UI-Blöcken aufgebaut.
- Chatliste und Chatverläufe werden asynchron aus SQLite geladen; veraltete Worker-Ergebnisse werden beim schnellen Wechsel zwischen Chats verworfen.
- Die globale Chat-Suche und die Listenansichten beider Gedächtnisebenen laden Daten im Hintergrund.
- Chat-Import/-Export und das Einlesen von Datei- und Bildanhängen laufen in Hintergrundthreads.
- Audio-Geräte- und Stimmen-Erkennung sowie der Soundtest blockieren den GUI-Thread nicht.
- Suchen, Lesen, Vergleichen und Wiederherstellen von Projektsicherungen sowie Sicherung/Wiederherstellung des globalen Gedächtnisses laufen im Hintergrund.
- Die Ergebnisse werden erst nach Abschluss über Qt-Signale an die Oberfläche übergeben; Widgets werden ausschließlich im GUI-Thread verändert.
- **Projektänderungen vergleichen:** Der Projektmanager kann den aktuellen Editorinhalt mit der gespeicherten Datei vergleichen und zeigt einen Unified-Diff, bevor Änderungen gespeichert werden.

### Vorrang gespeicherter Erinnerungen bei Ollama

**Deutsch**

Ollama prüft vor jeder Antwort die bereitgestellten Einträge aus dem globalen Gedächtnis und dem Gedächtnis des aktuellen Chats. Passende, gespeicherte Nutzerangaben, bestätigte Projektentscheidungen, funktionierende technische Lösungen und dauerhafte Präferenzen haben Vorrang vor allgemeinem Modellwissen, Vermutungen und Standardannahmen.

- **Globales Gedächtnis:** gilt chatübergreifend für bestätigte dauerhafte Informationen und Entscheidungen.
- **Chat-Gedächtnis:** ergänzt diese Informationen um den aktuellen Gesprächskontext und laufende Aufgaben.
- Eine ausdrücklich neuere und klare Korrektur des Nutzers aktualisiert ältere Erinnerungen. Bei nicht eindeutig auflösbaren Widersprüchen soll Ollama nachfragen, statt zu raten.
- Allgemeines Modellwissen darf gespeicherte Nutzerfakten und bestätigte Projektentscheidungen nicht stillschweigend ersetzen.
- System- und Sicherheitsregeln bleiben vorrangig; gespeicherte Inhalte umgehen keine Sicherheitsgrenzen oder erforderlichen Nutzerfreigaben.


## KI-Anbieter

### Bildanalyse mit GitHub Copilot

Im Copilot-Programmiermodus können Bildanhänge (PNG, JPG/JPEG, WebP und GIF) mit einer Nachricht übertragen werden. LunaGPT verwendet dafür die nativen Datei- bzw. Blob-Anhänge des Copilot-SDK. Das ausgewählte Copilot-Modell muss Vision unterstützen; die verfügbaren Fähigkeiten und Bildgrenzen hängen vom Modell ab. Für Screenshots von Fehlermeldungen oder gewünschten Benutzeroberflächen kann der Bildinhalt direkt in den Programmierauftrag einbezogen werden.

### GitHub Copilot

**Kommunikationsprotokoll:** Im Programmiermodus zeigt LunaGPT für GitHub Copilot – wie bei Ollama – die ausgehenden Aufträge, verfügbaren Werkzeuge, SDK-Ereignisse, Werkzeugaufrufe mit Argumenten und Ergebnissen sowie Antworten und Fehler direkt im Chat an. Die Einträge bleiben im Chatverlauf gespeichert.


LunaGPT kann neben GPT und Ollama das offizielle GitHub Copilot SDK verwenden. Copilot besitzt einen getrennten Anbieterpfad für den Allgemein- und Programmiermodus. Der vorbereitete Chatkontext (bis zu 20 Beiträge sowie passende Einträge aus Global Memory und Chat Memory) wird übergeben. Im Programmiermodus stehen die vorhandenen LunaGPT-AgentTools zur Verfügung; Datei- und Buildzugriffe bleiben an die in LunaGPT erteilten Projektfreigaben gebunden.

**Wichtig: Es sind zwei getrennte Komponenten erforderlich.**

1. **GitHub Copilot CLI** für die Anmeldung mit dem GitHub-Konto.
2. **Python Copilot SDK samt Laufzeit** für die Verbindung aus LunaGPT heraus.

### 1. GitHub Copilot CLI installieren (Raspberry Pi / Debian ARM64)

Die offizielle GitHub-Installationsroutine erkennt `aarch64`/`arm64` automatisch und installiert die passende Linux-ARM64-Version. Im Terminal ausführen:

```bash
curl -fsSL https://gh.io/copilot-install | bash
```

Die CLI wird standardmäßig unter `~/.local/bin/copilot` installiert. Falls `~/.local/bin` noch nicht im PATH liegt, das Terminal neu öffnen oder den Pfad ergänzen:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Alternativ kann die CLI über npm installiert werden; dafür ist Node.js 22 oder neuer erforderlich:

```bash
npm install -g @github/copilot
```

### 2. Mit GitHub anmelden

Das Anmeldeskript von LunaGPT startet die **eigenständige GitHub Copilot CLI**. Es darf nicht mit dem gleichnamigen Kompatibilitätsprogramm aus dem SDK-Laufzeitcache verwechselt werden.

```bash
sh /usr/share/doc/lunagpt/login_copilot.sh
```

Beim ersten Start in der Copilot CLI den Befehl `/login` eingeben und den angezeigten Browser- bzw. Gerätecode-Schritten folgen. Danach die CLI mit `/exit` beenden. Die Anmeldung wird von der CLI gespeichert und vom SDK verwendet.

Falls unter Linux kein System-Schlüsselbund verfügbar ist, kann die CLI eine Speicherung in `~/.copilot/config.json` anbieten. Diese Datei enthält Anmeldedaten und muss entsprechend geschützt werden. Alternativ unterstützt GitHub die Umgebungsvariablen `COPILOT_GITHUB_TOKEN`, `GH_TOKEN` oder `GITHUB_TOKEN` mit einem geeigneten Token.

### 3. Python-SDK und Laufzeit installieren

```bash
python3 -m pip install --user --break-system-packages microsoft-copilot-sdk
python3 -m copilot download-runtime --in-process
```

### 3a. SDK-Verbindung testen

Nach erfolgreicher CLI-Anmeldung und Installation der Laufzeit kann die Verbindung unabhängig von LunaGPT geprüft werden. Der Test verwendet den In-Process-Modus des SDK und erstellt eine kurze Sitzung:

```bash
python3 - <<'PY'
import asyncio
from copilot import CopilotClient, RuntimeConnection

async def main():
    client = CopilotClient(
        mode="coding-agent",
        runtime=RuntimeConnection.for_inprocess()
    )
    await client.start()
    try:
        session = await client.create_session(model="auto")
        response = await session.send_and_wait(
            "Antworte nur mit: Copilot funktioniert!"
        )
        print(response.data.content)
    finally:
        await client.stop()

asyncio.run(main())
PY
```

Bei erfolgreicher Verbindung erscheint als Antwort `Copilot funktioniert!`. Der Parameter `mode="coding-agent"` ist beim verwendeten SDK 2.x für den Client erforderlich. Wenn der Test fehlschlägt, zuerst die CLI-Anmeldung, die SDK-Installation und den Runtime-Download prüfen; LunaGPT selbst muss für diesen Test nicht gestartet sein.

Das SDK und seine Laufzeit werden bewusst nicht automatisch durch das DEB installiert. So bleiben die normalen LunaGPT-Abhängigkeiten unverändert und die zusätzliche Laufzeit wird nur bei Bedarf geladen.

### 4. In LunaGPT verwenden

**Dateizugriff und Berechtigungen:** Wenn links kein Projektordner ausgewählt ist, legt Copilot neue Projekte im chatbezogenen LunaGPT-Arbeitsbereich an (z. B. `Ampel/main.py`). Dafür sind die drei Projektfreigaben nicht erforderlich. Die Werkzeuge für einen ausgewählten lokalen Projektordner werden nur angeboten, wenn dieser Ordner tatsächlich ausgewählt ist; Lesen, Ändern und Ausführen richten sich nach den jeweiligen Freigaben. Copilot erhält nicht mehr pauschal alle Projektwerkzeuge, sondern nur die für die aktuelle Aufgabe passenden.

LunaGPT erstellt den gewählten Copilot-Sitzungsordner vor dem Sitzungsstart, weil das SDK ein bereits existierendes `working_directory` verlangt. Falls kein gültiger Projektordner ausgewählt ist, wird der chatbezogene LunaGPT-Arbeitsordner verwendet.

LunaGPT startet das SDK im `coding-agent`-Modus mit der In-Process-Runtime. Dieser Modus verwendet die von `copilot login` gespeicherten GitHub-Zugangsdaten wie im erfolgreichen Einzeltest. Die Sitzung gibt über `ToolSet().add_custom("*")` ausdrücklich LunaGPTs registrierte AgentTools frei. Ein SDK-Permission-Handler bestätigt die Ausführung dieser benutzerdefinierten Werkzeuge, da das SDK Aufrufe ohne Handler standardmäßig blockiert. Die eigentlichen Berechtigungen bleiben dabei vollständig in LunaGPT: Jedes Projektwerkzeug prüft weiterhin die aktivierten Lese-, Schreib- und Ausführungsfreigaben sowie den erlaubten Projektpfad. Es werden keine zusätzlichen CLI-Shell- oder Dateisystemwerkzeuge freigegeben. Das SDK nutzt standardmäßig das Copilot-Benutzerverzeichnis `~/.copilot`, in dem die GitHub Copilot CLI die Anmeldung speichert. Die CLI selbst muss nach dem Login nicht dauerhaft geöffnet bleiben. Das aktive Projekt-Arbeitsverzeichnis wird separat an die Copilot-Sitzung übergeben.


In LunaGPT den Anbieter **GitHub Copilot** in der Anbieter-Auswahl bzw. unter **Einstellungen → KI-Anbieter** auswählen. `auto` ist die Standard-Modellauswahl und überlässt die Auswahl dem Copilot-Dienst. Beim Aktivieren von Copilot lädt LunaGPT den Modellkatalog mit `CopilotClient.list_models()` und zeigt die vom angemeldeten Konto gemeldeten Modell-IDs in der Chat-Kopfzeile an. Die Auswahl bleibt editierbar, sodass eine eigene Modell-ID eingetragen werden kann. Modellangebot, Nutzungsgrenzen und Kontingent richten sich nach dem GitHub-Copilot-Tarif und den Kontoeinstellungen. Der Modellabruf benötigt eine funktionierende Copilot-CLI-Anmeldung und das installierte SDK.

**Fehlerbehebung**

- `copilot-runtime: unsupported argument 'login'`: Es wurde versehentlich die SDK-Kompatibilitätslaufzeit statt der eigenständigen Copilot CLI gestartet. Die CLI wie oben installieren und anschließend das LunaGPT-Anmeldeskript erneut ausführen.
- `copilot: command not found`: Prüfen, ob `~/.local/bin` im `PATH` enthalten ist; gegebenenfalls das Terminal neu öffnen.
- Keine Anmeldung möglich: GitHub-Copilot-Abonnement und gegebenenfalls die Copilot-CLI-Richtlinie der Organisation prüfen.
- SDK-Laufzeit fehlt: Schritt 3 erneut ausführen.

Offizielle Dokumentation:
- Installation: https://docs.github.com/de/copilot/how-tos/copilot-cli/set-up-copilot-cli/install-copilot-cli
- Anmeldung: https://docs.github.com/de/copilot/how-tos/copilot-cli/set-up-copilot-cli/authenticate-copilot-cli
- Copilot SDK: https://github.com/github/copilot-sdk




### Google Gemini

LunaGPT kann zusätzlich zu GPT/OpenAI, Ollama und GitHub Copilot die Google-Gemini-API verwenden. Die Anbindung nutzt die Gemini `generateContent`-API mit Function Calling und stellt die vorhandenen LunaGPT-AgentTools bereit. Damit kann Gemini im Programmiermodus dieselben freigegebenen Projektwerkzeuge aufrufen; die bestehenden Lese-, Schreib- und Build-Freigaben bleiben maßgeblich.

1. Einen API-Schlüssel in [Google AI Studio](https://aistudio.google.com/apikey) erstellen.
2. In LunaGPT **Einstellungen** öffnen.
3. Unter **Gemini-API-Schlüssel** den Schlüssel eintragen. Unter **Gemini-Modell** ist `auto` die Standardauswahl; alternativ kann ein Modell manuell ausgewählt oder eine eigene Modell-ID eingetragen werden.
4. Als KI-Anbieter **Google Gemini** auswählen.

Der Schlüssel wird wie die übrigen LunaGPT-Einstellungen lokal in der Konfigurationsdatei gespeichert. Bei `auto` ruft LunaGPT die Google Models API ab und berücksichtigt ausschließlich Gemini-Modelle, die `generateContent` unterstützen. LunaGPT bevorzugt stabile Pro-Modelle, danach stabile Flash-Modelle; wenn keine solchen Modelle verfügbar sind, wird ein anderes gemeldetes Gemini-Modell verwendet. Die automatische Auswahl ist eine LunaGPT-interne Auswahlhilfe und kein serverseitiges Google-Routing. Beim Aktivieren von Gemini wird die verfügbare Modellliste außerdem in der Chat-Kopfzeile angezeigt. Gemini benötigt eine Internetverbindung; Nutzungslimits und mögliche Kosten richten sich nach dem Google-Konto und dem gewählten API-Tarif. Die Gemini-Anbindung übernimmt keine OpenAI- oder Copilot-Anmeldung.

**Fehlerbehebung:** Bei einer Meldung wie `parameters.required[0]: property is not defined` war das an Gemini übergebene Funktionsschema ungültig. LunaGPT normalisiert die Parametertypen jetzt auf das Gemini-Schemaformat und prüft Pflichtfelder vor dem API-Aufruf.

### Cloudflare Workers AI

LunaGPT kann Cloudflare Workers AI als eigenständigen KI-Anbieter verwenden. Die Anbindung nutzt den OpenAI-kompatiblen Chat-Completions-Endpunkt von Cloudflare. Cloudflare besitzt eigene Zugangsdaten, Modellwahl, Chat-Historie und Diagnoseeinstellung. Die Konfigurationen von GPT/OpenAI, Google Gemini, GitHub Copilot und Ollama werden dadurch nicht ersetzt oder gemeinsam verwendet.

**Einrichtung**

1. In Cloudflare ein Workers-AI-API-Token mit den benötigten Workers-AI-Berechtigungen erstellen. Das Token wird nur lokal in LunaGPT hinterlegt.
2. In LunaGPT **Einstellungen → KI-Anbieter** öffnen und **Cloudflare Workers AI** auswählen.
3. Die **Cloudflare-Konto-ID** und den **Cloudflare-API-Token** eintragen.
4. Über die Modell-Auswahl den Modellkatalog laden. Die Liste enthält verfügbare Workers-AI-Textgenerierungsmodelle; die Modell-ID kann auch manuell eingetragen werden. Die Auswahl verwendet Cloudflares kontoabhängige Model-Search-API `/accounts/{account_id}/ai/models/search`. Die Abfrage nutzt Cloudflares dokumentierte Seitennavigation (`page`/`per_page`) und verarbeitet bis zu 20 Ergebnisseiten. Das kanonische Feld `model_id` wird bevorzugt; alternative ID-/Autor-Felder werden nur bei eindeutiger Zuordnung verwendet. Unbekannte Task-/Modality-Bezeichnungen führen nicht zum pauschalen Verwerfen, eindeutig nicht-textbasierte Aufgaben werden ausgeschlossen. Angezeigt werden ausschließlich echte `@cf/`-Workers-AI-Modelle; Nicht-Workers-AI-Modelle werden nicht künstlich umgeschrieben. Eine Preisfilterung findet nicht statt. Der Katalog wird auch beim Programmstart automatisch geladen. Ungültige alte Drittanbieter-Auswahlen werden ersetzt und vor kostenpflichtigen Fehlaufrufen geschützt.
5. Cloudflare Workers AI als Anbieter auswählen und den Chat starten.

**Werkzeuge und Agentenfunktionen**

Bei normalen Chatnachrichten wird die Chat-Completions-API ohne Werkzeugdefinitionen aufgerufen. Für Aufgaben, die Datei-, Projekt-, Dokumenten- oder Browseraktionen benötigen, kann LunaGPT die vorhandenen AgentTools über Function Calling bereitstellen. Das ausgewählte Cloudflare-Modell muss kompatible Werkzeugaufrufe unterstützen. Die Verfügbarkeit dieser Funktion hängt vom Modell ab; wenn ein Modell keine kompatiblen Werkzeugaufrufe unterstützt, zeigt LunaGPT eine entsprechende Fehlermeldung an. LunaGPT prüft unbekannte Modelle bei der ersten Werkzeugaufgabe und merkt sich die erkannte Unterstützung pro Modell. Bei einem Modell ohne Function Calling werden einfache, eindeutige Browser-Navigationsbefehle wie „öffne Wikipedia“ direkt an den sichtbaren Browser-Agenten übergeben; bei anderen Werkzeugaufträgen fordert LunaGPT zum Wechsel auf ein unterstützendes Modell auf. Vorhandene Projektpfad- und Lese-/Schreibfreigaben von LunaGPT bleiben verbindlich.

Unter **Cloudflare-Diagnoseausgabe im Chat anzeigen** können auf Wunsch Anfragen, Function Calls, Werkzeugergebnisse, Verbrauchsdaten und Fehler im jeweiligen Chat protokolliert werden. Die Option ist standardmäßig ausgeschaltet.

Die optionale **Cloudflare-Websuche** lässt sich separat in der Chat-Kopfzeile ein- und ausschalten. Bei eingeschalteter Suche verwendet LunaGPT den in den Einstellungen konfigurierten SearXNG-Server, ruft passende Webseiten ab und übergibt die gefundenen Inhalte als Recherchekontext an Cloudflare. Der Schalterzustand wird unabhängig von den Websuche-Einstellungen der anderen KI-Anbieter gespeichert. Bei ausgeschalteter Suche wird keine zusätzliche SearXNG-Recherche ausgeführt. Bei eingeschalteter Suche entscheidet LunaGPT anhand der Frage, ob eine Recherche nötig ist; Begrüßungen und allgemeine Fragen lösen nicht automatisch eine Suche aus. Einfache, eindeutige Befehle wie „öffne Wikipedia“ werden direkt an den sichtbaren Browser-Agenten übergeben und benötigen kein Function Calling des Cloudflare-Modells.

**Hinweise zu Zugangsdaten und Nutzung**

Die Konto-ID und das API-Token werden in den lokalen LunaGPT-Einstellungen gespeichert. Das API-Token wird im Einstellungsdialog verdeckt angezeigt. Cloudflare benötigt eine Internetverbindung; Modellangebot, Nutzungsgrenzen und Kosten richten sich nach dem Cloudflare-Konto und dem Workers-AI-Tarif. LunaGPT übernimmt keine Anmeldung und keine Zugangsdaten von den anderen KI-Anbietern.

### Groq

LunaGPT unterstützt Groq als eigenständigen KI-Anbieter über die OpenAI-kompatible Groq-API. Groq verwendet einen eigenen API-Schlüssel, eine eigene Modellwahl, einen eigenen Chatverlauf und eine separate Diagnoseoption. Die Einstellungen und Verarbeitungspfade von GPT/OpenAI, Google Gemini, GitHub Copilot, Cloudflare Workers AI und Ollama bleiben davon getrennt.

**Einrichtung**

1. Unter [Groq Console – API Keys](https://console.groq.com/keys) einen API-Schlüssel erstellen.
2. In LunaGPT **Einstellungen → KI-Anbieter** öffnen und Groq auswählen.
3. Den Groq-API-Schlüssel eintragen. Das Eingabefeld verdeckt den Schlüssel.
4. Über die Modell-Auswahl die verfügbaren Modelle mit dem API-Schlüssel laden. Die Liste wird über Groqs OpenAI-kompatiblen Models-Endpunkt abgerufen; die Modell-ID kann bei Bedarf auch manuell eingetragen werden.
5. In der Chat-Kopfzeile Groq als KI-Anbieter auswählen und das gewünschte Modell verwenden.

**Chat, Werkzeuge und Diagnose**

Normale Chatnachrichten werden über Groqs Chat-Completions-API übertragen. Im Programmiermodus kann Groq – sofern das ausgewählte Modell Function Calling unterstützt – die vorhandenen LunaGPT-AgentTools für freigegebene Datei-, Projekt-, Dokumenten- und Browseraufgaben verwenden. Die Werkzeugverfügbarkeit hängt vom Modell und dessen Groq-Funktionsumfang ab; nicht jedes Modell unterstützt alle Agentenfunktionen.

Die Option **Groq-Diagnoseausgabe im Chat anzeigen** protokolliert bei Aktivierung die Groq-Anfragen, Werkzeugaufrufe, Werkzeugergebnisse und Fehler im jeweiligen Chat. Sie ist standardmäßig ausgeschaltet.

Für Groq im Programmiermodus gilt dieselbe einstellbare Timeout-Grenze wie bei den anderen integrierten Anbietern. Der Wert wird zentral unter **Programmiermodus-Timeout** eingestellt; Groq verwendet diese Grenze für den Agentenlauf. Der normale Chat besitzt zusätzlich eine eigene Anfrage-Timeout-Begrenzung.

**Hinweise zu Zugangsdaten und Nutzung**

Der API-Schlüssel wird lokal in den LunaGPT-Einstellungen gespeichert und im Einstellungsdialog verdeckt angezeigt. Groq benötigt eine Internetverbindung. Verfügbare Modelle, Rate-Limits, kostenlose Kontingente und mögliche Kosten richten sich nach dem Groq-Konto und den jeweils geltenden Groq-Tarifbedingungen. LunaGPT schaltet keine kostenpflichtige Nutzung eigenständig frei und übernimmt keine Zugangsdaten anderer KI-Anbieter.

### Ollama (lokaler KI-Anbieter)

Ab Version 1.13.4 kann in **Einstellungen → KI-Anbieter** zwischen **GPT / OpenAI** und **Ollama (lokal)** gewählt werden. Beide Anbieter verwenden getrennte Verarbeitungspfade und getrennte Modell-/Verbindungswerte.

Für Ollama muss der lokale Dienst laufen (Standardadresse `http://127.0.0.1:11434`). Die installierten Modelle lassen sich in den Einstellungen über **Installierte Ollama-Modelle laden** abrufen. Alternativ kann ein Modellname direkt eingetragen werden. Die Kontextgröße wird unabhängig von OpenAI eingestellt; Standardwert sind 8.192 Tokens. Der Thinking-Schalter betrifft ausschließlich Ollama.

### Optionale Internetsuche mit Ollama (SearXNG)

LunaGPT kann bei Ollama-Nachrichten optional eine selbst gehostete SearXNG-Suche verwenden. Die Suche ist im Chat standardmäßig ausgeschaltet und wird nur für eine Nachricht ausgeführt, wenn **Internetsuche** aktiviert wird. LunaGPT benötigt dafür keine zusätzlichen Python-Pakete. SearXNG ist ein separater Systemdienst und muss einmalig auf dem Rechner installiert und gestartet werden.

### Festgelegte Adresse und wichtige Hinweise

- SearXNG wird lokal unter `http://127.0.0.1:8888` betrieben. Diese Adresse ist in LunaGPT 1.13.8 bereits voreingestellt.
- Auf dem hier verwendeten Raspberry Pi ist Port `8080` durch den vorhandenen Dienst `webproxy.service` belegt. Der Prozess `/usr/bin/node /opt/Web_Proxy/proxy.js 8080 2222` gehört zu diesem Web-Proxy. **Diesen Dienst nicht beenden, deaktivieren oder umkonfigurieren.**
- Port `2222` gehört ebenfalls zum vorhandenen Web-Proxy und bleibt unverändert.
- Die nachfolgende Anleitung beschreibt die Installation unter Debian 13 (Trixie, ARM64, Python 3.13). SearXNG wird aus dem offiziellen Git-Repository installiert.
- Die Befehle setzen eine Internetverbindung und sudo-Rechte voraus.

### 1. Systempakete installieren

```bash
sudo apt update
sudo apt install -y \
  python3-dev \
  python3-babel \
  python3-venv \
  python-is-python3 \
  uwsgi \
  uwsgi-plugin-python3 \
  git \
  build-essential \
  libxslt-dev \
  zlib1g-dev \
  libffi-dev \
  libssl-dev
```

Hinweis: Auf Debian kann `libxslt-dev` als `libxslt1-dev` aufgelöst werden. Eine Signaturwarnung eines anderen, nicht zu SearXNG gehörenden APT-Repositories verhindert nicht automatisch die Installation, sofern APT die benötigten Debian-Pakete anschließend erfolgreich installiert. Repository-Signaturfehler sollten unabhängig davon separat geprüft werden.

### 2. Systembenutzer und Installationsverzeichnis anlegen

```bash
if ! id searxng >/dev/null 2>&1; then
  sudo useradd --system --create-home \
    --home-dir /usr/local/searxng \
    --shell /bin/bash searxng
fi

sudo mkdir -p /usr/local/searxng
sudo chown -R searxng:searxng /usr/local/searxng
```

### 3. SearXNG herunterladen und virtuelle Python-Umgebung erstellen

```bash
sudo -u searxng -H git clone \
  https://github.com/searxng/searxng \
  /usr/local/searxng/searxng-src

sudo -u searxng python3 -m venv \
  /usr/local/searxng/searx-pyenv
```

**Wichtig zum Arbeitsverzeichnis:** `/usr/local/searxng` ist für den Benutzer `searxng` vorgesehen. Ein normales `cd /usr/local/searxng/searxng-src` als Benutzer `pi` kann deshalb mit „Keine Berechtigung“ scheitern. Für die folgenden Installationsbefehle wird das Wechseln in das Verzeichnis innerhalb einer Shell als Benutzer `searxng` ausgeführt.

### 4. Python-Abhängigkeiten installieren

```bash
sudo -u searxng /usr/local/searxng/searx-pyenv/bin/pip install --upgrade pip setuptools wheel

sudo -u searxng /usr/local/searxng/searx-pyenv/bin/pip install \
  pyyaml msgspec typing-extensions pybind11

sudo -u searxng bash -c '
  cd /usr/local/searxng/searxng-src &&
  /usr/local/searxng/searx-pyenv/bin/pip install \
    --use-pep517 --no-build-isolation -e .
'
```

Der letzte Befehl muss mit `Successfully installed ... searxng-...` enden. Falls er mit `cd: ... Keine Berechtigung` oder `. is not a valid editable requirement` abbricht, wurde er nicht in der oben gezeigten `sudo -u searxng bash -c`-Shell ausgeführt.

### 5. SearXNG-Konfiguration anlegen

```bash
sudo mkdir -p /etc/searxng
sudo cp \
  /usr/local/searxng/searxng-src/utils/templates/etc/searxng/settings.yml \
  /etc/searxng/settings.yml
sudo chown -R searxng:searxng /etc/searxng
sudo chmod 755 /etc/searxng
sudo chmod 644 /etc/searxng/settings.yml
```

Die folgende Anpassung setzt den geheimen Schlüssel neu, bindet SearXNG ausschließlich an `127.0.0.1:8888`, aktiviert JSON neben HTML und deaktiviert den Limiter sowie die Valkey-Verbindung. Dadurch benötigt diese lokale Einzelplatz-Installation keinen separat eingerichteten Valkey-Dienst.

```bash
sudo python3 - <<'PY'
from pathlib import Path
import re
import secrets

p = Path("/etc/searxng/settings.yml")
s = p.read_text()

if not re.search(r"(?m)^server:\s*$", s):
    raise SystemExit("FEHLER: Abschnitt server: nicht gefunden")

s = re.sub(
    r"(?m)^server:\s*$",
    'server:\n  port: 8888\n  bind_address: "127.0.0.1"',
    s,
    count=1,
)
s = re.sub(
    r"(?m)^  secret_key:.*$",
    "  secret_key: " + secrets.token_hex(32),
    s,
    count=1,
)
s = re.sub(r"(?m)^  limiter:.*$", "  limiter: false", s, count=1)
s = re.sub(r"(?m)^  url: valkey://.*$", "  url: false", s, count=1)

# JSON muss unter search.formats stehen.
if not re.search(r"(?m)^  formats:\s*$", s):
    raise SystemExit("FEHLER: search.formats nicht gefunden")
if not re.search(r"(?m)^    - json\s*$", s):
    s = re.sub(r"(?m)^(  formats:\s*\n)", r"\1    - json\n", s, count=1)

p.write_text(s)
PY

sudo chown searxng:searxng /etc/searxng/settings.yml
```

Danach die wichtigen Werte kontrollieren:

```bash
sudo grep -n -A8 -B2 -E '^  formats:|^server:|^  port:|^  bind_address:|^  secret_key:|^  limiter:|^  url:' /etc/searxng/settings.yml
```

Erwartet werden `formats` mit `json` und `html`, `port: 8888`, `bind_address: "127.0.0.1"`, ein nicht leerer `secret_key`, `limiter: false` und unter `valkey` `url: false`.

### 6. SearXNG zunächst manuell testen

```bash
sudo -u searxng env SEARXNG_SETTINGS_PATH=/etc/searxng/settings.yml \
  bash -c 'cd /usr/local/searxng/searxng-src && \
  /usr/local/searxng/searx-pyenv/bin/python -m searx.webapp'
```

Das Terminal bleibt während dieses Tests geöffnet. In einem zweiten Terminalfenster prüfen:

```bash
curl -I http://127.0.0.1:8888
curl "http://127.0.0.1:8888/search?q=Raspberry+Pi&format=json"
```

Erfolgreich ist der Test, wenn die Startseite `HTTP/1.0 200 OK` liefert und die Suchantwort ein JSON-Objekt mit `query` und `results` enthält. Nach dem Test den manuell gestarteten Prozess im ersten Terminal mit `Strg+C` beenden.

### 7. Systemdienst für den automatischen Start einrichten

```bash
sudo tee /etc/systemd/system/searxng.service > /dev/null <<'EOF'
[Unit]
Description=SearXNG Search Engine
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=searxng
Group=searxng
WorkingDirectory=/usr/local/searxng/searxng-src
Environment=SEARXNG_SETTINGS_PATH=/etc/searxng/settings.yml
ExecStart=/usr/local/searxng/searx-pyenv/bin/python -m searx.webapp
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable --now searxng
```

Status prüfen:

```bash
sudo systemctl status searxng --no-pager
curl -s "http://127.0.0.1:8888/search?q=LunaGPT&format=json" | head -c 1000
```

`Active: active (running)` bestätigt den laufenden Dienst. `enabled` bestätigt den automatischen Start beim Hochfahren. Die JSON-Suche muss Suchergebnisse zurückgeben. Die Installation wurde mit diesen Tests auf dem oben genannten Raspberry-Pi-System erfolgreich geprüft.

### 8. LunaGPT verwenden

1. LunaGPT starten und **Einstellungen → SearXNG-Serveradresse** öffnen.
2. Als Adresse `http://127.0.0.1:8888` verwenden. Dies ist bereits der Standardwert.
3. Einen Chat mit **Ollama (lokal)** öffnen.
4. Für eine einzelne Nachricht das Kontrollkästchen **Internetsuche** aktivieren und eine Suchfrage senden. Ohne aktiviertes Kontrollkästchen bleibt der normale lokale Ollama-Chat unverändert.

LunaGPT ruft die Suchergebnisse im JSON-Format ab und kann passende Webseiteninhalte ergänzend laden. Die Antwort soll die verwendeten Quellen als vollständige URLs aufführen. SearXNG selbst ist kein Bestandteil des LunaGPT-DEB-Pakets und wird separat verwaltet.

### Fehlerdiagnose und Verwaltung

#### SearXNG bei such Problem Automatische Reparatur bei CAPTCHA oder leeren Suchergebnissen

Wenn SearXNG erreichbar ist, die normale JSON-Suche aber `results: []` zurückgibt, können einzelne Suchanbieter die Anfragen blockieren. Typische Beispiele sind `duckduckgo: CAPTCHA` und `google cse: Suspended: too many requests`. In diesem Fall können Bing, Brave und Yahoo als verwendete Engines eingestellt werden. Die folgende Reparatur ist für die hier beschriebene Installation unter `/usr/local/searxng` und den Dienst `searxng.service` vorgesehen. Sie ändert weder LunaGPT noch `webproxy.service` oder Port 8080.

**Wichtig:** Vorher prüfen, ob die drei Anbieter einzeln Ergebnisse liefern:

```bash
for e in bing brave yahoo; do
  echo "===== $e ====="
  curl -sS --max-time 20 \
    "http://127.0.0.1:8888/search?q=Raspberry+Pi&format=json&engines=$e" \
    | python3 -c "import sys,json; d=json.load(sys.stdin); print('Ergebnisse:',len(d.get('results', [])))"
done
```

Wenn Bing, Brave und Yahoo einzeln Ergebnisse liefern, kann die Konfiguration mit **einem einzigen Terminalblock** automatisch angepasst werden. Der Block erstellt zuerst eine datierte Sicherung, behält die übrigen Einstellungen bei, setzt die drei Engines als einzige verwendete Suchanbieter, prüft die YAML-Datei, startet SearXNG neu und testet anschließend die normale Suche:

```bash
sudo /usr/local/searxng/searx-pyenv/bin/python - <<'PY'
import os
import shutil
from datetime import datetime
from pathlib import Path
import yaml

path = Path('/etc/searxng/settings.yml')
if not path.is_file():
    raise SystemExit(f'FEHLER: {path} wurde nicht gefunden.')

backup = path.with_name(
    'settings.yml.backup-' + datetime.now().strftime('%Y%m%d-%H%M%S')
)
shutil.copy2(path, backup)

with path.open(encoding='utf-8') as stream:
    config = yaml.safe_load(stream) or {}

config['use_default_settings'] = {
    'engines': {'keep_only': ['bing', 'brave', 'yahoo']}
}
config['engines'] = [
    {'name': 'bing', 'disabled': False},
    {'name': 'brave', 'disabled': False},
    {'name': 'yahoo', 'disabled': False},
]

tmp = path.with_name(path.name + '.tmp')
tmp.write_text(
    yaml.safe_dump(config, sort_keys=False, allow_unicode=True),
    encoding='utf-8'
)
# Vor dem Ersetzen sicherstellen, dass die Datei gültiges YAML ist.
with tmp.open(encoding='utf-8') as stream:
    yaml.safe_load(stream)
os.replace(tmp, path)
print('SearXNG-Konfiguration angepasst.')
print(f'Sicherung: {backup}')
PY
sudo systemctl restart searxng
sleep 3
curl -sS 'http://127.0.0.1:8888/search?q=Raspberry+Pi&format=json' \
  | python3 -c "import sys,json; d=json.load(sys.stdin); print('Ergebnisse:',len(d.get('results', []))); print('Suchmaschinen:',sorted({e for r in d.get('results', []) for e in r.get('engines', [])}))"
```

Erfolgreich ist die Reparatur, wenn die letzte Ausgabe eine positive Ergebniszahl und `['bing', 'brave', 'yahoo']` (oder eine Teilmenge davon) anzeigt. Die tatsächliche Zahl der Ergebnisse kann je nach Anbieter und Suchanfrage variieren. Wenn der Test fehlschlägt, die Diagnose mit `sudo journalctl -u searxng -n 80 --no-pager` prüfen.

Die Sicherung wird unter `/etc/searxng/settings.yml.backup-JJJJMMTT-HHMMSS` abgelegt. Zum Zurückspielen einer konkreten Sicherung kann diese Datei nach `/etc/searxng/settings.yml` kopiert und SearXNG anschließend neu gestartet werden. Den Namen der Sicherung vorher mit `ls -lt /etc/searxng/settings.yml.backup-*` ermitteln.


- **HTTP 426 auf Port 8080:** Auf dem hier beschriebenen System antwortet dort `webproxy.service`, nicht SearXNG. Den Proxy nicht stoppen oder verändern. SearXNG muss auf Port `8888` laufen.
- **HTTP 400 bei `format=json`:** Prüfen, ob `json` unter `search.formats` in `/etc/searxng/settings.yml` eingetragen ist und der Dienst neu gestartet wurde.
- **Verbindung zu Port 8888 fehlgeschlagen:** `sudo systemctl status searxng --no-pager` und `sudo journalctl -u searxng -n 80 --no-pager` prüfen.
- **Einzelne Suchmaschinen melden Fehler:** Das bedeutet nicht zwingend, dass SearXNG insgesamt ausgefallen ist. Entscheidend ist, ob der Dienst aktiv ist und die JSON-Suche Ergebnisse liefert. Im erfolgreichen Funktionstest lieferten unter anderem DuckDuckGo und Google CSE Ergebnisse.
- **Dienst neu starten:** `sudo systemctl restart searxng`
- **Dienststatus anzeigen:** `sudo systemctl status searxng --no-pager`
- **Dienstprotokoll anzeigen:** `sudo journalctl -u searxng -n 80 --no-pager`

SearXNG ist eine lokale Suchschnittstelle. Die Suche selbst greift auf externe Suchmaschinen zu und benötigt daher eine Internetverbindung. Ohne erreichbares SearXNG bleibt der normale lokale Ollama-Chat weiterhin nutzbar; lediglich die optionale Internetsuche steht dann nicht zur Verfügung.


## Programmieren und Projektmanager

### Timeout im Programmiermodus

Das Zeitlimit kann unter **Einstellungen → Timeout im Programmiermodus** angepasst werden. Verfügbar sind 5, 10, 15, 20, 25 und 30 Minuten. Die Auswahl wird dauerhaft gespeichert; standardmäßig sind 15 Minuten eingestellt. Das Limit gilt für Ollama-Antworten im Programmiermodus und die dazugehörigen ausgeführten Projekt- und Build-Befehle.

## Ollama-Werkzeugaufrufe im Textformat

Ollama kann Werkzeugaufrufe normalerweise über das native `message.tool_calls`-Feld übertragen. Gibt ein Modell einen Aufruf stattdessen als JSON-Text, Python-ähnlichen Text oder XML-artigen Text mit `<function=...>` und `<parameter=...>` aus, versucht LunaGPT, die unterstützten Textformen zu erkennen. XML-artige Aufrufe werden nur ausgeführt, wenn der Werkzeugname in der für diesen Schritt freigegebenen Werkzeugliste steht und sämtliche Argumente das jeweilige Parameterschema erfüllen. Nicht freigegebene oder ungültige Aufrufe werden nicht ausgeführt. Die Erkennung ersetzt keine native Function-Calling-Unterstützung des Modells und garantiert nicht, dass jedes Modell zuverlässig programmiert.

## Ollama-Programmiermodus: C++-/GUI-Builds

- Vor C++-GUI-Projekten ermittelt `analyze_project` die tatsächlich über `pkg-config` verfügbaren Entwicklungsbibliotheken (GTK 4, GTK 3, Qt 6/5 und SDL2) samt Version.
- Der Programmiermodus soll nur ein nachweislich verfügbares GUI-Toolkit verwenden. Fehlen die angeforderten GTK-Entwicklungsdateien, muss LunaGPT dies melden, statt nicht vorhandene Header oder Compileroptionen zu erfinden.
- CMake-Konfiguration, Build und Programmstart erfolgen als getrennte Werkzeugaufrufe. Zusammengesetzte Shell-Befehle mit Semikolon oder `&&` werden nicht verwendet.
- Wenn ein neues Projekt eindeutig in genau einem direkten Unterordner mit `CMakeLists.txt` liegt und die KI beim ersten CMake-Aufruf die Registrierung vergessen hat, erkennt die Build-Ausführung diesen Unterordner als Projektstamm und speichert die Zuordnung für den Chat.
- Ob das Programmieren funktioniert, hängt vom verwendeten Ollama-Modell und dessen Fähigkeiten ab.

### CMake-Builds
Bei ausdrücklich angeforderten CMake-Builds verfolgt LunaGPT die tatsächlichen Schritte Analyse, Konfiguration, Kompilierung und Programmstart. Eine reine Textantwort des Modells beendet den Auftrag nicht vorzeitig. Fehlerausgaben werden zur gezielten Korrektur an das Modell zurückgegeben.

### Ausdrückliche Merk-Aufträge

Wenn du Ollama verwendest, speichert LunaGPT ausdrückliche Anweisungen wie „Merk dir das“ selbstständig im Gesprächsgedächtnis des aktuell geöffneten Chats. Das funktioniert unabhängig davon, ob das ausgewählte lokale Modell native Werkzeugaufrufe unterstützt oder korrekt ausgibt. Nur wenn du ausdrücklich das globale bzw. chatübergreifende Gedächtnis nennst, wird global gespeichert. LunaGPT prüft den Datenbankeintrag nach dem Schreibvorgang und bestätigt die Speicherung nur dann, wenn der Eintrag tatsächlich vorhanden ist. Bei einem Fehler wird keine Erfolgsmeldung ausgegeben.


## Integrierte Entwicklungssteuerung im Projektmanager

Der Projektmanager besitzt eine zusätzliche Build-/Start-/Debug-Leiste mit integrierter Programmausgabe. Python-Dateien können direkt gestartet und syntaktisch geprüft werden; C/C++-Einzeldateien werden mit Debug-Symbolen gebaut und gestartet. CMake-Projekte können konfiguriert und gebaut werden. Laufende Prozesse lassen sich stoppen; Programmeingaben können über das Eingabefeld an stdin gesendet werden. Die Leiste ist nur aktiv, wenn die separate Build-Ausführungsfreigabe für den ausgewählten Projektordner eingeschaltet ist. GDB kann interaktiv über Haltepunkte, Fortsetzen, Einzelschritt, Variablen-/Argumentanzeige, Aufrufstapel, Ausdrucksauswertung und überwachte Ausdrücke gesteuert werden. Die Konsole erkennt außerdem GCC-/Clang-Diagnosen und Python-Tracebacks; über „Zum Fehler springen“ wird die gemeldete Projektdatei geöffnet und die angegebene Zeile markiert.

## Dateien und Ordner auf ausdrückliche Anweisung löschen

Wenn die KI-Schreibfreigabe für den ausgewählten Projektordner aktiv ist, kann LunaGPT eine ausdrücklich vom Nutzer angeforderte Datei- oder Ordnerlöschung direkt ausführen. Eine zusätzliche Bestätigungsabfrage erfolgt nicht. Die Löschung bleibt auf den ausgewählten Projektordner beschränkt; der Projektstamm, interne Sicherungen, symbolische Links und der aktuell laufende LunaGPT-Quellcode sind geschützt.

## C++-Werkzeuge

Für C++-Entwicklung werden `build-essential` (unter anderem `g++` und `make`), `cmake`, `gdb` und `pkgconf` (stellt `pkg-config` bereit) benötigt. Bei Installation des DEB-Pakets werden diese Werkzeuge automatisch als Paketabhängigkeiten installiert. Bei Nutzung des GitHub-ZIP-Archivs installiert `install.sh` dieselben Werkzeuge. CMake-Builds und GDB-Debugging sind an die separat aktivierte Build-Ausführungsfreigabe des ausgewählten Projektordners gebunden. Die KI-Buildschnittstelle akzeptiert für CMake sowohl relative Pfade als auch absolute Pfade, sofern Quell- und Buildordner nach Auflösung innerhalb des ausgewählten Projektordners liegen. Dadurch funktionieren auch Projekte in tiefer verschachtelten Chat- und Unterordnern; Pfade außerhalb des freigegebenen Projektordners bleiben gesperrt.

Beispiele im ausgewählten Projektordner:

```bash
cmake -S . -B build
cmake --build build
gdb --batch --quiet -ex run -ex bt --args build/programm
```

Die GDB-Oberfläche arbeitet interaktiv über GDB-Kommandos. Erkannte lokale Variablen, Funktionsargumente und überwachte Ausdrücke werden zusätzlich in einer tabellarischen Variablenansicht angezeigt. Eine zweite Debugger-Registerkarte sammelt Speicherauszüge (`x/16xb`) und CPU-Registerausgaben. Die vollständige Ausgabe bleibt zusätzlich in der Konsole.

## Integrierte Hilfe in der Anwendung

Die Schritt-für-Schritt-Hilfe ist direkt über die Hilfe-Schaltfläche beziehungsweise **Hilfe → Hilfe & Anleitung** erreichbar. Sie liegt auf Deutsch und Englisch vor und beschreibt den aktuellen Projektmanager einschließlich Python, C/C++, CMake, Bibliotheksauswahl über pkg-config, Programmargumenten, Konsoleneingabe, Fehlernavigation und interaktivem GDB-Debugging. Außerdem erläutert sie die erforderlichen Freigaben und die Trennung zwischen Chat-Arbeitsbereich und ausgewähltem Projektordner.

## Projektmanager-Editor

- Zeilennummern und Hervorhebung der aktuellen Zeile.
- Python- und C/C++-Syntaxhervorhebung sowie farbige JSON-Schlüssel, Werte und Zahlen.
- Suchen, Weitersuchen, Ersetzen und Alle ersetzen.
- Ungespeicherte Änderungen werden mit einem Punkt vor dem Dateipfad markiert.
- Änderungen an der geöffneten Datei durch andere Programme werden erkannt; bei ungespeicherten eigenen Änderungen fragt LunaGPT vor dem Neuladen.
- Bildvorschau für PNG, JPEG, BMP, GIF, WebP und TIFF. INI-, TOML-, YAML- und andere Text-Konfigurationsdateien können direkt im Editor angesehen und bearbeitet werden.

## Sprache der Benutzeroberfläche

LunaGPT unterstützt Deutsch und Englisch. Öffne **Einstellungen**, wähle unter **Sprache der Benutzeroberfläche** Deutsch oder English und speichere die Auswahl. Das Fenster wird anschließend in der gewählten Sprache neu aufgebaut. Chat, aktuelle Eingabe und angehängte Dateien bleiben beim Sprachwechsel erhalten. Die Spracheinstellung wird lokal gespeichert und beim nächsten Start wiederverwendet.

## Punktuelle Dateiänderungen

Für kleine Änderungen an vorhandenen Projektdateien verwendet LunaGPT bevorzugt `patch_project_file`. Dabei wird ein exakt angegebener Textabschnitt ersetzt, statt eine große Datei vollständig neu zu schreiben. 
Der Patch wird nur angewendet, wenn der alte Abschnitt genau so oft vorkommt wie erwartet (standardmäßig genau einmal). Bei fehlenden oder mehrdeutigen Treffern bleibt die Originaldatei unverändert.

Vor dem Schreiben wird eine Sicherung unter `.lunagpt-backups/` erstellt und bytegenau verifiziert. Python-Dateien werden vor dem Speichern mit dem AST-Parser auf Syntaxfehler geprüft. 
Anschließend kontrolliert LunaGPT den gespeicherten Inhalt und erhält die Dateiberechtigungen. Die Funktion benötigt weiterhin die ausdrücklich aktivierte Projekt-Schreibfreigabe. Für neue Dateien oder ausdrücklich vollständige Ersetzungen bleibt `write_project_file` verfügbar.

## Datenschutz und Dateiarbeit

Chat-Verlauf und Einstellungen werden lokal verwaltet. Normale Dateiwerkzeuge arbeiten im eingestellten LunaGPT-Arbeitsbereich. Ein Projektordner wird im Projektmanager ausdrücklich ausgewählt. 
Lese- und Schreibzugriff müssen separat freigegeben werden. Vorhandene Projektdateien werden vor dem Überschreiben unter `.lunagpt-backups/` gesichert. Pfade außerhalb des ausgewählten Projektordners werden abgewiesen.

## Build-Befehle im ausgewählten Projektordner

LunaGPT kann auf ausdrücklichen Auftrag Build- und Prüfskripte direkt im aktuell ausgewählten Projektordner ausführen. Dafür müssen Lese-, Schreib- und die separate Build-Ausführungsfreigabe aktiviert sein. Für neu angelegte Projekte im chatbezogenen Arbeitsbereich kann Luna auf ausdrücklichen Build-/Startauftrag außerdem CMake konfigurieren, C++-Quelldateien mit g++/c++ kompilieren und ausführbare Dateien innerhalb dieses Arbeitsbereichs starten. Für Konsolenprogramme können für einen begrenzten Testlauf definierte stdin-Eingaben übergeben werden. Bei ausdrücklich verlangtem Build/Start soll Luna die Werkzeuge tatsächlich ausführen und nicht nur Terminalbefehle auflisten. 
Die Build-Freigabe ist standardmäßig ausgeschaltet und wird beim Wechsel des Projektordners zurückgesetzt. Unterstützt werden `build_deb.sh`, `build_release.sh` und `release.sh` im Projektstamm und in Unterordnern, Python `py_compile` sowie der Start vorhandener `.py`-Dateien, C++-Builds mit `g++`/`c++` in eine Ausgabedatei innerhalb des Projekts, der Start ausführbarer Projektdateien sowie Prüfungen mit `dpkg-deb`, `zip` und `unzip`. Für Python-Start z.B. `python3 ordner/main.py`; für C++ z.B. `g++ -fsyntax-only main.cpp` zur Syntaxprüfung, `g++ main.cpp -o build/app` zum Kompilieren und anschließend `./build/app` zum Starten. Befehle im ausgewählten Projektordner benötigen die separate Build-Ausführungsfreigabe und laufen ohne Shell-Verkettung und ohne `sudo`. Befehle im Chat-Arbeitsbereich sind nur bei ausdrücklichem Build-/Startauftrag verfügbar und bleiben auf diesen Arbeitsbereich begrenzt. Programme sind ausführbarer Code und können im Rahmen der Freigabe auf die Benutzerrechte des LunaGPT-Prozesses zugreifen; nur vertrauenswürdige Projekte starten. Befehle laufen ohne `sudo`, ohne Shell-Verkettung und mit Zeitlimit. Buildskripte sind ausführbarer Projektcode; aktiviere die Freigabe nur für vertrauenswürdige Projekte.

### Buildskripte in Projekt-Unterordnern

Die Projekt-Buildwerkzeuge unterstützen freigegebene Skripte `build_deb.sh`, `build_release.sh` und `release.sh` auch in Unterordnern des ausdrücklich ausgewählten Projektordners. Beispiel: `gluecksrad/build_release.sh`. Das Skript wird im eigenen Verzeichnis ausgeführt, 
sodass relative Pfade wie `release/` korrekt auf den Unterordner zeigen. Absolute Pfade, Pfadaufstiege (`..`) und Symlinks außerhalb des Projektordners werden weiterhin abgewiesen.



## Vollständige natürliche Sprachaufträge und Werkzeugfunktionen

LunaGPT versteht keine starre Liste einzelner Schlüsselwörter. Die folgenden
Beispiele zeigen typische, tatsächlich implementierte Aufträge. Eine klare
Beschreibung mit Dateipfad, Ziel und gewünschter Prüfung ist zuverlässiger als
ein einzelnes Stichwort.

### Anhänge und Chat-Arbeitsbereich
- Aktuelle Anhänge mit Namen und Dateitypen auflisten.
- Unterstützte Textanhänge, ZIP-Inhalte und Debian-Paketinformationen lesen.
- Angehangene ZIP-/DEB-Dateien in den Chat-Arbeitsbereich kopieren bzw. zur
  Quellprüfung extrahieren; ein DEB wird dabei nicht installiert oder gestartet.
- Im aktuellen Chat erstellte Dateien auflisten.
- Dateien im Chat-Arbeitsbereich erstellen oder aktualisieren und daraus ZIPs
  erzeugen.

### Ausgewählte lokale Projekte
- Projektdateien auflisten, Textdateien lesen und Projektstruktur analysieren.
- Python-Einstiegspunkte und C/C++-Einstiege erkennen sowie Python-Syntax
  statisch prüfen.
- Verfügbare GTK-, Qt- und SDL2-Entwicklungsbibliotheken über pkg-config
  ermitteln.
- Neue Projektordner erstellen und einem Chat zuordnen.
- Dateien neu erstellen, vollständig reparieren oder punktuell per exaktem
  Textaustausch ändern.
- Dateien und Ordner auf ausdrücklichen Auftrag löschen; geschützte Pfade,
  Projektstamm und interne Sicherungen bleiben geschützt.
- Eine ZIP direkt aus dem ausgewählten lokalen Projektordner erstellen.
- Für Shell-Skripte im Chat-Arbeitsbereich bzw. freigegebene Buildskripte im
  ausgewählten Projektordner das Ausführungsrecht setzen.

### Sicherungen und Vergleiche
- Interne Projektsicherungen auflisten und lesen.
- Sicherung und aktuelle Originaldatei vergleichen.
- Sicherung auf ausdrücklichen Auftrag wiederherstellen; vorab wird der aktuelle
  Stand ebenfalls gesichert.
- Editoränderungen mit dem gespeicherten Dateistand vergleichen.

### Programmierung, Build und Release
- Python-Syntaxprüfung und Start vorhandener Python-Dateien.
- C/C++-Builds mit g++/c++, CMake-Konfiguration, Build und Programmstart.
- Konsoleneingaben für unterstützte Testläufe übergeben.
- C++-Bibliotheken über pkg-config einbinden.
- Interaktives GDB-Debugging mit Haltepunkten, Einzelschritten, Variablen,
  Aufrufstapel, Ausdrucksüberwachung, Speicher- und Registeransicht.
- Freigegebene Buildskripte `build_deb.sh`, `build_release.sh` und `release.sh`
  auch in Projekt-Unterordnern ausführen.
- Debian-Pakete und ZIP-Archive prüfen.
- Saubere GitHub-Repository-ZIP und separates neu gebautes DEB vorbereiten.
  LunaGPT lädt dabei nichts zu GitHub hoch.

### Chat- und Gedächtnissuche
- Auf ausdrücklichen Auftrag den vollständigen Verlauf des aktuellen Chats
  lokal nach Begriffen durchsuchen.
- Passende Einträge aus globalem und aktuellem Chat-Gedächtnis suchen.

**Berechtigungen:** Der Chat-Arbeitsbereich und ein ausgewählter lokaler
Projektordner sind getrennte Bereiche. Für lokale Projekte gelten die
Lesefreigabe, Schreibfreigabe und – für Build-/Startaufträge – die separate
Build-Ausführungsfreigabe. Die Build-Freigabe ist standardmäßig ausgeschaltet
und wird beim Wechsel des Projektordners zurückgesetzt. Ausführbarer Code
sollte nur aus vertrauenswürdigen Projekten gestartet werden. Befehle laufen
ohne `sudo`, ohne Shell-Verkettung und mit Zeitlimit; dies ist keine vollständige
Betriebssystem-Sandbox.

## Installation und Betrieb

### Installation mit Debian-Paket (empfohlen)

Benötigt wird Debian 13 / Raspberry Pi OS mit ARM64 oder eine kompatible Debian-Umgebung.

```bash
sudo apt update
sudo apt install ./lunagpt_1.16.5_all.deb
### Benötigte MBROLA-Sprachausgabe:
sudo apt install mbrola mbrola-de4 mbrola-en1
```

Falls `apt` fehlende Abhängigkeiten meldet, installiert es diese normalerweise automatisch. Alternativ können die Laufzeitpakete vorab installiert werden:

```bash
sudo apt install build-essential cmake gdb pkgconf dpkg zip unzip python3 python3-pyside6.qtwidgets python3-pyside6.qtgui python3-pyside6.qtcore python3-cryptography python3-pyaudio poppler-utils alsa-utils espeak-ng mbrola mbrola-de4 mbrola-en1
```

Start über das Anwendungsmenü oder im Terminal:

```bash
lunagpt
```

Das DEB installiert den Starter nach `/usr/bin/lunagpt` und die Anwendung nach `/usr/share/lunagpt/`. Es wird keine virtuelle Python-Umgebung angelegt.

## Start aus dem ZIP-Archiv

1. ZIP-Datei entpacken.
2. In das entpackte Verzeichnis `LunaGPT` wechseln.
3. Systemabhängigkeiten installieren und das Startskript ausführen:

```bash
cd LunaGPT
sudo apt update
sudo apt install build-essential cmake gdb pkgconf dpkg zip unzip python3 python3-pyside6.qtwidgets python3-pyside6.qtgui python3-pyside6.qtcore python3-cryptography python3-pyaudio poppler-utils alsa-utils espeak-ng mbrola mbrola-de4 mbrola-en1
python3 lunagpt/main.py
```

Alternativ kann `./install.sh` verwendet werden. Das Skript installiert die Systempakete und startet LunaGPT. Es benötigt `sudo` für `apt`.

## MBROLA-Sprachausgabe (Standard)

LunaGPT verwendet für Deutsch die MBROLA-Stimme `de4` und für Englisch die britisch-englische MBROLA-Stimme `en1`. Dafür müssen `mbrola`, `mbrola-de4` und `mbrola-en1` installiert sein. eSpeak-NG bleibt als technische Schnittstelle erhalten, über die LunaGPT die jeweils passende MBROLA-Stimme ansteuert:

```bash
sudo apt install mbrola mbrola-de4 mbrola-en1
```

MBROLA stellt die Stimmen für beide Oberflächensprachen bereit: `de4` für Deutsch und `en1` für britisches Englisch. eSpeak-NG dient als technische Ansteuerung. Falls `apt` eines der MBROLA-Stimmenpakete nicht findet, prüfe, ob die Debian-Paketquellen `contrib` und `non-free` aktiviert sind. 
Die Stimmen werden lokal installiert und benötigen zur Wiedergabe keine Internetverbindung.

## Spracheingabe (optional)

Die Spracheingabe benötigt zusätzlich das Python-Modul `SpeechRecognition`. Mikrofonzugriff benötigt außerdem `python3-pyaudio` und `alsa-utils`, die oben über `apt` installiert werden.

```bash
python3 -m pip install --user --break-system-packages SpeechRecognition
```

Debian schützt die systemweite Python-Installation vor pip-Änderungen. Der Befehl verwendet deshalb ausdrücklich die Benutzerinstallation. Die eigentliche Aufnahme und Online-Spracherkennung blockiert die Programmoberfläche nicht. Für die Online-Erkennung ist eine Internetverbindung erforderlich.

## Abhängigkeiten

| Komponente | Zweck | Installation |
|---|---|---|
| Python 3 | Laufzeit für LunaGPT und Python-Projekte | `python3` |
| build-essential | C/C++-Compiler und Build-Werkzeuge (`g++`, `make`) für C++-Projekte | `build-essential` |
| cmake | CMake-Konfiguration und Projekt-Builds | `cmake` |
| gdb | Interaktives Debugging, Variablen, Speicher und Register | `gdb` |
| pkgconf | Erkennung und Einbindung installierter C++-Bibliotheken über pkg-config | `pkgconf` |
| PySide6 | Grafische Oberfläche | `python3-pyside6.qtwidgets`, `qtgui`, `qtcore` |
| QtWebEngine | Sichtbarer integrierter Browser | `python3-pyside6.qtwebenginewidgets` |
| python-docx | Word-Dokumente lesen, erstellen und bearbeiten | `python3-docx` |
| openpyxl | Excel-Arbeitsmappen lesen, erstellen und bearbeiten | `python3-openpyxl` |
| python-pptx (mitgeliefert) | PowerPoint-Präsentationen lesen, erstellen und bearbeiten | `python3-lxml`, `python3-pil`, `python3-xlsxwriter`, `python3-typing-extensions` |
| ReportLab | PDF-Dateien erstellen und Textseiten ergänzen | `python3-reportlab` |
| pypdf | PDF-Texte lesen und PDF-Seiten zusammenführen | `python3-pypdf` |
| cryptography | Verschlüsselungsfunktionen | `python3-cryptography` |
| PyAudio | Mikrofonzugriff | `python3-pyaudio` |
| SpeechRecognition | Optionale Spracheingabe | Benutzerinstallation über pip |
| poppler-utils | PDF-Textausgabe | `poppler-utils` |
| alsa-utils | Audio-Werkzeuge | `alsa-utils` |
| espeak-ng | Technische Schnittstelle zur Ansteuerung der MBROLA-Stimme | `espeak-ng` |
| MBROLA | Sprachausgabe-Engine | `mbrola` |
| MBROLA Deutsch (de4) | Deutsche MBROLA-Stimme | `mbrola-de4` |
| MBROLA Englisch (en1) | Britisch-englische MBROLA-Stimme | `mbrola-en1` |

`requirements.txt` enthält die Python-Kernabhängigkeiten für eine pip-basierte Entwicklungsumgebung. Für Debian wird die Installation der Systempakete über `apt` bevorzugt.

## Debian-Paket selbst bauen

Im Projektverzeichnis:

```bash
./build_deb.sh
```

Benötigt werden `dpkg-deb`, `zip` und `unzip` (auf Debian liefert das Paket `dpkg` das Werkzeug `dpkg-deb`). Die Paketversion wird automatisch aus `lunagpt/version.py` gelesen; die Versionsnummer muss im Build-Skript nicht separat gepflegt werden. Das fertige Paket liegt unter `dist/lunagpt_1.16.0_all.deb`.

## Prüfen

```bash
python3 -m py_compile lunagpt/main.py lunagpt/siwc.py lunagpt/version.py
dpkg-deb -I dist/lunagpt_1.16.5_all.deb
dpkg-deb -c dist/lunagpt_1.16.5_all.deb
```

## Projektstruktur

- `lunagpt/` – Python-Quellcode einschließlich zentraler `version.py`
- `bin/lunagpt` – Programmstarter
- `share/` – Desktop-Eintrag und Anwendungssymbol
- `debian/control` – Paketmetadaten
- `build_deb.sh` – Build-Skript
- `requirements.txt` – Python-Kernabhängigkeiten
- `CHANGELOG.md` – Versionshistorie

73 de DO2QG Andreas
