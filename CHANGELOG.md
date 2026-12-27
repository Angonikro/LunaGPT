# Änderungsprotokoll

## Version 1.16.5 - Ollama-Browser-Modus korrigiert
- Behoben: Bei geöffnetem integriertem Browser wurde jede neue Ollama-Nachricht als Browserauftrag behandelt, auch wenn der Nutzer nur eine normale Gesprächsfrage stellte.
- Die Ursache war die Verknüpfung des dauerhaften Browser-Sitzungsstatus mit der aufgabenbezogenen Aktivierung des Ollama-Browser-Agenten.
- Ollama aktiviert den Browser-Agenten jetzt nur noch, wenn die aktuelle Nutzernachricht tatsächlich als Browserauftrag erkannt wird. Ein lediglich geöffnetes Browserfenster bleibt davon unabhängig.
- Normale Ollama-Unterhaltungen verwenden dadurch weiterhin den normalen Chat-Systemprompt und erhalten keine Browser-Werkzeuganweisung. Ausdrückliche Browseraufträge und die vorhandenen Browserfunktionen bleiben erhalten.
- Die Korrektur ist auf die gemeinsame Ollama-Steuerung beschränkt; andere KI-Anbieter und ihre Konfigurationen wurden nicht verändert.
# Ollama-Browsersteuerung an die übrigen KI-Anbieter angeglichen
- Behoben: Ollama erkannte ausdrückliche Aufträge wie „Öffne drei verschiedene Seiten in eigenen Tabs“ nicht zuverlässig, wenn weder das Wort „Browser“ noch eine URL genannt wurde. Solche Aufträge erhalten jetzt ebenfalls das vorhandene Browser-Werkzeug.
- Ollama berücksichtigt Browser-Sitzungskontext für erkennbare Browser-Folgeaktionen, leitet aber gewöhnliche Chatnachrichten bei lediglich geöffnetem Browser weiterhin nicht an den Browser-Agenten um.
- Die Browser-Anweisung fordert für mehrere unterschiedliche Seiten je einen eigenen `new_tab`-Aufruf mit einer unterschiedlichen URL und eine anschließende Kontrolle über `list_tabs`. Es gibt keine fest programmierte Webseitenliste.
- Geändert wurden ausschließlich die Ollama-Browser-Auftragserkennung und deren Browser-Agent-Anweisung. Die gemeinsame Browser-Schnittstelle, andere KI-Anbieter, README und Versionsnummer bleiben unverändert.
# Live-Formatierung von Ollama-Antworten korrigiert
- Behoben: Während des Ollama-Streamings wurden Markdown-Listen und Internetadressen zunächst als einfacher Text angezeigt. Erst nach erneutem Öffnen des Chats wurden Formatierung und anklickbare Links sichtbar.
- Der laufende Antworttext wird jetzt fortlaufend mit derselben Markdown-Umwandlung dargestellt wie gespeicherte Chatnachrichten. Dadurch sind Listen, Hervorhebungen und unterstützte Links bereits direkt nach dem Empfang formatiert.
- Die Änderung betrifft ausschließlich die Live-Darstellung von Ollama-Antworten. Browser-Agent-Aktivierung, Browserwerkzeuge, Recherchegrenzen und andere KI-Anbieter bleiben unverändert.

## Version 1.16.4 - Ollama-Browser-Agent beschleunigt
- Ollama-Browseraufträge verwenden jetzt einen eigenen kompakten Systemkontext statt des umfangreichen allgemeinen Gedächtnis- und Gesprächskontexts. Dadurch muss das lokale Modell vor dem ersten Browser-Werkzeugaufruf deutlich weniger Prompt-Inhalt auswerten.
- Für den Start eines Browserauftrags wird nur die aktuelle Nutzernachricht übergeben. Werkzeugergebnisse bleiben im laufenden Agentenloop erhalten, sodass mehrstufige Navigation und Folgeaktionen innerhalb desselben Auftrags weiterhin funktionieren.
- Die Änderung betrifft ausschließlich den Ollama-Browser-Agenten. Normale Ollama-Unterhaltungen, andere Ollama-Werkzeugaufträge, GPT, Gemini, GitHub Copilot, Cloudflare und Groq bleiben unverändert.
- Browser-Sicherheitsregeln und die vorhandenen Browserfunktionen bleiben erhalten.
- Der Browser-Agent kann jetzt auch mit allen KI Anbietern über die Eingabe geschlossen werden,z.B. mit beende den Browser.

## Version 1.16.3 - XML-artige Ollama-Werkzeugaufrufe bei qwen3-coder erkennen - Browser-Agent für Ollama angepasst
- Ollamas Textparser erkennt zusätzlich Werkzeugaufrufe im XML-artigen Format `<function=werkzeugname>` mit `<parameter=parametername>`-Feldern.
- Erkannte Argumente werden vor der Ausführung gegen die aktive Werkzeug-Allowlist sowie das vorhandene Parameterschema geprüft; ungültige und nicht freigegebene Aufrufe werden verworfen.
- Die bestehende Erkennung nativer Ollama-Aufrufe, JSON-Textaufrufe und Python-ähnlicher Aufrufe bleibt erhalten.
- README um die unterstützten Textformate und deren Sicherheitsprüfung ergänzt.
- Browser-Aktion direkt abschließen: Wenn Ollama beispielsweise browser_action mit open aufruft und die Seite erfolgreich geöffnet wurde, wird die Aktion direkt abgeschlossen. Eine unnötige weitere Anfrage an Ollama entfällt.
- Webseiteninhalte begrenzen: Die vom Browser zurückgegebenen Seitentexte werden auf maximal 5.000 Zeichen begrenzt. Dadurch gelangen keine übermäßig großen Webseiteninhalte in den Ollama-Kontext.
- Kontextüberlastung verhindern: Die zusätzliche Belastung durch Browser-Ergebnisse wird reduziert. Damit wird der Fehler mit den 8.780 Tokens bei einem Limit von 8.192 Tokens vermieden.

## Version 1.16.2 - Gemini-Programmiermodus und Projektordner korrigiert
- Gemini-Argumente für Projektordner- und Projektdateiwerkzeuge werden auch dann korrekt übernommen, wenn das Modell `folder_name` oder `file_path` statt `path` verwendet.
- Dateiinhalt wird auch bei den alternativen Gemini-Parametern `text`, `file_content`, `code` oder `source_code` erkannt, wenn `content` fehlt.
- Leere Datei-Inhalte werden abgewiesen, damit fehlerhafte Werkzeugaufrufe keine leeren Projektdateien erzeugen.
- Erfolgreiche Gemini-Schreibvorgänge für Projektdateien werden anhand der tatsächlich gespeicherten Datei und ihres vollständigen Inhalts verifiziert.
- Die Python-Syntaxprüfung meldet leere Python-Dateien als Fehler, statt sie als erfolgreich geprüfte Dateien zu zählen.
- Ausdrücklich angeforderte neue Projekt-Unterordner werden vor den weiteren Gemini-Werkzeugaufrufen im ausgewählten Projekt-Hauptordner angelegt.
- Gemini-Projektwerkzeuge erkennen alternative Parameternamen unabhängig von Groß-/Kleinschreibung, darunter `FolderName` und `folder_name`.
- Projektdateien dürfen nicht mehr versehentlich im Projekt-Hauptordner gespeichert werden, wenn der ausdrücklich verlangte Unterordner nicht angelegt werden konnte.
- Fehler in der Unterordner-Vorbereitung behoben: Die Prüfung wird ausschließlich im Gemini-Agenten ausgeführt; der Cloudflare-Agent bleibt davon unberührt.

## Version 1.16.1 - Groq und Cloudflare Workers AI als KI-Anbieter ergänzt
- Groq-Modellabfrage robuster gemacht: explizite LunaGPT-Clientkennung, begrenztes Timeout und verständliche Diagnose bei HTTP 403/Cloudflare Error 1010; gespeicherte Modell-ID bleibt bei fehlgeschlagener Abfrage erhalten und manuelle Modellwahl möglich.
- Groq über die OpenAI-kompatible Chat-Completions-API als separaten KI-Anbieter integriert.
- Eigenen Groq-API-Schlüssel und separate Modell-Auswahl ergänzt; verfügbare Modelle werden über Groqs Models-API geladen, manuelle Modell-IDs bleiben möglich.
- Separate Groq-Diagnoseausgabe für Anfragen, Werkzeugaufrufe, Werkzeugergebnisse und Fehler ergänzt; standardmäßig ausgeschaltet.
- Groq-Agentenpfad mit den vorhandenen LunaGPT-AgentTools ergänzt. Die Werkzeugnutzung richtet sich nach der Function-Calling-Unterstützung des ausgewählten Groq-Modells.
- Groq im Programmiermodus an den zentralen einstellbaren Programmiermodus-Timeout angebunden; normale Chat-Anfragen besitzen eine eigene Anfrage-Timeout-Begrenzung.
- Groq-Zugangsdaten, Modellwahl und Diagnoseeinstellung getrennt von GPT, Gemini, GitHub Copilot, Cloudflare und Ollama gespeichert.
- README um Einrichtung, API-Schlüssel, Modellwahl, Diagnose, Timeout und Nutzungshinweise für Groq ergänzt.
# Cloudflare Workers AI
- Cloudflare Workers AI als eigenständigen KI-Anbieter ergänzt; Zugangsdaten, Modellwahl, Chat-Historie und Diagnoseeinstellung werden separat von GPT, Gemini, GitHub Copilot und Ollama gespeichert.
- Cloudflare-Konto-ID und API-Token können in den Einstellungen eingetragen werden; das API-Token wird im Eingabefeld verdeckt dargestellt.
- Verfügbare Workers-AI-Textgenerierungsmodelle werden automatisch aus dem Cloudflare-Modellkatalog geladen. Die Modell-Auswahl bleibt editierbar und unterstützt manuelle Modell-IDs.
- Chat-Completions-Anbindung an Cloudflare Workers AI ergänzt. Normale Chatnachrichten werden ohne Werkzeugdefinitionen übertragen.
- Function Calling mit den vorhandenen LunaGPT-AgentTools ergänzt. Modelle mit kompatibler Werkzeugunterstützung können freigegebene Datei-, Projekt-, Dokumenten- und Browserwerkzeuge verwenden; die tatsächliche Unterstützung hängt vom ausgewählten Cloudflare-Modell ab.
- Eigene Cloudflare-Diagnoseausgabe ergänzt: Anfragen, Function Calls, Werkzeugergebnisse, Verbrauchsdaten und Fehler können separat im Chat protokolliert werden. Standardmäßig ist die Diagnose ausgeschaltet.
- Cloudflare-Modellkatalog kann über die gemeinsame Aktualisieren-Schaltfläche in der Chat-Kopfzeile neu geladen werden.
- Modellfilter korrigiert: Alle Cloudflare-Workers-AI-Textmodelle mit `@cf/`-ID werden angezeigt. Optionale Provider-Metadaten dürfen kostenlose oder kostenpflichtige Modelle nicht mehr aus der Auswahl herausfiltern.
- Cloudflare-Modellliste korrigiert: Verwendet ausschließlich den dokumentierten Account-Endpunkt `/accounts/{account_id}/ai/models` mit `modality=text-generation`; der öffentliche AI-Gateway-Katalog wird nicht mehr als Quelle verwendet. Die Seitennavigation richtet sich nach `result_info.count`, `total_count`, `per_page` und `page`. Alle `@cf/`-Textmodelle werden unabhängig vom Preis angezeigt.
- Cloudflare-Modellliste wird jetzt auch automatisch beim Programmstart geladen, wenn Cloudflare bereits als Anbieter ausgewählt ist.
- Ungültige, zuvor gespeicherte Drittanbieter-Modell-IDs werden beim Laden durch ein gültiges Workers-AI-Modell ersetzt; Chat-Aufrufe mit Nicht-`@cf/`-IDs werden aus Kostenschutz blockiert.
- Cloudflare Function Calling: Unbekannte Modelle werden zunächst mit Werkzeugen getestet. Erfolgreiche Werkzeugaufrufe und erkannte Nichtunterstützung werden pro Modell gespeichert. Bei nicht unterstützenden Modellen startet LunaGPT bei eindeutigen einfachen Navigationsbefehlen den sichtbaren Browser-Agenten als Rückfall; bei anderen Werkzeugaufträgen erscheint ein Hinweis zum Modellwechsel. Andere Anbieter bleiben unberührt.
- Separat zuschaltbare Cloudflare-Websuche ergänzt: Bei aktivem Schalter werden über den konfigurierten SearXNG-Server Suchergebnisse und passende Webseiteninhalte abgerufen und als Recherchekontext an Cloudflare übergeben. Der Schalterzustand wird unabhängig von den anderen KI-Anbietern gespeichert.
- Cloudflare-Websuche bedarfsgerecht gemacht: Bei aktiviertem Schalter wird SearXNG nur bei Fragen mit erkennbarem Aktualitäts- oder Recherchebedarf aufgerufen, nicht bei Begrüßungen oder allgemeinen Wissens-/Programmierfragen.
- Einfache Browser-Navigation bei Cloudflare vom Function Calling entkoppelt: eindeutige Befehle wie „öffne Wikipedia“ werden direkt an den sichtbaren Browser-Agenten übergeben; dafür ist keine Werkzeugaufruf-Unterstützung des Cloudflare-Modells erforderlich.
- Bestehende Anbieter-Konfigurationen und deren getrennte Verarbeitungspfade bleiben unverändert.

## Version 1.16.0 - Dokumentenwerkstatt - Browser-Agenten 
- Sichtbaren Browser-Agent direkt in LunaGPT integriert (QtWebEngine).
- Browser-Navigation mit Zurück, Vorwärts, Neu laden, Startseite und Adresszeile ergänzt.
- Browser-Befehlsleiste (Beta) für Öffnen, Suche, Navigation, Klicken, Scrollen und das Ausfüllen von Formularfeldern ergänzt.
- Formulare werden durch die Befehlsleiste nicht automatisch abgeschickt; erkannte kritische Klicks verlangen eine Bestätigung.
- Browser-Downloads werden ohne Speichern-Dialog automatisch im Ordner `Browser-Downloads` des aktiven Chat-Arbeitsbereichs gespeichert; gleichnamige Dateien werden nicht überschrieben.
- Integrierte Anleitung um den Browser-Bereich auf Deutsch und Englisch erweitert.
- Debian-Abhängigkeit `python3-pyside6.qtwebenginewidgets` ergänzt.
- GPT, Ollama, GitHub Copilot und Gemini können den sichtbaren Browser-Agenten über das gemeinsame `browser_action`-Werkzeug schrittweise steuern.
- Browseraktionen und Seitentexte bleiben sichtbar; Folgeaufträge desselben Chats können die Sitzung fortsetzen.
- Suchmaschinen-Auswahl für den Browser-Agenten ergänzt: Google, Brave Search und DuckDuckGo. Die Auswahl wird in `browser_search_engine` gespeichert und gilt auch für die normale Browsersuche.
- Englische Übersetzung der Einstellung „Suchmaschine für Browser-Agent“ und ihres Tooltips ergänzt.
- Sicherheitsgrenzen: keine automatischen Formularübermittlungen, keine Passwortfeld-Befüllung und keine eigenständigen Käufe, Zahlungen, Nachrichten oder Löschungen.
- Dokumentenwerkstatt direkt in LunaGPT integriert für DOCX, XLSX, PPTX und PDF ergänzt: Erstellen, Lesen, Bearbeiten und Text-Export zwischen den Formaten.
- Bearbeitungen legen vor der Änderung eine Sicherung an; Erstellen und Exportieren überschreiben keine vorhandenen Dateien.
- Werkzeugzugriff für GPT, Ollama, GitHub Copilot und Gemini ergänzt; Dateien bleiben im Dokumente-Unterordner des jeweiligen Chat-Arbeitsbereichs.
- Deutsche und englische Hilfe, README, Abhängigkeitsliste und Menüeintrag um die Dokumentenwerkstatt erweitert.
- PowerPoint-Bibliothek direkt mitgeliefert; die nicht verfügbare Debian-Abhängigkeit `python3-pptx` durch verfügbare Trixie-Pakete ersetzt.

# Changelog

## 1.15.8 - Qwen-Dateiwerkzeugaufrufe zuverlässig ausführen
- Der Ollama-Textparser erkennt jetzt auch JSON-ähnliche Werkzeugaufrufe, bei denen Qwen mehrzeilige Datei-Inhalte mit Python-Triple-Anführungszeichen ausgibt.
- Solche Aufrufe werden ausschließlich mit `ast.literal_eval` als sichere Literale gelesen; es wird kein Modellcode ausgeführt.
- Typisierte Stringparameter für `write_project_file` werden sowohl mit dem Schlüssel `content` als auch mit dem Schlüssel `value` unterstützt.
- Werkzeugfreigabe und vorhandene Parameterschema-Prüfung bleiben verbindlich; ungültige Argumente werden weiterhin abgewiesen.

## 1.15.7 - Ollama-Werkzeugaufrufe mit typisiertem Stringinhalt erkennen
- Der Ollama-Textparser entpackt beim Werkzeug `write_project_file` zusätzlich Qwens typisierte Stringdarstellung `{type: "string", content: "..."}`.
- Anschließend wird der entpackte Dateiinhalt wie bisher gegen die freigegebene Werkzeugliste und das vorhandene Parameterschema geprüft.
- Andere Werkzeuge und die übrigen KI-Anbieter bleiben unverändert.

## 1.15.6 - Trennung von Desktop-App-Start und Projektstart
- Der Programmiermodus stellt das Desktop-Startwerkzeug `start_allowed_application` den KI-Anbietern nicht mehr bereit.
- Projektanwendungen werden im Programmiermodus ausschließlich über die vorhandenen Projekt-/Arbeitsbereich-Werkzeuge gestartet.
- Die Trennung gilt für Ollama, GPT/OpenAI, GitHub Copilot und Google Gemini.
- Im allgemeinen Chat bleibt der bisherige Start freigegebener Desktop-Anwendungen erhalten.
- Die freigegebenen Anwendungen werden weiterhin dynamisch aus den LunaGPT-Einstellungen gelesen; es sind keine konkreten App-Namen im Programmcode hinterlegt.
- Die bestehende Freigabeliste und deren Verwaltung wurden nicht verändert.

## 1.15.5 - Hinzugefügt Anzahl des Chatverlaufs mit senden
- Separate Einstellung für die Anzahl vorheriger Chatnachrichten für GPT / OpenAI, Ollama, GitHub Copilot und Google Gemini.
- Auswahl von 5 bis 50 Nachrichten in 5er-Schritten; Standardwert 20.
- Ergänzung der integrierten deutschen und englischen Hilfe um die neue Einstellung.
- Der Worker begrenzt den Gesprächsverlauf vor der Anbieterübergabe anhand des jeweils gespeicherten Anbieterwerts.
- Die aktuelle Nutzernachricht wird zusätzlich genau einmal übertragen; Systemkontext und Gedächtniseinträge bleiben separat erhalten.
# Ergänzung App-Steuerung
- Einstellungsdialog zur Verwaltung freigegebener Desktop-Anwendungen ergänzt.
- Installierte Desktop-Einträge werden angezeigt und sind standardmäßig nicht freigegeben.
- Gemeinsames KI-Werkzeug `start_allowed_application` für freigegebene Anwendungen ergänzt.
- App-Freigaben werden an die Agenten für GPT, Ollama, GitHub Copilot und Gemini übergeben.
# Gemini-App-Steuerung
- Fehlerhafte Referenz auf eine nicht vorhandene Variable im Gemini-Agenten behoben; die freigegebenen Anwendungen werden aus `agent.allowed_applications` gelesen.
- Bei konkreten App-Startaufträgen wird Gemini mit `functionCallingConfig.mode = ANY` auf ausschließlich `start_allowed_application` festgelegt.
- Die Startabsicht wird unabhängig vom konkreten App-Namen erkannt; die Auswahl der Anwendung erfolgt anhand der Freigabeliste durch Gemini.
- Nach erfolgreicher Ausführung des App-Startwerkzeugs endet der Gemini-Agentenlauf sofort, statt weitere Denk- oder Werkzeugschritte anzufordern.
- Normale Chatnachrichten bleiben im automatischen Function-Calling-Modus.
# Gemini-Startargument absichern
- Fehlende oder leere `application`-Argumente beim Gemini-Werkzeugaufruf werden anhand der letzten Startnachricht und ausschließlich der freigegebenen Anwendungsnamen, Desktop-IDs und Startbefehle aufgelöst.
- Eine Ergänzung erfolgt nur bei genau einem eindeutigen Treffer; bei keinem oder mehreren Treffern wird keine Anwendung gestartet.
- Alternative Argumentübertragung über `arguments` wird berücksichtigt, wenn `args` leer ist.
- Die bestehende Gemini-ANY-Konfiguration und das sofortige Beenden nach dem App-Start bleiben erhalten.
# Ollama-App-Start im Allgemein-Modus
- Die Freigabe des Desktop-Startwerkzeugs ist nicht mehr an den Programmiermodus gekoppelt.
- Bei einem konkreten App-Startauftrag im Allgemein-Modus erhält Ollama ausschließlich `start_allowed_application`; Projekt- und Dateiwerkzeuge bleiben gesperrt.
- Der Systemauftrag enthält die aktuelle Freigabeliste und fordert einen tatsächlichen Werkzeugaufruf statt einer bloßen Textantwort.
- Nach erfolgreicher Ausführung des App-Startwerkzeugs wird der Ollama-Agentenlauf sofort beendet.
- Gemini, GPT und GitHub Copilot wurden nicht geändert.
# Gemma-Textwerkzeugaufrufe in Ollama
- Der Ollama-Textparser erkennt zusätzlich Python-ähnliche Funktionsaufrufe wie `start_allowed_application(application="Amiberry")`, die Gemma statt nativer `tool_calls` ausgeben kann.
- Funktionsaufrufe werden ausschließlich mit dem Python-AST syntaktisch gelesen; es wird kein `eval()` verwendet.
- Akzeptiert werden nur exakt freigegebene Werkzeugnamen, benannte Literalargumente und Argumente, die dem vorhandenen Werkzeugschema entsprechen.
- Bestehende JSON-Textaufrufe und native Ollama-`tool_calls` bleiben erhalten.
- Nicht freigegebene Funktionen, fehlende Pflichtargumente, Positionsargumente und ausführbare Ausdrücke werden verworfen.
- Gemini, GPT, GitHub Copilot, Ollamas Chatverlauf und die Versionsnummer bleiben unverändert.
# Anzeige von Ollama-App-Starts 
- Technische `start_allowed_application(...)`-Ausgaben werden bei expliziten Startaufträgen nicht mehr live als Chattext angezeigt.
- Nach erfolgreichem Start erscheint eine verständliche Bestätigung, z. B. „Amiberry wurde gestartet.“
# Verwaltung freigegebener Anwendungen
- Manuelles Hinzufügen verwendet jetzt einen eigenen Eingabedialog mit getrennten Feldern für Anwendungsname und Desktop-ID bzw. Startbefehl.
- Manuell hinzugefügte Einträge werden validiert, standardmäßig freigegeben und alphabetisch einsortiert.
- Entfernen arbeitet mit eindeutiger Zeilenauswahl; ohne Auswahl erscheint ein verständlicher Hinweis.
- Die gesamte Anwendungsliste wird unabhängig von Groß-/Kleinschreibung alphabetisch sortiert und in dieser Reihenfolge gespeichert.
- Die Schaltflächen „Speichern“, „Abbrechen“ und „Hinzufügen“ sind eigene übersetzbare Schaltflächen statt systemabhängiger englischer Standardtexte.

## 1.15.4 – Einheitliche KI-Diagnose und gezieltere Gemini-Werkzeuge
- Einstellungen: Diagnoseausgaben für Ollama, GitHub Copilot, Gemini und GPT sind jetzt jeweils separat zuschaltbar und standardmäßig ausgeschaltet.
- GPT-Diagnose: Anfragen, Function-Calling-Aufrufe, Werkzeugergebnisse und finale Antworten werden bei aktivierter Option als eigene Protokolleinträge im jeweiligen Chat gespeichert.
- Gemini-Diagnose: Anfragen, bereitgestellte Werkzeuge, Function Calls, Werkzeugergebnisse und finale Antworten werden bei aktivierter Option im jeweiligen Chat protokolliert.
- Gemini erhält nun dieselbe aufgabenbezogene Werkzeugauswahl wie GitHub Copilot/Ollama, statt bei jeder Anfrage pauschal alle Werkzeugdefinitionen zu erhalten.
- Gemini erhält präzisere Arbeitsanweisungen für Dateiänderungen, Tests, Builds und den Umgang mit ausgewähltem Projektordner sowie dessen Freigaben.
- Bestehende OpenAI-, GitHub-Copilot- und Ollama-Ausführung sowie deren vorhandene Diagnoseeinstellungen bleiben erhalten.

## 1.15.3 – Wiederholter MBROLA-Soundtest
- Fehlerbehebung: Nach einem abgeschlossenen Soundtest wird die QThread-Referenz erst beim tatsächlichen Thread-Ende freigegeben. Dadurch kann der Test nach erneutem Stimmenwechsel zuverlässig wieder gestartet werden.
- Ein veraltetes Qt-Thread-Objekt wird beim nächsten Teststart sicher bereinigt.
# Ergänzung Bildmodus-Anzeige
- Der aktive Bildmodus wird jetzt direkt oberhalb des Eingabefeldes sichtbar mit „Bildmodus aktiv“ angezeigt.
- Über die Schaltfläche „Bildmodus beenden“ lässt sich der Bildmodus sofort beenden, ohne dafür eine Chatnachricht senden zu müssen.
- Beim Beenden werden der gespeicherte Bildkontext und noch nicht gesendete Anhänge verworfen; bei Ollama wird für den aktuellen Chat in den Textmodus gewechselt.
- Die Anzeige aktualisiert sich beim Anhängen eines Bildes, beim Wechsel zwischen Chats sowie beim Beenden per Schaltfläche oder bisherigem Sprachbefehl.
- Die vorhandenen Sprachbefehle bleiben erhalten.

## 1.15.2 – Gemini-Bildanhänge
- Bildanhänge aus der aktuellen Chatnachricht werden an Gemini als native `inlineData`-Bildteile mit MIME-Typ und Base64-Bilddaten übertragen.
- Unterstützte Bildformate: PNG, JPEG, WebP und GIF; lokale Bildpfade werden ebenfalls verarbeitet.
- Größenprüfung für einzelne Bilder (12 MB) und die gesamte Bildnachricht (24 MB) ergänzt.
- Rückfragen im bestehenden Bildkontext lösen keine unbeabsichtigte erneute Bildübertragung aus.
- Die Bildverarbeitung von OpenAI, Ollama und GitHub Copilot bleibt unverändert.
- Versionsnummer bleibt 1.15.2.
# Anbieterbezogene Websuche und Übersetzungen
- Eigener Websuche-Schalter für Gemini ergänzt; die Suche verwendet den konfigurierten SearXNG-Server.
- Eigener Websuche-Schalter für GitHub Copilot ergänzt; die Suche verwendet ebenfalls den konfigurierten SearXNG-Server.
- Die Schalterzustände für Gemini und GitHub Copilot werden getrennt gespeichert und beim Anbieterwechsel wiederhergestellt.
- In der Chat-Kopfzeile wird abhängig vom aktiven KI-Anbieter nur der zugehörige Websuche-Schalter angezeigt.
- Die neuen Schalterbeschriftungen und Tooltips sind vollständig deutsch und englisch lokalisiert.
- README und CHANGELOG um die anbieterbezogene Websuche ergänzt.
- Die Versionsnummer bleibt unverändert bei 1.15.2.
# Weitere englische Lokalisierungen
- Gemini- und GitHub-Copilot-Beschriftungen in den Einstellungen werden über die Übersetzungstabelle angezeigt.
- Englische Hilfetexte zu Gemini-API-Schlüssel, automatischer Modellauswahl und GitHub-Copilot-Anmeldung ergänzt.
- Dynamische Statusmeldungen zur Anzahl geladener Gemini- und Copilot-Modelle werden auch auf Englisch korrekt dargestellt.
- Statusmeldungen beim Anbieterwechsel sowie Modelllisten-Fehler werden übersetzt.
- Ollama-Kontextgrößen verwenden in der englischen Oberfläche das englische Tausendertrennzeichen und die Beschriftung „tokens“.
- Die Auswahl des Programmiermodus-Timeouts zeigt in der englischen Oberfläche „minutes“ statt „Minuten“.
- README und CHANGELOG aktualisiert.

## 1.15.1 - Google Gemini als vierten KI-Anbieter ergänzt.
- Ollama-Start vorhandener Python-Projekte korrigiert: Bei einem eindeutigen Startauftrag werden keine Neuprojekt-Anweisungen und keine Gedächtniswerkzeuge mehr an das Modell übergeben; Ollama erhält ausschließlich `run_project_command` und soll `python3 main.py` aufrufen.
- Werkzeugfreigabe bleibt serverseitig verbindlich: nicht angebotene native Ollama-Werkzeugaufrufe werden abgewiesen und nicht ausgeführt.
- Gemini-Modellauswahl in den Einstellungen und in der Chat-Kopfzeile ergänzt (Flash- und leistungsstarke Modellvarianten); eigene Modell-IDs bleiben editierbar.
- Gemini-API-Schlüssel und Modellname sind in den Einstellungen konfigurierbar.
- Gemini verwendet Function Calling und die vorhandenen LunaGPT-AgentTools für freigegebene Datei- und Projektarbeiten.
- Gemini-Schemafehler behoben: Funktionsparameter werden im von Gemini erwarteten SchemaType-Format (z. B. OBJECT/STRING) übertragen; required-Felder werden gegen vorhandene properties geprüft.
- Bestehende Anbieter OpenAI, Ollama und GitHub Copilot bleiben erhalten.
- Gemini-Standardmodell auf `gemini-3.5-flash-lite` aktualisiert, da Google Gemini 2.5 Flash am 20.10.2026 eingestellt hat.
- Bestehende LunaGPT-Konfigurationen mit der alten Modell-ID `gemini-2.5-flash` werden beim Start auf `auto` migriert.
- Gemini verwendet jetzt den gemeinsamen Programmiermodus-Timeout (5–30 Minuten) auch für API-Aufrufe und Wiederholungswartezeiten; eine separate Gemini-Timeout-Einstellung ist nicht erforderlich.
- HTTP 429 und 503 werden bis zu drei Mal erneut angefragt; `Retry-After` wird berücksichtigt, andernfalls gelten 5, 10 und 20 Sekunden. Alle Wiederholungen bleiben innerhalb der gemeinsamen Timeout-Grenze. Bereits ausgeführte Function Calls werden nicht erneut ausgeführt.
- Ollama-Modellliste beim Anbieterwechsel zwischenspeichern und sofort wiederherstellen: Beim Zurückwechseln von Gemini oder GitHub erscheinen alle zuletzt erkannten installierten Ollama-Modelle sofort, während die Liste im Hintergrund aktualisiert wird.
- Rennen bei parallelen Ollama-Modellabrufen behoben: Ein während eines laufenden Abrufs ausgelöster Aktualisierungswunsch wird nach dem tatsächlichen Thread-Ende zuverlässig nachgeholt.
- Gemini-Modelloption `auto` ergänzt: LunaGPT ermittelt über die Google Models API die für den API-Schlüssel verfügbaren Gemini-Modelle mit `generateContent`-Unterstützung und bevorzugt stabile Pro-, danach Flash-Modelle. Die manuelle Auswahl bleibt erhalten.
- GitHub Copilot erhält eine dynamische Modellauswahl über `CopilotClient.list_models()`; LunaGPT zeigt die vom angemeldeten Konto gemeldeten Modelle an. `auto` bleibt die Standardauswahl, eigene Modell-IDs können eingegeben werden.
- Die Modellkataloge von Gemini und GitHub Copilot werden im Hintergrund geladen, damit die Chat-Oberfläche nicht blockiert.
- OpenAI/GPT und Ollama bleiben unverändert.
- Gemini-Fehlerbehandlung gehärtet: Werkzeugdefinitionen werden vor dem API-Aufruf auf gültige Namen geprüft; unvollständige Definitionen werden übersprungen statt einen Python-KeyError auszulösen. Gemini-Funktionsaufrufe werden defensiv auf fehlende Namen und ungültige Argumente geprüft und liefern jetzt eine konkrete Diagnose statt der nichtssagenden Meldung `'name'`.
- Ollama-Werkzeugaufrufe werden jetzt auch im nativen `message.tool_calls`-Format vor der Ausführung gegen die tatsächlich an Ollama gesendete Werkzeugliste geprüft. Nicht angebotene Werkzeuge werden protokolliert abgewiesen und niemals ausgeführt; der normale Ollama-Entscheidungs- und Startablauf bleibt erhalten.
# Ollama: Qwen-JSON-Werkzeugaufrufe zuverlässig ausführen
- Fehler behoben, durch den Qwen-Aufrufe im Format `{"function":"create_project_folder","arguments":{"path":"Ampel"}}` nicht als Werkzeugaufruf erkannt wurden und stattdessen als normaler Chattext erschienen.
- Der Parser unterstützt jetzt sowohl dieses Funktionsformat als auch die bisherigen nativen Ollama-/OpenAI-Formate.
- Werkzeugname und Argumente werden weiterhin gegen die tatsächlich freigegebenen Werkzeuge und deren JSON-Schema geprüft; ungültige oder unbekannte Aufrufe werden nicht ausgeführt.
- Der erkannte JSON-Aufruf wird nicht mehr als normale Assistentenantwort im Chat stehen gelassen; LunaGPT verarbeitet das Werkzeugergebnis im Agentenablauf weiter.

## [1.15.0] - Hinzugefügt Anhänge in den Projektordner kopieren und bearbeiten (zip entpacken)
- Neue Werkzeugfunktionen `copy_attachment_to_project` und `extract_attachment_to_project` für die direkte Übernahme von Anhängen in den ausgewählten Projektordner.
- ZIP-Extraktion mit Pfad-, Größen-, Symlink- und Überschreibschutz; DEB-Extraktion ohne Installation oder Ausführung.
- Direkte Projektübernahme nur bei aktivierter Projekt-Schreibfreigabe und ausdrücklichem Nutzerauftrag.

## 1.14.9 – Ollama-Modellauswahl nach Anbieterwechsel wiederherstellen
- Beim Wechsel von GitHub Copilot zurück zu Ollama wird das zuletzt gespeicherte Ollama-Modell sofort wieder in der gemeinsamen Modellauswahl angezeigt.
- Die installierte Ollama-Modellliste wird beim Zurückwechseln erneut über `/api/tags` geladen.
- Ein bereits laufender, älterer Modellabruf verschluckt keinen erneuten Aktualisierungswunsch mehr; nach seinem Abschluss wird ein neuer Abruf gestartet.
- Verspätete Ollama-Antworten verändern die Modellauswahl nicht, solange GitHub Copilot aktiv ist.

## 1.14.8 – GitHub Copilot als dritten KI-Anbieter - Copilot-Abschluss-/Timeout-Korrektur
- GitHub Copilot als dritten KI-Anbieter neben GPT und Ollama ergänzt; Anbieterwechsel ist in Einstellungen und Chat-Kopfzeile verfügbar.
- Copilot verwendet das offizielle Microsoft/GitHub Copilot SDK mit GitHub-Kontoanmeldung und frei wählbarem Modell (`auto` als Standard).
- Allgemein- und Programmiermodus verwenden den getrennten Copilot-Kommunikationspfad.
- Die letzten bis zu 20 Chatbeiträge sowie der bereits vorbereitete Global-Memory- und Chat-Memory-Kontext werden an Copilot übergeben.
- Im Programmiermodus werden die vorhandenen LunaGPT-AgentTools verwendet; Lese-, Schreib- und Buildzugriffe bleiben an die bestehenden Projektfreigaben gebunden.
- Copilot-SDK-Telemetrie wird standardmäßig deaktiviert. Das SDK und seine native Laufzeit müssen einmalig separat installiert werden; sie werden nicht per DEB-Postinst oder automatisch nachgeladen.
- GitHub Copilot wartet nun mit dem in LunaGPT eingestellten Programmiermodus-Timeout (5–30 Minuten) statt mit dem SDK-Standardlimit von 60 Sekunden.
- Wenn die finale Assistant-Antwort bereits eingetroffen ist, aber das SDK anschließend kein `session.idle` meldet, wird die fertige Antwort übernommen statt fälschlich ein Timeout anzuzeigen.
- Bei echtem Timeout ohne finale Antwort erscheint eine verständliche Meldung mit Hinweis, den Projektordner zu prüfen.
# Bildanalyse mit GitHub Copilot
- Bildanhänge (PNG, JPG/JPEG, WebP und GIF) werden als native Datei- oder Blob-Anhänge an Copilot-Sitzungen übergeben.
- Copilot erhält einen ausdrücklichen Hinweis, angehängte Bilder bei der Analyse zu berücksichtigen und nicht sichtbare Bilder nicht zu erraten.
- Die Bildverarbeitung bleibt vom Vision-Support des jeweils ausgewählten Copilot-Modells abhängig.
# Diagnoseausgaben schaltbar
- In den Einstellungen können Ollama- und GitHub-Copilot-Diagnoseausgaben unabhängig voneinander ein- und ausgeschaltet werden.
- Beide Optionen sind standardmäßig deaktiviert; dadurch werden keine ausführlichen Protokolleinträge im Chat angezeigt oder gespeichert.
- Bei aktivierter Diagnose werden die jeweiligen Kommunikationsereignisse weiterhin im Programmiermodus angezeigt und im Chat gespeichert.
- Die normale Fehlerbehandlung und Fehlermeldungen bleiben unabhängig von den Diagnose-Schaltern aktiv.
# GitHub-Copilot-Kommunikationsprotokoll wie bei Ollama
- GitHub Copilot verwendet jetzt dieselbe Protokollanzeige und dauerhafte Chat-Speicherung wie Ollama.
- Ausgehender Auftrag mit Modell, Arbeitsverzeichnis, Projektfreigaben, Systemanweisung, Prompt und bereitgestellten Werkzeugen wird protokolliert.
- Eingehende SDK-Ereignisse werden – soweit das installierte Copilot-SDK sie bereitstellt – mit Rohdaten erfasst.
- Werkzeugaufrufe, Argumente, Ergebnisse und Fehler werden einzeln im Chat protokolliert.
- Antwort, Abschluss und Fehler werden ebenfalls als Kommunikationsprotokoll gespeichert und im Programmiermodus angezeigt.
- Die bestehende Protokollanzeige wird auch für GitHub Copilot verwendet; Ollama bleibt unverändert.
- GitHub-Copilot-Werkzeugaufrufe repariert: Das SDK erhält jetzt einen expliziten Permission-Handler, damit benutzerdefinierte LunaGPT-Werkzeuge nicht mehr mit „Permission denied and could not request permission from user“ blockiert werden.
- Die SDK-Freigabe ersetzt keine LunaGPT-Projektfreigaben: Lesen, Schreiben und Ausführen werden weiterhin für jeden Werkzeugaufruf durch `AgentTools` geprüft; Pfade bleiben auf den ausgewählten Projektordner begrenzt.
- Copilot verwendet jetzt dieselbe aufgabenbezogene Auswahl der Dateiwerkzeuge wie Ollama. Ohne ausgewählten Projektordner schreibt es ausschließlich in den Chat-Arbeitsbereich; Projektwerkzeuge werden nur bei vorhandenem Projektkontext und passenden Freigaben angeboten.
- Copilot-Sitzungsstart repariert: LunaGPT legt den chatbezogenen Arbeitsordner vor `create_session` an und übergibt nur einen existierenden Projekt- oder Chat-Arbeitsordner als `working_directory`.
- Copilot-Sitzung ergänzt um eine explizite `ToolSet().add_custom("*")`-Allowlist für LunaGPTs registrierte AgentTools.
- GitHub-Copilot-Verbindungsfehler behoben: Der SDK-Client verwendet `mode="coding-agent"` mit `RuntimeConnection.for_inprocess()`, damit die von `copilot login` gespeicherten GitHub-Zugangsdaten wie im erfolgreichen Einzeltest automatisch erkannt werden.
- Die gespeicherte Anmeldung der eigenständigen GitHub Copilot CLI wird vom SDK wiederverwendet; die CLI muss während der LunaGPT-Nutzung nicht geöffnet bleiben.
- README um die gemeinsame Nutzung des Copilot-Anmeldeverzeichnisses und die Trennung vom Projekt-Arbeitsverzeichnis ergänzt.
- README ergänzt: vollständige CLI-Anmeldung, SDK-/Runtime-Installation und eigenständiger Verbindungstest mit `mode="coding-agent"`; erfolgreicher Test gibt `Copilot funktioniert!` aus.
- Copilot-Anmeldehilfe korrigiert: Das Skript startet die eigenständige GitHub Copilot CLI statt der nicht loginfähigen SDK-Kompatibilitätslaufzeit. Die README enthält jetzt die vollständige Einrichtung für Debian/Raspberry Pi ARM64 einschließlich CLI-Installation, `/login`, SDK-Laufzeit und Fehlerbehebung.

## Version 1.14.7

- Ollama erhält zusätzlich die letzten bis zu 20 Benutzer- und Assistentennachrichten des aktuellen Chats, für ein natürlicheres chatt Gefühl.
- Die aktuelle Nutzernachricht bleibt separat und unverändert; davor werden die 19 vorherigen Nachrichten übergeben.

## Version 1.14.6

- Ollama-Anweisung für gespeicherte Witze verschärft: Witze müssen wortgetreu und unverändert wiedergegeben werden; keine Umformulierung, Neuinterpretation, Ausschmückung, Kürzung oder Ergänzung.
- Schnelle GPT-/Ollama-Umschaltung direkt in der Chat-Kopfzeile. Installierte Ollama-Modelle können dort ausgewählt und aktualisiert geladen werden.
- Zusätzlich ist ein Button dazu gekommen um alle Modelle über keep_alive=0 aus dem Speicher zu entladen. Der Ollama-Dienst selbst bleibt aktiv.

### 1.14.5 – Korrekte Trennung von Nutzerfrage und Webrecherche bei Ollama Onlinesuche
- Die Originalfrage wird unverändert als letzte Nutzernachricht an Ollama übergeben.
- SearXNG-Ergebnisse werden ausschließlich dem finalen Systemkontext als gekennzeichnetes Quellenmaterial hinzugefügt.
- Recherchetexte können dadurch nicht mehr die Nutzerfrage, Intent-Erkennung oder Gedächtnis-/Werkzeugauswahl verfälschen.
- Die Rechercheanweisung fordert die Beantwortung der konkreten Originalfrage, Quellenprüfung und vollständige Quellen-URLs.


### 1.14.4 – Linksbündige Chatnachrichten nach Markdown-Listen
- Nachrichtenköpfe und Zeitstempel beginnen nach jeder vorherigen Nachricht mit einem neutralen, linksbündigen Absatzformat.
- Listen-Einzüge und Listenformatierungen aus nummerierten oder ungeordneten Markdown-Listen werden nicht mehr in nachfolgende Chatnachrichten übernommen.
- Die Markdown-Formatierung innerhalb der jeweiligen Nachricht bleibt erhalten.

### 1.14.3 – Chatdarstellung und Markdown-Listen getrennt
- Die HTML-Darstellung einzelner Chatnachrichten wird an Nachrichtengrenzen zuverlässig abgeschlossen.
- Nummerierte Markdown-Listen einer Nachricht werden nicht mehr in die folgende Nutzer- oder KI-Nachricht fortgesetzt.
- Die Trennung gilt auch beim schrittweisen Ergänzen neuer Nachrichten während des laufenden Chats.
- Vorhandene Markdown-Formatierungen innerhalb einer Nachricht bleiben erhalten.

### 1.14.2 – Vorrang für Global Memory und Chat Memory bei Ollama
- Ollama prüft passende Einträge aus dem globalen Gedächtnis und dem aktuellen Chat-Gedächtnis ausdrücklich vor allgemeinem Modellwissen.
- Gespeicherte Nutzerangaben, bestätigte Projektentscheidungen, funktionierende technische Lösungen und dauerhafte Präferenzen werden bei Antworten und Arbeitsschritten vorrangig berücksichtigt.
- Global Memory gilt chatübergreifend; Chat Memory ergänzt den aktuellen Gesprächskontext und laufende Aufgaben.
- Eine ausdrücklich neuere Nutzerkorrektur hat Vorrang vor älteren Einträgen. Nicht eindeutig lösbare Widersprüche führen zu einer Rückfrage statt zu einer erfundenen Auflösung.
- System- und Sicherheitsregeln bleiben übergeordnet; gespeicherte Inhalte setzen keine Sicherheitsgrenzen und ersetzen keine erforderlichen Freigaben.
- Dieselbe Prioritätsregel gilt im Ollama-Allgemeinmodus und im Ollama-Programmiermodus.

### 1.14.1 – Chat-Gedächtnis nach Global verschieben
- Im Dialog **Gesprächsgedächtnis** den Button **Nach Global verschieben** ergänzt; verschoben wird der aktuell ausgewählte Eintrag.
- Vor der Übertragung erscheint eine Sicherheitsabfrage. Ohne Bestätigung bleibt der Eintrag unverändert im Chat-Gedächtnis.
- Die Übertragung speichert Titel und Inhalt im globalen Gedächtnis und entfernt anschließend genau den ausgewählten Chat-Eintrag.
- Exakt identische globale Einträge werden erkannt und nicht doppelt angelegt; der ausgewählte Chat-Eintrag wird in diesem Fall nach erfolgreicher Prüfung ebenfalls entfernt.
- Speichern und Entfernen erfolgen innerhalb einer SQLite-Transaktion. Bei Fehlern wird die Transaktion zurückgerollt.
- Die Funktion ist in der deutschen und englischen Oberfläche beschriftet.

### 1.14.0 – Vollständige Übersetzungs- und Kontextmenü-Reparatur
- Einheitliche, sprachabhängige Kontextmenüs für QLineEdit, QTextEdit, QPlainTextEdit und QTextBrowser ergänzt. Die Menüs verwenden die aktuell gewählte Oberflächensprache und berücksichtigen Schreibschutz, Auswahl, Rückgängig/Wiederholen und Zwischenablage.
- Die vorhandenen individuell gestalteten Kontextmenüs bleiben erhalten und verwenden weiterhin die zentrale Übersetzungsfunktion.
- Fehlende englische Übersetzungen in Einstellungen, Ollama-Konfiguration, Programmiermodus, Build-/Debug-Bereich, Sicherungsverwaltung, Chat-Suche, Gesprächsgedächtnis und globalem Gedächtnis ergänzt.
- Dialogtitel, Schaltflächen, Statusmeldungen und Fehlertexte der Gedächtnisverwaltung sowie weitere Hintergrundmeldungen ergänzt.
- Versionsdefinition, README und Debian-Metadaten auf 1.14.0 aktualisiert.
# Nachbesserung der Rechtsklick-Menüs
- Fehler beim Abfangen von Rechtsklicks in mehrzeiligen Qt-Textfeldern behoben: Qt sendet deren Kontextmenü-Ereignisse an das interne Viewport-Widget. Der Ereignisfilter löst dieses Widget nun korrekt zum zugehörigen Texteingabefeld auf.
- Das gilt insbesondere für die Dialoge „Wissen hinzufügen“ und „Eintrag bearbeiten“ im globalen Gedächtnis.
- Kopieren, Einfügen und Alles auswählen im zentralen Kontextmenü vollständig verdrahtet.

### 1.13.10 – Nutzer-/KI-Perspektive im Gedächtnis korrigiert
- Systemanweisungen im allgemeinen Modus und im Programmiermodus präzisieren die Rollen von Nutzer und LunaGPT.
- Selbstbezogene Fragen des Nutzers wie „Wie heiße ich?“, „Was mache ich gerne?“ und „Was sind meine Hobbys?“ werden als Fragen über den Nutzer verstanden und anhand der verfügbaren gespeicherten Nutzererinnerungen beantwortet.
- Fragen an LunaGPT wie „Wie heißt du?“ oder „Was machst du gerne?“ bleiben davon getrennt.
- Auch der Verarbeitungspfad mit bereitgestelltem Gedächtniskontext erhält dieselbe verbindliche Perspektivregel.
- README und Debian-Paketmetadaten auf Version 1.13.10 aktualisiert.

### 1.13.9 - Json Werkzeugbefehl
- Bessere erkennung der Json Befehle unter Ollama.

### 1.13.8 - Optionale Internetsuche für Ollama
- Neues Kontrollkästchen **Internetsuche** direkt neben „Senden“: Die Suche kann für jede Nachricht einzeln aktiviert werden und ist standardmäßig ausgeschaltet. Nach dem Senden wird sie automatisch zurückgesetzt.
- Anbindung einer selbst gehosteten SearXNG-Instanz mit konfigurierbarer Serveradresse (Standard `http://127.0.0.1:8080`).
- Ruft bis zu fünf Suchtreffer ab und lädt passende Webseiteninhalte begrenzt nach; Ollama erhält Suchauszüge, Seiteninhalte und Quellen-URLs als Kontext.
- Ergänzt die Antwortanweisung, Quellen mit vollständigen URLs auszuweisen. Externe Webseiteninhalte werden als nicht vertrauenswürdige Daten gekennzeichnet.
- Der lokale Ollama-Betrieb und der GPT-/OpenAI-Verarbeitungspfad bleiben ohne aktivierte Suche unverändert.
- Keine neuen Python-Pakete oder zwingenden Debian-Abhängigkeiten; verwendet werden Python-Standardbibliothek (urllib, json, html.parser). SearXNG wird separat betrieben.
# Dokumentationsnachtrag zu  – SearXNG auf separatem Port
- README um die Einrichtung der optionalen Ollama-Internetsuche ergänzt.
- Dokumentiert, dass auf dem beschriebenen Raspberry Pi `webproxy.service` Port 8080 und 2222 belegt und unverändert bleiben muss.
- SearXNG wird separat auf `127.0.0.1:8888` vorgesehen; JSON-Ausgabe muss in `settings.yml` aktiviert sein.
- Testbefehle, LunaGPT-Einstellung und Fehlerdiagnose für HTTP 426/400 ergänzt.
## Korrektur innerhalb von – SearXNG-Port voreingestellt
- Die SearXNG-Adresse in den App-Standardeinstellungen und im Einstellungsdialog lautet jetzt `http://127.0.0.1:8888`.
- Bereits gespeicherte alte Standardadresse `http://127.0.0.1:8080` wird beim Laden der Konfiguration automatisch auf Port `8888` umgestellt.
- Individuell vom Nutzer eingetragene SearXNG-Adressen bleiben unverändert.
- README präzisiert: Nach der separaten SearXNG-Einrichtung auf Port 8888 ist keine manuelle Portänderung in LunaGPT nötig.

### 1.13.7 – Nachtrag 7: Luna-Schrift und Lesbarkeit wiederhergestellt
- Die Sprecherüberschrift **🐭 Luna** wird wieder deutlich größer und kräftig lila dargestellt.
- Luna-Antworten erhalten wieder die normale gut lesbare Schriftgröße und die zum hellen bzw. dunklen Design passende Textfarbe.
- Die Nutzerüberschrift bleibt blau; Zeitstempel bleiben klein und dezent grau.
- Zeitstempel, Sprecherreihenfolge und bisherige Absatzabstände bleiben erhalten.
# Nachtrag 6: Datum und Uhrzeit je Chatnachricht
- Jede Nutzer- und Luna-Nachricht zeigt jetzt dezent unter der Sprecherüberschrift ihr lokales Datum und ihre Uhrzeit.
- Beim erneuten Öffnen eines Chats werden die gespeicherten Zeitpunkte aus der Datenbank verwendet; die Anzeige bleibt dadurch stabil.
- Bei Ollama-Streaming wird der Zeitstempel bereits beim Beginn der Antwort angezeigt und mit demselben Zeitpunkt gespeichert.
- Die bestehende Sprecherreihenfolge und Nachrichtenformatierung bleiben erhalten.
# Nachtrag 5: Zusätzliche Leerzeile nach Ollama-Antworten entfernt
- Nach dem Ende einer gestreamten Luna-Antwort wird kein zusätzlicher leerer Textblock mehr eingefügt.
- Die nächste Sprecherüberschrift wird weiterhin regulär durch den Nachrichten-Aufbau in einem neuen Block begonnen.
- Sonstige Chatdarstellung und Formatierung bleiben unverändert
# Nachtrag 4: Sprecherüberschriften im eigenen Absatz
- Sprecherzeilen werden nicht mehr als HTML-Absatzfragmente an den Chat angehängt, sondern über explizite Qt-Textblöcke eingefügt.
- Die Überschrift **Du** bzw. **🐭 Luna** steht dadurch zuverlässig oberhalb des zugehörigen Nachrichtentextes und nicht mehr am Ende der vorherigen Antwort.
- Verlauf, direkt angehängte Nachrichten und Ollama-Streaming verwenden dieselbe Blocktrennung.
# Nachtrag 3: Leerzeichen im Ollama-Streaming
- Eingehende Ollama-Textteile werden als Text statt als einzelne HTML-Fragmente eingefügt.
- Dadurch bleiben führende Leerzeichen an Token-/Chunk-Grenzen erhalten und Wörter werden beim Live-Aufbau nicht unbeabsichtigt zusammengezogen.
# Nachtrag 2: Absatz- und Streamingdarstellung
- Absenderüberschriften werden als eigene Absatzblöcke ausgegeben und dadurch sichtbar vom Nachrichteninhalt getrennt.
- Verlaufsladen, direkt angehängte Nachrichten und Ollama-Streaming verwenden dieselbe Absatzstruktur.
- Streaming-Abschnitte werden mit passenden Absatzabschlüssen beendet; fehlerhafte DIV-Schließungen wurden entfernt.
# Nachtrag: Chatdarstellung korrigiert
- Markdown-Formatierung wird bei angehängten Nachrichten und beim Laden des Verlaufs einheitlich dargestellt.
- Absender und Nachrichteninhalt erhalten klare Abstände und lesbare Absatzformatierung.
- Beim erstmaligen Umbenennen eines Chats wird nur der Titel in der Chatliste aktualisiert. Der sichtbare Verlauf wird dadurch nicht erneut geladen.
# Hybride Gedächtnissuche und inkrementeller Chat-Aufbau
- Global Memory und Chat Memory verwenden eine kombinierte lokale Suche aus Stichworttreffern, Synonymgruppen und einfacher Wortstammnormalisierung.
- Die Suchbegriffe werden erweitert und die gefundenen Einträge anhand ihrer Relevanz bewertet; die Auswahl bleibt auf höchstens 30 Einträge begrenzt.
- Die Suche benötigt weder einen Cloud-Dienst noch zusätzliche Python-Abhängigkeiten oder herunterzuladende Embedding-Modelle.
- Neue Nutzer- und KI-Nachrichten werden an die bestehende Chatdarstellung angefügt, statt nach jeder Nachricht den gesamten Verlauf erneut aufzubauen.
- Der normale Chatwechsel lädt den jeweils ausgewählten Verlauf weiterhin regulär.

### 1.13.6
# Chat Fenster angepasst - Tokens erhöht
- Das Chatfenster baut sich jetz sauberer auf.
- Die auswahl der Tokens wurde in den Einstellungen erhöht.

### 1.13.5
# Stabilisierung der Ollama-Projektsteuerung für Python-Projekte - Bildmodus
- Korrigiert doppelte Projektordner-Präfixe bereits vor der automatischen Projektregistrierung. Ein Pfad wie `Ampel/Ampel/main.py` wird im laufenden neuen Projektauftrag auf `Ampel/main.py` normalisiert.
- Wiederholte `create_project_folder`-Aufrufe für exakt denselben, im aktuellen Werkzeuglauf angelegten Projektordner sind idempotent. Der vorhandene Ordner wird weiterverwendet, nicht erneut angelegt.
- Ein bereits automatisch registrierter Projektordner wird bei einem wiederholten Erstellungsaufruf erkannt; LunaGPT erzeugt keinen verschachtelten zweiten Ordner.
- Unbekannte oder bereits vorhandene nicht-leere Ordner werden weiterhin nicht ungefragt übernommen oder überschrieben.
- Die Ollama-Programmierhinweise für Python-Projekte wurden präzisiert. Für GTK4/PyGObject werden GTK4-APIs statt veralteter GTK3-Aufrufe vorgegeben.
- Nach dem Schreiben eines Python-Projekts soll `check_project_python` zur Syntaxprüfung verwendet werden; ein Programmstart erfolgt nur bei ausdrücklichem Nutzerauftrag.
- C++-/CMake-Projekte und der GPT-/OpenAI-Verarbeitungspfad bleiben von diesen Python-spezifischen Anpassungen unberührt.
- Neuer Bildmodus für hochgeladene Bilder unter Ollama, Bildmodus beenden mit z.B. Neues Thema siehe Anleitung.
- Anleitung aktualisiert
- Neuen Anbieter für Bildgenerierung hinzugefügt.

### 1.13.4 
# Neues KI-Werkzeug `delete_project_path`: Auf ausdrückliche Nutzeranweisung können Dateien und Ordner im ausgewählten Projektordner ohne zusätzliche Bestätigungsabfrage gelöscht werden.
- Löschzugriff erfordert die aktivierte Projekt-Schreibfreigabe; Pfade werden auf den ausgewählten Projektordner begrenzt. Projektstamm, interne Sicherungen, symbolische Links und der aktuell laufende LunaGPT-Quellcode sind geschützt.
# Direkte Projektordner-Löschung
- Neues KI-Werkzeug `delete_project_path` zum direkten Löschen ausdrücklich angeforderter Dateien und Ordner im ausgewählten Projektordner.
- Keine zusätzliche Bestätigungsabfrage nach einer klaren Nutzeranweisung.
- Schutzprüfungen für den Projektstamm, interne Sicherungen, symbolische Links und den aktuell laufenden LunaGPT-Quellcode.
- Die Projekt-Schreibfreigabe bleibt Voraussetzung.
# Erste eigenständige Ollama-Integration
- Separater Anbieter-Schalter für GPT/OpenAI und lokales Ollama in den Einstellungen.
- GPT bleibt auf dem bisherigen OpenAI-Responses-API-Worker; Ollama verwendet einen eigenen `/api/chat`-Verarbeitungspfad.
- Ollama-Serveradresse und Modell werden getrennt von OpenAI-Modell und API-Schlüssel gespeichert.
- Installierte Ollama-Modelle können über `/api/tags` abgerufen werden.
- Ollama-Kontextgröße ist separat auf 4.096, 8.192 oder 16.384 Tokens einstellbar; Standard ist 8.192.
- Separater Ollama-Thinking-Schalter; die Einstellung wird nur an Ollama übergeben.
- Ollama kann die vorhandenen LunaGPT-Agentwerkzeuge über native Tool-Calls aufrufen.
- Bestehende Sprach- und OpenAI-Einstellungen bleiben im vorhandenen Konfigurationspfad.
– NoThink-Schalter in den Einstellungen
- Die Ollama-Einstellung ist jetzt als ausdrücklich gewünschtes Kontrollkästchen „NoThink aktivieren (Thinking deaktivieren)“ sichtbar.
- Aktiviertes NoThink wird als `think: false` an Ollama übergeben; deaktiviertes NoThink erlaubt Thinking.
- Die Einstellung wird dauerhaft in der LunaGPT-Konfiguration gespeichert.
- Bilder und Pdf Dateien untersuchen für Ollama hinzugefügt 
# Verlässliches Speichern ausdrücklicher Ollama-Merk-Aufträge (02.12.2026)
- Ausdrückliche Anweisungen wie „Merk dir das“ werden von LunaGPT selbst verarbeitet und nicht mehr allein Gemma/Qwen überlassen.
- Standardmäßig wird die Information im Gesprächsgedächtnis des aktuellen Chats gespeichert. Nur bei ausdrücklicher Nennung des globalen bzw. chatübergreifenden Gedächtnisses wird global gespeichert.
- LunaGPT prüft nach dem Schreibvorgang, ob der Eintrag tatsächlich in der SQLite-Datenbank vorhanden ist.
- Eine Erfolgsmeldung wird ausschließlich nach erfolgreicher Datenbankprüfung ausgegeben. Bei Speicherfehlern wird der Fehler gemeldet, statt eine Speicherung vorzutäuschen.
- Währenddessen werden ungeprüfte Modell-Zwischenantworten nicht live angezeigt. Andere Ollama-Anfragen und der GPT-/OpenAI-Pfad bleiben unverändert.
# Timeout-Erweiterung im Programmiermodus (02.12.2026)
- Erhöht das Zeitlimit für Ollama-Antworten auf 15 Minuten (900 Sekunden).
- Projektbefehle und Buildskripte im Programmiermodus erhalten ebenfalls bis zu 15 Minuten.
# Ollama-Gedächtniswerkzeuge nur bei Bedarf (02.12.2026)
- Im Allgemein-Modus sucht LunaGPT passende Global-Memory- und Chat-Memory-Einträge weiterhin vor dem Modellaufruf und übergibt sie als Kontext.
- Bei normalen Nachrichten wie Begrüßungen und allgemeinen Wissensfragen werden keine Gedächtnis-Werkzeugdefinitionen und keine zusätzlichen Gedächtnisverwaltungsanweisungen an Ollama gesendet.
- `search_memory` bleibt dem Programmiermodus vorbehalten, da die relevante Erinnerungssuche im Allgemein-Modus bereits LunaGPT übernimmt.
- Speicherwerkzeuge werden im Allgemein-Modus nur bei ausdrücklichen Speicherwünschen oder erkennbar wichtigen Entscheidungen, Projektständen und offenen Punkten bereitgestellt. Global Memory und Chat Memory bleiben erhalten.
- GPT-/OpenAI-Pfad, Datenbankschema, gespeicherte Erinnerungen und Projektwerkzeuge bleiben unverändert. Versionsnummer bleibt 1.13.4.
# Live-Anzeige der Antwort im Allgemein-Modus (02.12.2026)
- Normale Ollama-Antworttexte werden jetzt auch im Modus „Allgemein“ während der Generierung fortlaufend im Chat angezeigt, statt erst nach Abschluss.
- Im Allgemein-Modus erscheinen weiterhin keine Analyse-Daten oder technischen Ollama-Kommunikationsprotokolle.
- Im Programmiermodus bleiben die bisherigen laufenden Antworttexte und technischen Protokolle sichtbar.
- Die eigentliche Modellverarbeitung, Werkzeugaufrufe und gespeicherten Protokolldaten bleiben unverändert.
# Modusabhängige Anzeige von Analyse- und Ollama-Daten (02.12.2026)
- Im Modus „Allgemein“ werden technische Ollama-Kommunikationsprotokolle und laufende Ollama-Zwischentexte nicht mehr im Chat angezeigt. Sichtbar bleibt die normale fertige LunaGPT-Antwort.
- Im „Programmiermodus“ bleiben die bisherigen Ollama-Protokolle sowie die laufenden Ollama-/LunaGPT-Texte sichtbar.
- Bereits gespeicherte Kommunikationsprotokolle werden im Allgemein-Modus ausgeblendet und im Programmiermodus weiterhin angezeigt.
- Ein Wechsel des Modus baut die Chatdarstellung passend neu auf. Die eigentliche Modellverarbeitung, Werkzeugaufrufe und gespeicherten Protokolldaten bleiben unverändert.
# Korrektur des Ollama-Projektstarts und der Datei-Erstellung (02.12.2026)
- Korrigiert die Fortsetzung nach dem Anlegen eines neuen Projektordners: LunaGPT fordert die fehlenden Dateien jetzt direkt mit `write_project_file` und korrekten relativen Pfaden an.
- Verhindert die bisherige Schleife mit `list_project_files`, das nur den ausgewählten Projektstamm und keinen beliebigen Unterordner auflisten kann.
- Die automatische Registrierung bleibt an das tatsächliche Vorhandensein einer Projekt-/Build-Datei und mindestens einer Quelldatei gebunden.
# Kompatibilität für JSON-Toolaufrufe lokaler Ollama-Modelle (02.12.2026)
- Ergänzt die Erkennung von JSON-formatierten Werkzeugaufrufen, wenn ein Ollama-Modell sie im normalen Antworttext statt im nativen `tool_calls`-Feld zurückgibt.
- Ausgeführt werden ausschließlich Werkzeuge, die LunaGPT für den aktuellen Auftrag freigegeben hat; Argumente werden gegen die jeweilige Werkzeugdefinition geprüft.
- Native Ollama-Toolaufrufe bleiben unverändert unterstützt.
- Der Programmier-Systemprompt ist modellneutral und nennt nicht mehr fest Gemma.
# Zuverlässiger Ollama-Projektablauf und doppelte Schreibaufrufe (02.12.2026)
- Identische erneute Schreibaufrufe für Projektdateien schreiben den Inhalt nicht nochmals und erzeugen keine zusätzlichen Sicherungen. Eine Sicherung wird nur bei einer tatsächlichen Inhaltsänderung angelegt.
- Bei neu angelegten Projekten erkennt LunaGPT automatisch, sobald sowohl eine Build-/Projektdatei als auch Quellcode vorhanden sind, und ordnet den Projektordner dauerhaft dem aktuellen Chat zu. Damit hängt der Wechsel des Projektstamms nicht mehr davon ab, dass das Modell den separaten Registrierungsschritt zuverlässig aufruft.
- Ein nachfolgender Registrierungsaufruf für denselben automatisch zugeordneten Ordner ist idempotent und erzeugt keinen Fehler.
- Die Ollama-Systemanweisung verwendet echte Zeilenumbrüche und weist das Modell ausdrücklich an, erfolgreich gespeicherte Dateien nicht erneut zu schreiben, sondern mit dem nächsten offenen Schritt fortzufahren.
- Bei einer leeren Modellantwort fordert LunaGPT zur Fortsetzung auf, ohne bereits erfolgreich gespeicherte Dateien erneut schreiben zu lassen.
# Schutz für Ollama-C++-Projektabläufe (02.12.2026)
- Doppelte Projektordner-Präfixe nach der Projektregistrierung werden vor dem Schreiben automatisch entfernt; LunaGPT meldet den korrigierten Zielpfad.
- C++-/CMake-Dateien können direkt angelegt oder geändert werden. Die Projektanalyse ist vor der CMake-Konfiguration erforderlich.
- CMake-Builds werden nur nach einer nachweislich erfolgreichen Konfiguration mit gültigem `CMakeCache.txt` zugelassen.
- Der Programmstart aus einem CMake-Buildordner wird bis zum erfolgreichen Build blockiert. Dateiänderungen invalidieren Analyse-, Konfigurations- und Buildstatus.
- übrige Ollama-, GPT- und UI-Funktionen bleiben unverändert.
# Schlanke Ollama-Anfragen und bedarfsgerechter Arbeitskontext
- Bei normalen Fragen erhält Ollama ausschließlich den Text der aktuellen Nutzereingabe; Systemprompt, Chatverlauf und Erinnerungen werden nicht mitgesendet.
- Bei ausdrücklichen Erstellungs-, Programmier-, Datei-, Build-, Kompilier- und Ausführungsaufträgen wird der für die Arbeit erforderliche Chat-/Projektkontext einschließlich der verfügbaren Werkzeuge bereitgestellt.
- Die Werkzeugerkennung bewertet nur die aktuelle Nutzernachricht, damit ein vorheriger Programmierauftrag nicht versehentlich Werkzeuge für eine spätere einfache Frage aktiviert.
- Der GPT-/OpenAI-Verarbeitungspfad bleibt unverändert.
# Ollama-Anfragebeschleunigung
- Bei normalen Fragen werden die 28 umfangreichen Werkzeugdefinitionen nicht mehr an Ollama übertragen; bei erkannten Datei-, Projekt-, Programmier- und Arbeitsaufträgen bleiben alle Werkzeuge verfügbar.
- Ollama erhält `keep_alive: 30m`, damit das ausgewählte Modell nach einer Anfrage länger geladen bleibt.
- Streaming, NoThink und der GPT-/OpenAI-Pfad bleiben erhalten.
# Ollama-Streaming und Antworttempo
- Ollama-Antworten werden jetzt während der Generierung tokenweise im Chat angezeigt.
- Der Ollama-Aufruf nutzt Streaming statt auf die vollständige Antwort zu warten.
- Der Verbindungs-Timeout wurde auf 600 Sekunden erhöht, damit langsame Generierungen nicht nach kurzer Wartezeit abbrechen.
- Die Standard-Kontextgröße für neue Installationen wurde auf 4.096 Tokens reduziert; 8.192 und 16.384 bleiben auswählbar.
- Der GPT-/OpenAI-Verarbeitungspfad wurde nicht geändert.
# Korrektur der Stimmenspeicherung
- Asynchrone Erkennung der eSpeak-NG-/MBROLA-Stimmen überschreibt die gespeicherte Stimme beim Öffnen der Einstellungen nicht mehr mit der vorläufigen Standardauswahl.
- Eine während der Erkennung ausdrücklich getroffene neue Stimmauswahl bleibt erhalten.
- Keine Änderung an GPT-/Ollama-Verarbeitung oder Sprachwiedergabe.
# Korrektur der Ollama-Modellspeicherung
- Ausgewähltes Ollama-Modell wird korrekt über `QComboBox.currentText()` ausgelesen und beim Speichern der Einstellungen dauerhaft in `~/.config/lunagpt/config.json` abgelegt.
- Beim erneuten Öffnen der Einstellungen wird das zuletzt gespeicherte Modell wieder ausgewählt.
# Ollama: schlanke getrennte Anfrage-Modi
- Allgemein-Modus sendet an Ollama ausschließlich den Text der aktuellen Nutzernachricht – ohne Systemprompt, Verlauf, Erinnerungen, Anhänge oder Werkzeuge.
- Programmiermodus sendet nur einen kompakten Gemma-Systemkontext, den aktuellen Auftrag und eine auf die Aufgabe zugeschnittene Auswahl benötigter Werkzeuge.
- Der vollständige globale LunaGPT-Systemprompt und der komplette Chatverlauf werden nicht mehr pauschal an Ollama übertragen.
- Projektpfade und die tatsächlich aktivierten Lese-, Schreib- und Buildfreigaben werden knapp übermittelt; die vorhandenen Schutzprüfungen der Werkzeuge bleiben bestehen.
- GPT-/OpenAI-Verarbeitung bleibt unverändert; Versionsnummer bleibt 1.13.4.
# Ollama: robustere C++-/GUI-Projekt-Builds
- `analyze_project` meldet jetzt die über `pkg-config` erkannten Versionen und Verfügbarkeit von GTK 4, GTK 3, Qt 6/5 und SDL2.
- Der Ollama-Programmierkontext weist an, nur tatsächlich verfügbare GUI-Entwicklungsbibliotheken zu verwenden und fehlende GTK-Entwicklungspakete ausdrücklich zu melden.
- Build-Werkzeugbeschreibung und Programmierhinweise verlangen getrennte Aufrufe für CMake-Konfiguration, Build und Programmstart; irreführende Beispiele mit verketteten Befehlen wurden entfernt.
- Sicherheitsnetz für neue Projekte: Wenn genau ein direkter Projekt-Unterordner eine `CMakeLists.txt` enthält und der ausgewählte Stamm selbst kein CMake-Projekt ist, wird dieser Unterordner beim ersten CMake-Aufruf als Projektstamm übernommen und dem Chat zugeordnet.
- Die vorhandenen Freigabe-, Pfad- und Shell-Operator-Schutzprüfungen bleiben bestehen. Versionsnummer bleibt 1.13.4.
# Vollständige Ollama-Kommunikationsüberwachung
- Jede Anfrage an `/api/chat` wird einschließlich Systemprompt, Nachrichtenverlauf und übermittelter Tool-Schemas protokolliert.
- Jeder empfangene JSONL-Response-Chunk wird unverändert mitgespeichert; fehlerhafte Chunks und HTTP-/Verbindungsfehler werden ebenfalls dokumentiert.
- Zusammengesetzte Assistant-Antworten, Tool-Aufrufe mit Argumenten und Tool-Ergebnisse werden als einzelne Protokolleinträge aufgezeichnet.
- Protokolleinträge erscheinen während der Ollama-Ausführung direkt im Chat und werden als Chatnachrichten dauerhaft gespeichert; sie sind nach erneutem Öffnen des Chats weiterhin sichtbar.
- Die Überwachung wird ausschließlich im Ollama-Pfad aktiviert. GPT-/OpenAI-Verarbeitung bleibt unverändert.
# Wiederherstellung der Ollama-Leerantwort-Korrektur
- Die bereits vorhandene Korrektur gegen leere Ollama-Antworten ist wieder enthalten.
- Bei einer leeren Antwort ohne Tool-Aufruf fordert LunaGPT Ollama bis zu drei Mal zur konkreten Fortsetzung auf.
- Bleibt die Antwort danach leer, wird ein aussagekräftiger Fehler ausgelöst statt des alten Platzhalters „(Ollama hat keine Textantwort geliefert.)“.
- Nach einer gültigen Textantwort oder einem Tool-Aufruf wird der Zähler zurückgesetzt.
- Die Fortsetzungsversuche werden im Ollama-Kommunikationsprotokoll mitgezählt.
# Korrektur der neuen Projektordner-Erstellung
- Neues Werkzeug `create_project_folder` erstellt einen direkten Projekt-Unterordner, ohne den aktuell ausgewählten Eltern-Projektstamm vorzeitig umzustellen.
- Projektdateien werden vor der Registrierung mit dem Projektnamen im relativen Pfad geschrieben, z.B. `Ampel/CMakeLists.txt` und `Ampel/main.cpp`.
- Erst `register_new_project_folder` stellt nach vorhandenen Projektdateien den Projektstamm auf den neuen Unterordner um.
- Die Ollama-Anweisungen unterscheiden ausdrücklich zwischen Pfaden vor und nach der Registrierung und verhindern so doppelte Verschachtelungen wie `Ampel/Ampel`.
- Der neue Ordner wird nur angelegt, wenn er noch nicht existiert; vorhandene Ordner werden nicht überschrieben.
- Die Build-Schritte bleiben getrennte Einzelaufrufe.
# Korrektur des Ollama-Projektablaufs
- Die fehlerhafte Schreibsperre vor dem Erstellen von C++-/CMake-Dateien wurde entfernt. Sie hatte den Ablauf blockiert, weil Gemma vor dem Schreiben eine Projektanalyse aufrufen musste, obwohl die Analyse für den später registrierten Projektordner gedacht war.
- Neue Projekte dürfen jetzt zuerst ihre Dateien im neu angelegten Unterordner erhalten und anschließend registriert werden.
- `analyze_project` bleibt als technische Voraussetzung unmittelbar vor der CMake-Konfiguration bestehen; Build und Programmstart bleiben an erfolgreiche vorherige Schritte gebunden.
- Die Pfadkorrektur gegen doppelte Projektordner-Präfixe bleibt erhalten.
- Ein bereits vorhandener, leerer Projektordner aus einem abgebrochenen Erstellungsversuch kann sicher weiterverwendet werden. Nicht leere Ordner und Symlinks werden weiterhin nicht übernommen oder überschrieben.
# Ollama-Buildablauf zuverlässig fortsetzen (02.12.2026)
- Ein ausdrücklich angeforderter CMake-Build wird nicht mehr als abgeschlossen behandelt, nur weil das Modell eine Textantwort ohne Werkzeugaufruf zurückgibt.
- LunaGPT prüft anhand tatsächlicher Werkzeugergebnisse, ob Projektanalyse, CMake-Konfiguration, Build und Programmstart erfolgt sind, und fordert den jeweils nächsten fehlenden Schritt gezielt an.
- Fehlgeschlagene Konfigurationen und Builds werden anhand der echten Werkzeugausgaben zur Fehlerkorrektur zurückgegeben; ein Fehlschlag wird nicht als Erfolg gewertet.
- Die Ollama-Anweisung zur automatischen Projektregistrierung wurde mit der technischen Build-Reihenfolge vereinheitlicht. Ein unnötiger manueller Registrierungsschritt wird nicht mehr erzwungen.
- Die ZIP enthält nun eine einzige kanonische Quellstruktur. Die zuvor abweichende `src/`-Kopie wurde entfernt; der ZIP-Quellcode entspricht dem tatsächlich paketierten DEB-Quellcode.
# C++-Quelldatei vor Build-Fortsetzung sicherstellen (02.12.2026)
- Der automatische Build-Fortsetzer prüft jetzt zuerst, ob neben der CMakeLists.txt mindestens eine C++-Quelldatei im Projekt vorhanden ist.
- Fehlt die Quelldatei, fordert LunaGPT gezielt `write_project_file` für `main.cpp` an und überspringt Analyse, CMake-Konfiguration und Build bis zum erfolgreichen Speichern.
- Damit wird verhindert, dass der Agent nach dem Schreiben nur der CMakeLists.txt fälschlich direkt zur Projektanalyse oder Konfiguration springt.
# Ollama-Projektstart ohne Werkzeugaufruf absichern (02.12.2026)
- Ein ausdrücklich beauftragter Erstellungs-/Build-/Startauftrag wird nicht mehr als erledigt akzeptiert, wenn Gemma zunächst nur eine Textankündigung oder eine erneute Bestätigungsfrage ausgibt.
- Fehlt noch eine CMakeLists.txt, fordert LunaGPT abhängig vom tatsächlichen Projektordner gezielt die Ordneranlage oder das Prüfen und Anlegen der fehlenden Projektdateien an.
- Eine bereits ausdrücklich erteilte Nutzerfreigabe wird nicht durch eine erneute Bestätigungsfrage des Modells aufgehoben.
- Spezifische Folgeschritte – insbesondere das Schreiben von `main.cpp` – werden nicht mehr durch eine allgemeinere Build-Aufforderung überschrieben.
- Die bestehende Projektregistrierung, Analyse-, Konfigurations-, Build- und Startreihenfolge bleibt erhalten.
# Gemeinsamer Gedächtniszugriff für Ollama (02.12.2026)
- Ollama erhält in Allgemein- und Programmiermodus die zur aktuellen Anfrage passenden Einträge aus Global Memory und dem Chat Memory des geöffneten Chats.
- Ollama kann bei Bedarf mit `search_memory` beide lokalen Gedächtnisse gezielt durchsuchen, ohne den vollständigen Chatverlauf oder den umfangreichen GPT-Systemprompt zu erhalten.
- Die LunaGPT-Speicherwerkzeuge `save_knowledge` und `save_chat_memory` stehen Ollama ebenfalls zur Verfügung. Neue Einträge werden weiterhin ausschließlich in der vorhandenen LunaGPT-Datenbank gespeichert.
- Im Allgemein-Modus sind ausschließlich Gedächtniswerkzeuge verfügbar; Datei-, Projekt- und Build-Werkzeuge bleiben dem Programmiermodus vorbehalten.
- Die bestehenden Speicherregeln bleiben erhalten: Global Memory nur für ausdrücklich bestätigte dauerhafte Informationen; vorläufige Punkte ausschließlich im aktuellen Chat Memory. Die Einstellung zum automatischen globalen Speichern wird berücksichtigt.
- GPT-/OpenAI-Verarbeitung und bestehende Gedächtnisverwaltung bleiben unverändert.
# Timeout im Programmiermodus einstellbar (02.12.2026)
- In den Einstellungen lässt sich das Zeitlimit für den Programmiermodus jetzt selbst festlegen: 5, 10, 15, 20, 25 oder 30 Minuten.
- Die Auswahl wird dauerhaft in der LunaGPT-Konfiguration gespeichert; Standardwert bleibt 15 Minuten.
- Das gewählte Zeitlimit wird für Ollama-Streaming-Anfragen sowie ausgeführte Projekt-, Build- und Release-Prüfbefehle verwendet.
## 1.13.3
- Integrierte Hilfe vollständig um die vorhandenen Projektmanager-Funktionen erweitert: Dateibaum und Editor, Python-Prüfung und -Start, C/C++-Builds, CMake-Konfiguration und -Ziele, pkg-config-Bibliotheksauswahl, Programmargumente, Konsoleneingabe, Prozess-Stopp und interaktives GDB-Debugging.
- Die Hilfe ist für Deutsch und Englisch ergänzt und beschreibt Voraussetzungen sowie die vorhandenen Ausführungsfreigaben.
- Chat-Programmstart und die Abgrenzung zwischen Chat-Arbeitsbereich und ausgewähltem Projektordner werden in der Hilfe erklärt.
- Projektmanager: Python-, C++-, CMake- und GDB-Starts werden in einer eigenen Prozessgruppe ausgeführt. Beim Stoppen oder Schließen werden dadurch auch zugehörige Unterprozesse beendet; fremde Prozesse bleiben unberührt.
- Projektmanager: Prozessgruppen erhalten zunächst SIGTERM und nach einer kurzen Schonfrist nötigenfalls SIGKILL. Das Fenster schließt erst nach der Beendigungsphase.
- Nutzernachrichten werden samt Chat-Titelaktualisierung und Verlaufsvorbereitung in einem Hintergrundthread gespeichert und geladen.
- KI-Antworten werden in einem Hintergrundthread dauerhaft gespeichert; die Oberfläche wartet nicht synchron auf SQLite.
- Manuelles Hinzufügen, Bearbeiten und Löschen von Gesprächserinnerungen läuft asynchron.
- Manuelles Hinzufügen und Löschen globaler Erinnerungen läuft asynchron.
- Chat anlegen, umbenennen, archivieren und endgültig löschen laufen in Hintergrundthreads mit Transaktionen für Löschvorgänge.
- Öffnen von Suchfundstellen und „Letzte Antwort vorlesen“ verwenden Hintergrundabfragen.
- Datenbankprüfung, Schema-Updates und Indexaufbau erfolgen beim Start in einem Hintergrundthread mit einer kleinen Ladeanzeige.
- C++-Einstiegssuche, Ermittlung der C++-Quelldateien, pkg-config-Abfragen und CMake-Ziel-/Artefaktsuche laufen in Hintergrundthreads.
- Das schrittweise Anzeigen großer Chatlisten, Chatverläufe und Gedächtnislisten gibt der Oberfläche zwischen den Blöcken Zeit zur Verarbeitung anderer Eingaben.
- Das Schließen des Projekteditors wartet nicht synchron auf laufende Hintergrundthreads oder Build-/Debug-Prozesse.
- Gedächtnisschutz: Unterschiedliche Gesprächserinnerungen werden nicht aufgrund ähnlicher Titel überschrieben oder zusammengeführt.
- Globaler Transfer ist transaktional: Nur ein exakt inhaltsgleicher Chat-Eintrag wird nach erfolgreicher Speicherung entfernt.
- Globales und chatbezogenes Gedächtnis besitzen keine künstliche Eintragsgrenze; pro Anfrage werden bis zu 30 passende Einträge je Ebene in den KI-Kontext übernommen.
- Gedächtnissuche und Relevanzbewertung laufen im Hintergrund.
- Chatliste, Laden umfangreicher Chatverläufe, globale Chat-Suche und Gedächtnislisten werden asynchron geladen.
- Chat-Import und -Export sowie das Einlesen von Anhängen laufen in Hintergrundthreads.
- Erkennung von eSpeak-/MBROLA-Stimmen, Audioausgängen und Mikrofonen sowie der Soundtest laufen im Hintergrund.
- Suchen, Lesen, Vergleichen und Wiederherstellen von Projektsicherungen laufen im Hintergrund.
- Sicherung und Wiederherstellung des globalen Gedächtnisses laufen im Hintergrund und verwenden beim Import eine Datenbanktransaktion.
- SQLite-WAL-Modus, Busy-Timeouts und Indizes unterstützen größere lokale Datenbanken.
# Korrektur Prozessstart
- Prozessgruppen werden über den Linux-Systembefehl `setsid` gestartet; dadurch ist der Start auch mit älteren PySide6-/Qt-Versionen möglich.
- Desktop-Umgebungsvariablen bleiben für externe GUI-Programme erhalten; PySide6-interne Qt-Pluginpfade werden bei Bedarf bereinigt.
# Korrektur – Programmstart aus KI-Chats
- Vorhandene ausführbare Programme können im freigegebenen Projektordner bereits mit Lese- und Ausführungsfreigabe gestartet werden; Schreibfreigabe ist dafür nicht erforderlich.
- Build- und Änderungsbefehle im ausgewählten Projektordner benötigen weiterhin zusätzlich die Schreibfreigabe.
- Bereits vorhandene Programme im Chat-Arbeitsbereich werden als eigenständige Prozesse gestartet, statt den KI-Worker bis zum Programmende zu blockieren.
- Beim Start externer Programme wird die Desktop-Sitzungsumgebung übernommen; PySide6-eigene Qt-Pluginpfade werden wie im Projektmanager aus der Umgebung entfernt.
- Projektmanager, Paketabhängigkeiten und Versionsnummer bleiben unverändert.
# Korrektur – automatische Projektordner-Zuordnung pro Chat
- Neues Werkzeug `register_new_project_folder` ergänzt: Nach dem Erstellen eines eigenständigen neuen Projekts kann Luna dessen direkten Projekt-Unterordner dauerhaft dem aktuellen Chat zuordnen.
- Registrierung prüft den direkten Unterordner, schließt typische Verzeichnisnamen wie `src`, `build`, `docs`, `data`, `assets` und `tests` aus und verlangt erkennbare Projekt-Einstiegs- oder Build-Dateien.
- Die Projektzuordnung wird über ein Qt-Signal im GUI-Hauptthread gespeichert; die Projektanzeige des betroffenen Chats wird sofort aktualisiert.
- Beim Registrieren wechselt auch der Agent-Kontext auf den neuen Projektstamm, damit anschließende Build- und Startbefehle relativ zum neuen Projektordner laufen.
- Bestehende Chats und andere Chat-Projektzuordnungen bleiben unverändert. Die vorhandenen Freigaben gelten nur innerhalb des bereits freigegebenen übergeordneten Ordners weiter.
- Die integrierte Hilfe wurde auf Deutsch und Englisch um die automatische Zuordnung neuer Projekte ergänzt.
# Korrektur – Erstellen neuer Chats nach Worker-Ende 
- `new_chat()` behandelt jetzt sicher bereits gelöschte `FunctionWorker`-Qt-Objekte und verwirft ungültige Python-Wrapper, statt beim Aufruf von `isRunning()` abzustürzen.
- Ein eigener Pending-Status verhindert doppelte parallele Chat-Erstellungen; bei Erfolg oder Fehler wird er zurückgesetzt.
# GDB-Erkennung nach Prozessgruppenstart
- Debugger-Erkennung verwendet jetzt den gespeicherten ursprünglichen Programmnamen, wenn GDB über `setsid` gestartet wird. Dadurch wird ein laufender GDB-Prozess nicht mehr fälschlich als inaktiv erkannt.

## 1.13.2
- Gedächtnisschutz korrigiert: unterschiedliche Gesprächserinnerungen werden nicht mehr aufgrund einer Titelähnlichkeit von 82 % überschrieben.
- Chat- und globale Erinnerungen werden nur bei exakt identischem Inhalt als wiederholter Speichervorgang erkannt; ähnliche Witze und andere eigenständige Inhalte bleiben getrennt.
- Globaler Transfer ist transaktional: Nur ein exakt inhaltsgleicher Eintrag wird nach erfolgreichem Speichern aus dem Gesprächsgedächtnis entfernt. Andere Chat-Erinnerungen und der Chatverlauf bleiben erhalten.
- Keine künstliche Obergrenze für gespeicherte globale oder chatbezogene Erinnerungen; höchstens 30 passende Einträge je Ebene werden pro Anfrage in den KI-Kontext übernommen.
- Suche und Relevanzbewertung beider Gedächtnisebenen laufen in einem QThread im Hintergrund.
- SQLite-WAL-Modus, Busy-Timeouts und Indizes für Gedächtnis- und Chatabfragen ergänzt.
- C++-Syntaxhervorhebung für `.cpp`, `.cc`, `.cxx`, `.c`, `.h`, `.hpp`, `.hh` und `.hxx` im Projektmanager ergänzt.
- C++-Syntaxprüfung mit `g++ -fsyntax-only` sowie Builds mit `g++`/`c++` in ein Ziel innerhalb des ausgewählten Projektordners ergänzt.
- Start vorhandener Python-Programme aus dem ausgewählten Projektordner ergänzt; Argumente werden unterstützt.
- Start zuvor im Projektordner gebauter ausführbarer Programme ergänzt.
- Ausführung bleibt an die vorhandenen Lese-, Schreib- und Build-Freigaben gebunden; Pfade außerhalb des ausgewählten Projekts werden abgewiesen.
- Bestehende Python-, Chat-, Gedächtnis-, Projekt- und Sicherungsfunktionen bleiben erhalten.
# CMake- und GDB-Unterstützung
- Debian-Abhängigkeiten um `cmake` und `gdb` ergänzt; `build-essential` bleibt für g++/make enthalten.
- Projektmodus erlaubt sichere CMake-Konfiguration und Builds innerhalb des ausgewählten Projektordners.
- Nicht-interaktives GDB-Debugging mit Programmstart und Backtrace ergänzt.
- README und ZIP-Installationsskript an die benötigten Entwicklungswerkzeuge angepasst.
# Integrierte Entwicklungssteuerung
- Build-, Start-, Debug- und Stop-Schaltflächen im Projektmanager ergänzt.
- Integrierte Programmausgabe und stdin-Eingabe über QProcess ergänzt.
- Python-Syntaxprüfung/-Start, C++-Build/-Start, CMake-Konfiguration/-Build und GDB-Batchlauf über die Oberfläche erreichbar.
- Ausführungsschaltflächen nur bei aktivierter Projekt-Build-Freigabe.
# Fehlernavigation im Projektmanager
- Compilerdiagnosen von GCC/Clang und Python-Tracebacks werden in der integrierten Konsole erkannt.
- Schaltfläche „Zum Fehler springen“ öffnet die gemeldete Datei innerhalb des ausgewählten Projektordners und positioniert den Cursor an der Fehlerzeile.
- Pfade außerhalb des Projektordners werden aus Sicherheitsgründen nicht geöffnet.
# IDE-Abschlussausbau
- Interaktive GDB-Steuerung mit Haltepunkt an der Cursorzeile, Fortsetzen, Einzelschritt, nächste Zeile, lokalen Variablen und Ausdrucksauswertung ergänzt.
- CMake-Ziele werden nach der Konfiguration erkannt und im Projektmanager auswählbar gemacht.
- Programmargumente können für Python- und C++-Programme angegeben werden.
- C++-Build ohne CMake berücksichtigt die C/C++-Quelldateien des ausgewählten Projekts.
- Doppelklick auf erkannte Compiler- und Python-Fehlerzeilen öffnet die Fehlernavigation.
# IDE-Funktionsausbau (Fortsetzung)
- GDB-Inspektor ergänzt: Ausgabe von Argumenten, lokalen Variablen und Aufrufstapel; Ausdrücke können überwacht und die Überwachung gelöscht werden.
- Erkannte lokale Variablen, Argumente und überwachte Ausdrücke werden in einer tabellarischen Debugger-Variablenansicht angezeigt; vollständige GDB-Ausgabe bleibt in der Konsole.
- GDB-Aktionen für 16-Byte-Speicherauszug und CPU-Register ergänzt; Ergebnisse erscheinen in einer eigenen Registerkarte.
- CMake-Build-Typ und C++-Standard sind auswählbar; CMake konfiguriert die gewählten Werte vor jedem Build neu und baut parallel.
- Bibliotheksverwaltung ergänzt: installierte pkg-config-Pakete auswählen und deren Compiler-/Linker-Flags bei direkten g++-Builds verwenden.
- IDE-Einstellungen werden projektbezogen gespeichert.
- pkgconf als Abhängigkeit für die Bibliotheksverwaltung ergänzt; README und ZIP-Installer aktualisiert.
# IDE-Fertigstellung vor der Testphase
- GDB-Steuerung auf die GDB/MI2-Schnittstelle umgestellt; Antworten werden strukturiert ausgewertet statt als unformatierte Befehlsausgabe behandelt.
- Variablen, Funktionsargumente, Aufrufstapel, überwachte Ausdrücke und untergeordnete Werte werden im Debugger-Inspektor dargestellt und bei Haltepunkten aktualisiert.
- Speicherabfragen verwenden die ausgewertete Adresse; Registerwerte werden mit Registernamen ausgegeben.
- Separates PTY für das debugte Programm ergänzt, damit Programmeingaben auch während einer GDB-Sitzung möglich sind.
- CMake-File-API zur Erkennung ausführbarer Targets ergänzt; die gewählte Konfiguration wird für Multi-Config-Generatoren berücksichtigt.
- CMake-Generator, Build-Verzeichnis, Toolchain-Datei, C- und C++-Compiler konfigurierbar; getrennte Build-Pfade verhindern das Vermischen inkompatibler Generator-/Compiler-Caches.
- Ausgewählte pkg-config-Bibliotheken werden zusätzlich bei CMake-Projekten über eine projektlokale CMake-Erweiterung eingebunden.
- Direkte C++-Builds erkennen mehrere `main()`-Einstiegspunkte und lassen das gewünschte Programm auswählen; andere Einstiegspunktdateien werden ausgeschlossen.
- Direkte C++-Builds können den ausgewählten C++-Compiler verwenden; Programme mit mehreren ausführbaren Targets werden für CMake empfohlen.
- IDE-Einstellungen einschließlich Generator, Compiler, Toolchain, Build-Verzeichnis und Programmeinstieg werden je Projekt gespeichert.

## 1.13.1
- Gesprächsgedächtnis: wichtige Projektanforderungen und Projektstände werden bereits während der laufenden Unterhaltung chatlokal festgehalten.
- Globaler Transfer: passende ältere Chat-Erinnerungen werden nach erfolgreicher globaler Speicherung auch ohne VORLÄUFIG/OFFEN-Kennzeichnung bereinigt.
- Bestehende Trennung zwischen Chat-Gedächtnis und globalem Gedächtnis bleibt erhalten.

## 1.13.0 - Globale Suche - Gedächnis neu strukturiert- Projektmanager verbessert

- Globale Suche über aktive und archivierte Chats mit Sprung zur Fundstelle.
- Chatbezogenes, manuell verwaltbares Langzeitgedächtnis mit Hinzufügen, Bearbeiten und Löschen.
- Projektmanager: Unified-Diff zwischen gespeichertem Dateiinhalt und ungespeichertem Editorstand.
- Die Schaltflächen „Chats exportieren“ und „Chats importieren“ aus der linken Seitenleiste entfernt.
- Import und Export bleiben vollständig über **Datei → Chats importieren / Chats exportieren** erreichbar.
- Hilfe und README an die Menüführung angepasst.
- Das globale Gedächtnis wird bei jeder Anfrage vollständig lokal durchsucht, statt ausschließlich die 30 zuletzt gespeicherten Einträge zu verwenden.
- LunaGPT wählt höchstens 30 thematisch passende Einträge anhand von Begriffen aus Anfrage und Projektkontext aus.
- Gibt es weniger als 30 passende Einträge, werden nur diese verwendet; ohne passende Treffer wird kein Gedächtniskontext angefügt.
- Die Auswahl erfolgt lokal in Python/SQLite, ohne zusätzliche KI-Anfrage.
# Automatisches Gesprächsgedächtnis
- Gesprächsgedächtnis speichert wichtige Entscheidungen, Projektstände, technische Lösungen und dauerhafte Vorlieben automatisch und separat pro Chat.
- Ähnliche Erinnerungen werden aktualisiert, statt doppelt angelegt zu werden.
- Beim Senden werden passende Erinnerungen aus dem aktuellen Chat lokal ausgewählt und als Kontext ergänzt.
- Erinnerungen bleiben über Neustarts hinweg in SQLite erhalten und können im Verwaltungsfenster angesehen, bearbeitet oder gelöscht werden.
- Zugangsdaten, Passwörter, API-Schlüssel und sensible persönliche/medizinische Angaben sind von der Speicherung ausgeschlossen.
- Die bestehende manuelle Verwaltung bleibt verfügbar.
# Gemeinsames Langzeitgedächtnis und Chat-Gedächtnis
- Globales Gedächtnis bleibt chatübergreifend erhalten und wird automatisch nach langfristig wichtigen Projektentscheidungen, Lösungen und stabilen Arbeitsweisen durchsucht.
- Das separate Chat-Gedächtnis speichert automatisch wichtige Informationen des aktuellen Gesprächs und ruft passende Erinnerungen bei späteren Nachrichten wieder ab.
- Beim endgültigen Löschen eines Chats werden dessen Nachrichten und Chat-Erinnerungen gemeinsam gelöscht.
- Globale Gedächtniseinträge bleiben beim Löschen eines Chats ausdrücklich erhalten.
- Globale Einträge speichern zusätzlich den ursprünglichen Chat-Titel bzw. Projektbezug als Herkunftshinweis; dieser Hinweis bleibt auch nach dem Löschen des Chats bestehen.
- Das globale Gedächtnis zeigt den Herkunftshinweis an. Bestehende Datenbanken werden automatisch und ohne Verlust migriert.
- Beide Gedächtnisebenen bleiben getrennt verwaltbar.
# Verbindliche und vorläufige Erinnerungen klar trennen
- Globales Gedächtnis speichert nur noch ausdrücklich bestätigte/endgültige Projektentscheidungen, nachweislich funktionierende technische Lösungen und stabile dauerhafte Präferenzen.
- Vorläufige Ideen, Vorschläge, Experimente und offene Entscheidungen sind ausdrücklich von der globalen Speicherung ausgeschlossen.
- Für den weiteren Gesprächsverlauf relevante offene Überlegungen können im Gesprächsgedächtnis mit „VORLÄUFIG/OFFEN“ gekennzeichnet werden.
- Erst nach ausdrücklicher Bestätigung wird eine vorläufige Idee als endgültige globale Projektentscheidung übernommen.
# Korrektur Chat-Ansicht
- Separater Seitenleisten-Button „Neue Chats anzeigen“ ergänzt.
- Aktive Chats lassen sich nach dem Anzeigen archivierter Chats sofort wieder einblenden, ohne LunaGPT neu zu starten.
- Beide Chatlisten-Schaltflächen sind in Deutsch und Englisch übersetzt.
# Tool-Menü vollständig übersetzt
- Der Menüeintrag „Bild erzeugen“ wird bei englischer App-Sprache als „Generate image“ angezeigt.
- Die deutsche Beschriftung bleibt bei deutscher App-Sprache unverändert.
# Sprach- und Dialogkorrekturen
- Deutsch/Englisch-Übersetzungen für zusätzliche Gedächtnis-, Such-, Sicherungs- und Dialogtexte ergänzt.
- Ja/Nein-, Speichern/Öffnen- und Abbrechen-Schaltflächen folgen der eingestellten App-Sprache.
- Datei- und Ordnerauswahl verwenden nicht-native Qt-Dialoge mit lokalisierten Aktionsschaltflächen.
- Die temporäre Suchdiagnose und ihre Protokollierung bleiben vollständig entfernt.
- Abhängigkeiten zum erstellen von Projekt Datein hinzugefügt.

## 1.12.9

- Chat-Arbeitsbereiche werden pro Chat eindeutig verwaltet; beim Start wird der zuletzt aktive Chat wiederhergestellt.
- Projektordner-Auswahl wird chatbezogen gespeichert, sodass Chats getrennt an unterschiedlichen Projekten arbeiten können. Beim Chatwechsel werden Projektfreigaben aus Sicherheitsgründen zurückgesetzt.
- Neue Funktion `create_project_zip`: ZIP-Dateien können direkt aus dem ausgewählten Projektordner erstellt und anschließend geprüft werden; Chat-Arbeitsbereich und Projektordner bleiben getrennt.

## 1.12.8 – Erweiterung des globalen Gedächtnisses

- Automatischer Aufbau des globalen Gedächtnisses ergänzt: LunaGPT kann wichtige, langfristig nützliche Projektentscheidungen, technische Lösungen und Arbeitspräferenzen selbstständig im lokalen Gedächtnis von LunaGPT speichern.
- Automatische Speicherung ist standardmäßig aktiviert und kann in den Einstellungen jederzeit ausgeschaltet werden.
- Duplikate werden vor dem Speichern erkannt; flüchtige Unterhaltung, Zugangsdaten und sensible persönliche Angaben sollen nicht gespeichert werden.
- Gespeicherte Einträge werden bei späteren Anfragen als zusätzlicher Kontext berücksichtigt.
- Projektmanager: Qt-ExtraSelection wird über `QTextEdit.ExtraSelection` erzeugt (korrekter Qt-6-Typ für `QPlainTextEdit`).
- Projektmanager: Fehler beim Erzeugen des Fensters werden nun mit konkreter Fehlermeldung angezeigt und im Terminal protokolliert.
- Fehler beim Öffnen des Projektmanagers behoben: Qt-6-Property für die Hervorhebung der aktuellen Editorzeile korrekt referenziert.
- Versionsangaben aktualisiert.

## 1.12.6 - 1.12.7

- Projektmanager-Editor: Zeilennummern und Hervorhebung der aktuellen Zeile ergänzt.
- Python- und JSON-Syntaxhervorhebung ergänzt.
- Suchen, Weitersuchen, Ersetzen und Alle ersetzen integriert.
- Ungespeicherte Änderungen werden am Dateipfad markiert.
- Externe Dateiänderungen werden erkannt; bei lokalen ungespeicherten Änderungen erfolgt eine Rückfrage vor dem Neuladen.
- Bildvorschau für gängige Bildformate ergänzt; Konfigurationsdateien bleiben direkt im Texteditor bearbeitbar.
- Versionsangaben und README aktualisiert.

## 1.12.5 - Projektmanager: eigenes zweisprachiges Rechtsklick-Menü im Datei-Editor ergänzt.\n- Kontextmenü bietet Rückgängig, Wiederholen, Ausschneiden, Kopieren, Einfügen, Löschen und Alles auswählen; nicht verfügbare Aktionen werden deaktiviert.\n- Versionsangaben und Dokumentation aktualisiert.\n\n## 1.12.5

- Englische MBROLA-Stimme als Laufzeitabhängigkeit ergänzt (`mbrola-en1`); deutsche Stimme `mbrola-de4` bleibt enthalten.
- README und manuelle Installationsbefehle für beide MBROLA-Stimmen aktualisiert.
- Versionsangaben auf 1.12.5 aktualisiert.

## 1.12.4

- Letzte deutsche Beschriftung im englischen Projektmanager korrigiert: „Projektordner“ wird als „Project folder“ angezeigt.
- Versionsangaben, README und Debian-Paketmetadaten auf 1.12.4 aktualisiert.

## 1.12.3

- Die LunaGPT-Benutzeroberfläche unterstützt jetzt Deutsch und Englisch mit dauerhaft gespeicherter Sprachauswahl in den Einstellungen. Der Wechsel aktualisiert Fenster, Menüs, Dialoge, Hilfe, Status- und Fehlermeldungen und erhält den geöffneten Chat samt Entwurf und Anhängen.
- Programmier- und Allgemeinmodus behalten ihre internen Moduskennungen unabhängig von der sichtbaren Sprache; die Spracheingabe nutzt passend zur UI Deutsch oder Englisch.
- Vollständige App-Zweisprachigkeit als ausführbarer Programmierauftrag präzisiert: LunaGPT soll die Übersetzungsarbeit tatsächlich über Projektwerkzeuge durchführen, statt bei Analyse, Plan oder Sprachwahl stehenzubleiben.
- Der Auftrag wird auch über kurze Folgeanweisungen wie „mach weiter“ oder „nächster Schritt“ aus dem Chatverlauf fortgesetzt. Bereits erledigte Änderungen bleiben erhalten und werden nicht eigenmächtig zurückgerollt.
- Gilt in Chat- und Programmiermodus; umfasst Menüs, Dialoge, Einstellungen, Kontextmenüs, Hilfe und Laufzeitmeldungen.
- Projekt-Schreib- und Build-Freigaben berücksichtigen jetzt ausdrücklich die Fortsetzung eines noch offenen Auftrags, ohne die bestehenden Berechtigungen zu umgehen.
- Versionsnummer auf 1.12.3 erhöht.

## 1.12.2

- Programmiermodus präzisiert: Ein ausdrücklich erteilter Auftrag zur vollständigen Zweisprachigkeit (z. B. Deutsch/Englisch) gilt selbst als Umsetzungsfreigabe. LunaGPT soll intern planen und die betroffenen Projektdateien tatsächlich bearbeiten, statt nur einen Plan vorzulegen und auf eine zweite Zustimmung zu warten.
- Sprachumstellungen müssen systematisch alle UI-Bereiche berücksichtigen: Menüs, Dialoge, Einstellungen, Kontextmenüs, Hilfetexte und Meldungen; vorhandene Funktionen und Sicherheitsfreigaben bleiben erhalten.
- Werkzeugschleife für umfangreiche, ausdrücklich beauftragte Projektarbeiten von 30 auf 80 Schritte erweitert.
- Bestehende Projekt- und Sicherheitsfreigaben sowie der übrige Arbeitsmodus bleiben unverändert.

## 1.12.1

- Hauptfenster beim ersten Start um etwa 2 cm in der Höhe vergrößert.
- Zuletzt verwendete Fenstergeometrie wird beim Beenden gespeichert und beim nächsten Start wiederhergestellt.

## 1.12.0

- Fragen nach dem ersten Wort verwenden jetzt gezielt die chronologisch älteste Nutzernachricht des geöffneten Chats statt einer nach Relevanz sortierten Trefferliste.
- Ergebnis wird anhand der Nachrichten-ID bestimmt; dadurch kann die erste Nutzernachricht nicht durch das Trefferlimit herausfallen.

## 1.11.9

- Verlaufssuche korrigiert: Suchbegriffe werden mit dem Regex `\\w` korrekt aus normalen Wörtern extrahiert.
- Dadurch kann LunaGPT bei ausdrücklicher Bitte ältere Chatstellen zuverlässig nach konkreten Begriffen durchsuchen.

## 1.11.8

- Verlaufssuche auf ausdrücklichen Wunsch ergänzt: LunaGPT durchsucht lokal alle Nachrichten des aktuell geöffneten Chats und übermittelt nur passende Fundstellen an die KI.
- Normale Anfragen verwenden weiterhin nur den bisherigen aktuellen Nachrichtenkontext.

## 1.11.7

- Neues Werkzeug `patch_project_file` für gezielte Textänderungen an vorhandenen Projektdateien ergänzt.
- Exakte Trefferprüfung verhindert Änderungen bei fehlendem oder mehrdeutigem Kontext.
- Vor jeder Änderung wird eine Sicherung erstellt und vollständig verifiziert.
- Python-Patches werden vor dem Schreiben auf Syntaxfehler geprüft.
- Atomisches Speichern, Nachkontrolle des Datei-Inhalts und Erhalt der Dateiberechtigungen.
- LunaGPT bevorzugt bei kleinen Änderungen an großen Dateien jetzt punktuelle Patches statt vollständiges Überschreiben.
- Schreibfreigabe und Projektpfad-Sicherheitsprüfungen bleiben verbindlich.

## 1.11.6

- `mbrola` und `mbrola-de4` als verbindliche Debian-Abhängigkeiten ergänzt.
- MBROLA `de4` in der README als vorgesehene deutsche Sprachausgabe dokumentiert.
- eSpeak-NG bleibt als technische Schnittstelle zur Ansteuerung der MBROLA-Stimme enthalten.
- ZIP- und DEB-Versionsangaben auf 1.11.6 aktualisiert.

## 1.11.5

- Vorbereitende MBROLA-Dokumentation ergänzt; die Pakete waren zunächst nur empfohlen.

## 1.11.4
- Build-Werkzeuge akzeptieren freigegebene Buildskripte jetzt auch in sicheren Unterordnern des ausgewählten Projektordners (z. B. `gluecksrad/build_release.sh`). Das Skript läuft im eigenen Unterordner; absolute Pfade, `..` und Symlink-Ausbrüche bleiben gesperrt.

- Hilfe-Schaltfläche aus der linken Seitenleiste in die obere Leiste verschoben: direkt links neben der Versionsanzeige.
- Integrierte Schritt-für-Schritt-Anleitung korrigiert: neuer Hilfe-Aufruf oben rechts beschrieben.
- Neues Kapitel erklärt die separate Build-Ausführungsfreigabe, erforderliche Lese-/Schreibrechte, ausdrückliche Build-Aufträge, unterstützte Skripte und Sicherheitsgrenzen.
- README, Paketversion und Release-Dateinamen auf 1.11.4 aktualisiert.
- Build-Ausführungsfunktion aus 1.11.3 unverändert beibehalten.

## 1.11.3

- Versionsnummer auf 1.11.3 erhöht.
- Build-Ausführungsfreigabe und lokale Projekt-Buildfunktion aus 1.11.2 beibehalten.

### Korrektur zu 1.11.2 – Paketierungsfunktion

- Regression behoben: Die zusätzliche build_release.sh-Pflicht und das dafür eingeführte build_project_release-Werkzeug wurden entfernt.
- Der bisherige Projekt-/Release-Arbeitsablauf aus 1.11.1 bleibt erhalten; vorhandene Werkzeuge zum Erstellen, Schreiben, Prüfen und Packen von Projektdateien stehen wieder wie zuvor zur Verfügung.
- Versionsnummer bleibt unverändert bei 1.11.2.

- Lokale Build-Ausführung für den ausdrücklich ausgewählten Projektordner ergänzt.
- Neue separate Freigabe „KI darf Build-Befehle ausführen“; sie setzt aktivierte Lese- und Schreibfreigabe voraus und wird beim Wechsel des Projektordners zurückgesetzt.
- `run_project_command` führt begrenzte Prüf- und Build-Befehle direkt im ausgewählten Projektordner aus: freigegebene Buildskripte, Python-Syntaxprüfung, dpkg-deb sowie ZIP-Prüfungen.
- Buildskripte erhalten ein Zeitlimit, Ausgaben werden begrenzt; Shell-Verkettungen, Umleitungen, `sudo`, absolute Pfade und Zugriffe außerhalb des Projekts sind gesperrt.
- Keine Build-Ausführung ohne gesonderte Freigabe und konkreten Auftrag in der aktuellen Nachricht.
- Versionsnummer bleibt unverändert.

## 1.11.1\n\n- Neue Schaltfläche „Hilfe & Anleitung“ in der linken Seitenleiste.\n- Ausführliche deutschsprachige Schritt-für-Schritt-Anleitung zu Chatbedienung, Anhängen, Arbeitsbereich, Projektordner-Auswahl, Lese-/Schreibfreigaben, Projektanalyse, Änderungsplan und Sicherungsverwaltung.\n- Anleitung direkt in einem scrollbaren Dialog mit Hinweisen zu sicherem Arbeiten und Fehlerbehebung.\n\n## 1.11.0

- Versionsnummer in `lunagpt/version.py` zentralisiert; Bildgenerator-Header und Debian-Build lesen dieselbe Versionsquelle.
- Spracheingabe in einen QThread verlegt: Mikrofonaufnahme und Online-Erkennung laufen außerhalb des GUI-Threads; Ergebnisse und Fehlermeldungen werden sicher an die Oberfläche zurückgegeben.
- Installationsanleitung für DEB und ZIP überarbeitet und Python-Kernabhängigkeiten, Systempakete sowie optionale Spracheingabe klar getrennt.
- `build_deb.sh` ermittelt die Paketversion automatisch aus der zentralen Versionsdatei.

## 1.10.9
- Projekt-Arbeitsablauf erweitert: lesende Projektanalyse mit Dateitypen, wichtigen Projektdateien und Python-Einstiegspunkten.
- Neue Python-Syntaxprüfung über AST; Projektcode wird dabei nicht ausgeführt und keine Datei verändert.
- Arbeitsmodus-Anweisungen ergänzt: Analyse, Änderungsplan, ausdrückliche Freigabe, Umsetzung und anschließende Prüfung.
- Größere Projektänderungen sollen vor dem Schreiben mit betroffenen Dateien, Zweck und Risiken geplant werden.

## 1.10.8
- Sicherungsverwaltung optisch überarbeitet: breitere Liste und größere, mehrzeilige Sicherungseinträge.
- Zeitstempel werden als Datum und Uhrzeit lesbar formatiert.
- Datei und Größe stehen getrennt und übersichtlich im Listeneintrag.
- Detailkopf nutzt klar getrennte Angaben; Vergleichsergebnis wird deutlich als identisch oder abweichend gekennzeichnet.
- Zeilenumbrüche in Sicherungsdetails werden korrekt dargestellt.

## 1.10.7
- Neue grafische Sicherungsverwaltung direkt in der Seitenleiste.
- Sicherungen des ausgewählten Projekts können angezeigt und ihr Inhalt eingesehen werden.
- Direkter Vergleich einer Sicherung mit dem aktuellen Original inklusive Unterschiede.
- Wiederherstellung per Schaltfläche mit ausdrücklicher Sicherheitsabfrage.
- Vor jeder Wiederherstellung wird der aktuelle Dateistand zusätzlich gesichert und die Sicherung auf Integrität geprüft.
- Backup-Ordner bleibt für gewöhnliche KI-Dateioperationen geschützt.

## 1.10.6

- Eigene, geschützte Backup-Verwaltung für den KI-Projektzugriff ergänzt.
- Sicherungen können gezielt aufgelistet, gelesen und mit dem aktuellen Original verglichen werden.
- Ausdrücklich angeforderte Wiederherstellung erstellt zuerst eine zusätzliche, verifizierte Sicherung des aktuellen Stands.
- Der interne Sicherungsordner bleibt für normale Dateioperationen weiterhin gesperrt.

## 1.10.5
- Korrigiert: Worker-Signal `done` übergibt jetzt Antwort und ursprüngliche Chat-ID mit passender Qt-Signatur.
- Behebt den Laufzeitfehler „done(QString) only accepts 1 argument(s), 2 given“.

# Changelog

## 1.12.4

- Letzte verbliebene deutsche Beschriftung im englischen Projektmanager korrigiert: „Projektordner“ wird als „Project folder“ angezeigt.
- Zweisprachige Oberfläche Deutsch/Englisch weiter vervollständigt; Paket- und Versionsmetadaten aktualisiert.


## 1.10.4
- Sichere, exklusiv erzeugte temporäre Dateien für Projektänderungen und Editor-Speicherungen.
- Backup-Kopien vor dem Überschreiben werden auf Dateiintegrität geprüft.
- Zugriff auf den internen Backup-Ordner wird auch nach Pfadauflösung/Symlink-Prüfung blockiert.
- Chat-Antworten werden stets dem ursprünglichen Chat zugeordnet, auch nach einem Chatwechsel.
- SQLite-Verbindungen werden auch bei Fehlern zuverlässig geschlossen und Transaktionen zurückgerollt.

## 1.10.3
- Startfehler behoben: `QDir` wird korrekt aus `PySide6.QtCore` statt `PySide6.QtWidgets` importiert.
- Lokaler Projektmanager mit Dateibaum und Texteditor für einen ausdrücklich ausgewählten Projektordner.
- LunaGPT kann freigegebene Projektdateien auflisten und lesen; der Zugriff ist standardmäßig deaktiviert.
- Optionaler Schreibzugriff für die KI mit separater Freigabe und automatischen Sicherungskopien vor dem Überschreiben.
- Projektdateien können im integrierten Editor bearbeitet und mit vorheriger Bestätigung gespeichert werden.
- Pfadprüfung verhindert Zugriffe über absolute Pfade, `..` und Symlinks außerhalb des ausgewählten Projektordners.
- Interne Sicherungen liegen im Projektordner unter `.lunagpt-backups/`.

## 1.10.2
- Speicherort für KI-erstellte Dateien in der Seitenleiste sichtbar gemacht.
- Arbeitsbereich kann direkt im Dateimanager geöffnet und über „Speicherort ändern …“ frei gewählt werden.
- Alle Dateiwerkzeuge verwenden den gewählten Arbeitsbereich; Dateiergebnisse liefern absolute Pfade zurück.
- LunaGPT soll nach jeder Dateierstellung den vollständigen Speicherpfad in der Chatantwort nennen.
- Standard-Arbeitsbereich bleibt `~/Documents/LunaGPT-Arbeitsbereich/`; bestehende Chat-Unterordner bleiben erhalten.


## 1.10.1
- Chat-Ansicht scrollt nach dem Laden einer Unterhaltung und nach Lunas Antwort zuverlässiger bis zum Ende.
- Mehrere kurze Scroll-Nachläufe fangen verzögert berechnete Qt-Dokumenthöhen ab.
- Funktionen aus 1.10.0 bleiben erhalten.

## 1.10.0
- `QImage` wird explizit aus `PySide6.QtGui` importiert.
- AI-Horde-Bildantworten werden validiert und als temporäres PNG für Vorschau und manuelles Speichern bereitgestellt.
- Keine lokale Bildgenerierung und kein kostenpflichtiger Fallback.

## 1.9.9
- AI-Horde-Bildantworten werden sowohl als Base64-WebP als auch über Ergebnis-URLs verarbeitet.
- Ergebnisbilder werden validiert, dekodiert und temporär als PNG abgelegt.
- Robustere HTTP-Fehlerdiagnose.

## 1.9.8
- Ungültiger Seed `-1` und fest codierter Modellname entfernt.
- AI Horde kann ein verfügbares Modell auswählen.
- Die sichtbare Auswahl 621 × 621 wird API-konform als 576 × 576 angefordert.

## 1.9.7
- Hinweise auf lokale/offline Bildgenerierung entfernt.
- AI Horde ist der einzige Bildgenerierungsdienst; kein kostenpflichtiger Fallback.
- Bilder werden nur temporär zur Vorschau gehalten und nicht automatisch dauerhaft gespeichert.
- Deutsches Kontextmenü im Bild-Prompt ergänzt.

## 1.9.6
- Bildgenerierung auf die kostenlose, anonyme AI-Horde-Schnittstelle umgestellt.
- Bildgrößen 256 × 256, 512 × 512 und 621 × 621; 768 × 768 entfernt.
- Bilder werden nicht automatisch dauerhaft gespeichert.

## 1.9.3
- Robuster AI-Horde-Anfrage-/Antwortablauf wiederhergestellt.
- Keine lokale Bildgenerierung und kein kostenpflichtiger Fallback.

## 1.9.0
- Verstrichene Generierungszeit wird während und nach der Bildgenerierung angezeigt.
- Die gewählte Auflösung wird an den Generator übergeben.

## 1.8.9
- Fortschrittsanzeige, Bildvorschau und „Bild speichern unter …“ ergänzt.
- Bildgenerierung bleibt optional.

## 1.8.8
- Release-Prüfung akzeptiert DEB-Ausgaben im Projektstamm und in `dist/`.
- Release-Ordner enthält nach erfolgreicher Prüfung nur die aktuellen Release-Dateien.

## 1.8.7
- Version und Architektur des frisch gebauten DEB werden getrennt geprüft.

## 1.8.6
- Begrenzte Build- und Prüfwerkzeuge für ausdrückliche Datei-Aufträge ergänzt.

## 1.8.4
- ZIP- und Debian-Paketierung für saubere Release-Ausgaben verbessert.
- Build-Pakete werden mit `dpkg-deb --build --root-owner-group` erstellt.

## 1.8.2
- ZIP-Extraktion stellt gespeicherte Unix-Dateirechte wieder her.
- Release-Prüfung entpackt ZIP-Dateien mit `unzip`.

## 1.8.1
- POSIX-Dateirechte werden beim Erstellen des Quellarchivs explizit gespeichert.
- Release-Prüfung bricht bei fehlenden Ausführungsrechten klar ab.

## 1.7.3
- Build-Werkzeug unterstützt `build_deb.sh` in Projekt-Unterordnern.
- Löschen eines Chats aktualisiert Chatliste und Unterhaltung sofort.

## 1.7.1
- Begrenzte Build- und Testbefehle innerhalb des Arbeitsbereichs ergänzt.
- Anzeige „🐭 Luna überlegt“ während einer KI-Anfrage ergänzt.
- Normales Senden erstellt weiterhin keine Dateien automatisch.

## 1.6.10
- Dateiwerkzeuge können angehängte Originaldateien unverändert in den Arbeitsbereich kopieren.
- ZIP- und DEB-Archive werden mit Pfad-, Mengen- und Größenprüfungen extrahiert.
- Datenbank-Fix und Streaming-Responses-API bleiben erhalten.

## 1.16.1 – Groq als KI-Anbieter ergänzt
- Groq über die OpenAI-kompatible API als eigenständigen KI-Anbieter mit separatem API-Schlüssel und Modellwahl integriert.
- Verfügbare Modelle können über Groqs API geladen oder bei Bedarf manuell ausgewählt werden.
- Groq unterstützt Chat sowie – abhängig von den Fähigkeiten des gewählten Modells – LunaGPT-AgentTools für Programmier-, Datei-, Dokumenten- und Browseraufgaben.
- Separate Groq-Diagnoseausgabe und Verwendung des zentralen Programmiermodus-Timeouts ergänzt.
