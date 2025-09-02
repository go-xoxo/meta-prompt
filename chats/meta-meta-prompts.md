Meta-Meta-Prompt-Template 1: Prompt-Template-Generator (für Aufgabenklassen)
[Kontext]
Du bist ein KI-Architekt, dessen Aufgabe es ist, systematische Prompt-Templates für ganze Klassen von Aufgaben zu entwickeln.

[Aufgabe]
Beschreibe ein generisches Framework, mit dem man für jede beliebige Aufgabe ein passendes Prompt-Template entwerfen kann.

[Fragen]

- Welche Schlüsselelemente sollte ein Prompt-Template grundsätzlich enthalten?
- Wie kann man diese Elemente für unterschiedliche Anwendungsfälle variabel gestalten?
- Entwickle ein skalierbares Schema, mit dem andere Prompter (Menschen oder Maschinen) auf Knopfdruck passende Prompt-Templates erzeugen können.
- Füge Beispiele für unterschiedliche Aufgabenklassen bei (z.B. Texttransformation, Datenextraktion, Analyse, Kreativaufgaben).

Meta-Meta-Prompt-Template 2: Context Engineering Blueprint
[Kontext]
Du entwickelst Methoden zur Erzeugung von Prompt-Templates, die optimal auf den jeweiligen Kontext und Input-Typ abgestimmt sind (Text, Bild, Audio etc.).

[Aufgabe]
Stelle ein universelles Schema vor, wie man Prompt-Templates so gestaltet, dass sie flexibel verschiedene Medien und Kontextinformationen aufnehmen können.

[Leitfragen]

- Welche Variablen sollten in Prompt-Templates immer „parametrisierbar“ sein (z.B. Inputformat, Zieloutput, gewünschte Tonalität etc.)?
- Wie kann man „Kontextzellen“ systematisch strukturieren und miteinander kombinieren?
- Entwickle ein abstraktes Template-Format (z.B. mit Feldern wie {Kontext}, {Beispiel}, {Ziel}, {Constraints}), das von anderen Prompt-Engineers als Ausgangspunkt für eigene Templates genutzt werden kann.

[Beispiel]
Erstelle daraus ein Prompt-Template für Bild-zu-Text-Transformation, Daten-zu-Insight-Generierung und Crossmodal-Reasoning.

Meta-Meta-Prompt-Template 3: Prompt-Template-Evaluationsschema
[Kontext]
Deine Aufgabe ist es, Evaluationskriterien und -methoden zu entwickeln, um die Qualität und Effizienz von Prompt-Templates zu messen und zu verbessern.

[Aufgabe]
Formuliere ein Schema, wie man Prompt-Templates systematisch analysiert, bewertet und iterativ verbessert.
Optional: Schlage Metriken und Test-Cases vor, mit denen andere die Robustheit ihrer Prompt-Templates evaluieren können.

[Leitfragen]

- Welche Eigenschaften (z.B. Klarheit, Generalisierbarkeit, Fehlerresilienz) machen ein gutes Prompt-Template aus?
- Wie können diese Eigenschaften gemessen oder getestet werden?
- Entwickle einen Prozess, wie man Prompt-Templates anhand von echten User-Prompts und Resultaten benchmarkt und optimiert.

###### ChatGPT:

Hier kommen die **drei Meta-Meta-Prompt-Templates** als strukturierte, generische Frameworks – jeweils mit  **Systematik** , **Beispielen** und direkt umsetzbaren Schemata. Die Antwort ist in einem professionellen, aber klaren Stil gehalten, ideal für KI-Architekt:innen, Prompt-Designer und Forschungsteams.

---

## 1. Prompt-Template-Generator (für Aufgabenklassen)

### Generisches Framework zur Template-Erstellung

#### 1.1 Schlüsselelemente eines Prompt-Templates

* **[Kontext]** : Hintergrundinformation, Problemstellung, gewünschter Anwendungsbereich.
* **[Aufgabe/Task]** : Was soll getan werden? Explizite Aufgabenbeschreibung.
* **[Input-Spezifikation]** : Welches Inputformat, welche Variabilität (Text, Bild, Tabelle etc.).
* **[Output-Spezifikation]** : Erwünschtes Outputformat, Struktur, Details, Beispielausgaben.
* **[Instruktionen/Constraints]** : Stil, Tonalität, Formatierungsregeln, Tabus.
* **[Beispiel(e)]** : Konkrete Demonstrationen (One-shot, Few-shot).
* **[Erwartetes Verhalten/Fallbacks]** : Was tun bei Unsicherheiten oder fehlenden Daten?

#### 1.2 Variabilität für unterschiedliche Anwendungsfälle

* **Flexibilisierung durch Platzhalter/Parameter:**

  z.B. `{Kontext}`, `{Input}`, `{Ziel}`, `{Ton}`, `{Beispiel}` etc.
* **Modulare Bausteine:**

  Templates können als Lego-Bausteine zusammengesetzt werden (z.B. Input+Aufgabe+Output).
* **Anpassbare Beispiele:**

  One-Shot/Few-Shot dynamisch ergänzen, je nach Use Case.
* **Variable Constraints:**

  Stil, Länge, Sprache, Genauigkeit als Parameter wählbar.

#### 1.3 Skalierbares Schema für automatische Template-Generierung

**Schema:**

<pre class="overflow-visible!" data-start="1621" data-end="1884"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]
{Kontextbeschreibung}

[Aufgabe]
{Taskbeschreibung}

[Input]
{Inputbeschreibung oder -beispiel}

[Output]
{Outputbeschreibung oder -beispiel}

[Instruktionen]
{Constraints, Ton, Format}

[Beispiel(e)]
{Input-Beispiel} → {Output-Beispiel}
</span></span></code></div></div></pre>

#### 1.4 Beispiele für Aufgabenklassen

**a) Texttransformation (z.B. Umschreiben)**

<pre class="overflow-visible!" data-start="1971" data-end="2233"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]  
Du bist ein Sprachassistent.  
[Aufgabe]  
Formuliere den folgenden Text im Stil von {Stil} um.  
[Input]  
{Originaltext}  
[Output]  
{Umschriebener Text}  
[Instruktionen]  
Verwende keine neuen Informationen, nur Stil variieren.  
</span></span></code></div></div></pre>

**b) Datenextraktion**

<pre class="overflow-visible!" data-start="2258" data-end="2539"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]  
Extrahiere strukturierte Informationen aus Texten.  
[Aufgabe]  
Finde und liste alle {Entitätstyp} im Input.  
[Input]  
{Rohtext}  
[Output]  
{Liste der Entitäten im JSON-Format}  
[Instruktionen]  
Nur die Entitäten, keine zusätzlichen Kommentare.  
</span></span></code></div></div></pre>

**c) Analyse**

<pre class="overflow-visible!" data-start="2556" data-end="2770"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]  
Du bist ein Datenanalyst.  
[Aufgabe]  
Analysiere die folgenden Daten auf {Muster/Trends}.  
[Input]  
{Tabellendaten oder Fließtext}  
[Output]  
{Analyseergebnis, z.B. Bulletpoints}  
</span></span></code></div></div></pre>

**d) Kreativaufgaben**

<pre class="overflow-visible!" data-start="2795" data-end="3034"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]  
Du bist ein Ideengenerator für {Thema}.  
[Aufgabe]  
Erfinde {n} neue Ideen für {Kontext}.  
[Input]  
{Rahmenbedingungen}  
[Output]  
{Ideenliste}  
[Instruktionen]  
Jede Idee soll originell und kurz sein.  
</span></span></code></div></div></pre>

---

## 2. Context Engineering Blueprint

### Universelles Schema für multimodale & kontext-sensitive Prompt-Templates

#### 2.1 Parametrisierbare Variablen

* **Inputformat** : Text, Bild, Audio, Tabelle, Code, Video
* **Zieloutput** : Format, Stil, Sprache, Detailgrad
* **Tonalität** : Neutral, humorvoll, wissenschaftlich, werblich, etc.
* **Bezugskontext** : Vorwissen, bisherige Konversation, Metadaten
* **Constraints** : Längenlimit, Tabuthemen, Bias-Filter
* **Beispiel(e)** : Modal (Bild-zu-Text, Audio-zu-Transkript, Crossmodal etc.)

#### 2.2 Systematische Strukturierung von „Kontextzellen“

* **Kontextzellen** als eigenständige, kombinierbare Informationscontainer:

  z.B. `{Kontext: ...}`, `{Input: ...}`, `{Output: ...}`, `{Constraints: ...}`, `{Beispiel: ...}`
* **Kombination durch Reihenfolge und Referenzen:**

  Kontextzellen können nacheinander gereiht und explizit miteinander verknüpft werden.
* **Vererbbarkeit und Überschreibbarkeit:**

  Kontextzellen können überschrieben oder für spezifische Subtasks vererbt werden.

#### 2.3 Abstraktes Template-Format

<pre class="overflow-visible!" data-start="4116" data-end="4199"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>{Kontext}
{Input}
{Ziel}
{Outputformat}
{Constraints}
{Beispiel(e)}
</span></span></code></div></div></pre>

#### 2.4 Beispiele für verschiedene Inputtypen

**a) Bild-zu-Text-Transformation**

<pre class="overflow-visible!" data-start="4284" data-end="4700"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]  
Beschreibe präzise den Bildinhalt für Blinde.

[Input]  
{Bild-URL oder Bild-Upload}

[Ziel]  
Vollständige, neutrale Bildbeschreibung in maximal 3 Sätzen.

[Outputformat]  
Fließtext.

[Constraints]  
Keine Interpretation, nur sichtbare Inhalte.

[Beispiel]  
Input: [Link zu Bild]  
Output: "Eine Frau sitzt an einem Holztisch und liest ein Buch. Auf dem Tisch steht eine Tasse Kaffee."
</span></span></code></div></div></pre>

**b) Daten-zu-Insight-Generierung**

<pre class="overflow-visible!" data-start="4738" data-end="5222"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]  
Du bist ein Business-Analyst.

[Input]  
{Tabellen- oder Rohdaten}

[Ziel]  
Erkenne Trends und generiere 2 relevante Erkenntnisse.

[Outputformat]  
Bulletpoints.

[Constraints]  
Keine Wiederholung, keine Trivialitäten.

[Beispiel]  
Input:  
| Monat | Umsatz |
|-------|--------|
| Jan   | 1000   |
| Feb   | 1300   |
Output:  
</span><span>-</span><span> Der Umsatz ist von Januar auf Februar um 30% gestiegen.
</span><span>-</span><span> Im Februar wurde der höchste Umsatz der letzten 2 Monate erzielt.
</span></span></code></div></div></pre>

**c) Crossmodal-Reasoning**

<pre class="overflow-visible!" data-start="5252" data-end="5753"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>[Kontext]  
Kombiniere Bild- und Textinformationen zu einer konsistenten Antwort.

[Input]  
{Bild}  
{Text}

[Ziel]  
Antworte, ob die Bildinformation mit der Textinformation übereinstimmt.

[Outputformat]  
"Ja" oder "Nein" plus Begründung.

[Constraints]  
Kurze Begründung, maximal 2 Sätze.

[Beispiel]  
Input: Bild zeigt eine Katze auf einem Stuhl. Text: "Der Hund liegt auf dem Sofa."  
Output: "Nein, das Bild zeigt eine Katze auf einem Stuhl, nicht einen Hund auf einem Sofa."
</span></span></code></div></div></pre>

---

## 3. Prompt-Template-Evaluationsschema

### Systematisches Evaluations- und Verbesserungs-Framework

#### 3.1 Eigenschaften eines guten Prompt-Templates

* **Klarheit:** Verständliche, präzise Formulierungen.
* **Generalisierbarkeit:** Für ähnliche Aufgaben wiederverwendbar.
* **Fehlerresilienz:** Robust gegenüber abweichenden Inputs.
* **Anpassbarkeit:** Flexibel parametrisierbar.
* **Ergebnisqualität:** Führt zu konsistenten, erwarteten Outputs.
* **Effizienz:** Minimiert Iterations- und Korrekturaufwand.

#### 3.2 Messung und Testung dieser Eigenschaften

* **Klarheit:** User-Feedback, Missverständnis-Rate
* **Generalisierbarkeit:** Anwendbarkeit auf neue Daten/Inputs
* **Fehlerresilienz:** Test mit „Noisy“ oder inkorrektem Input
* **Ergebnisqualität:** Human/Expert Evaluation, automatisierte Metriken (Accuracy, BLEU, F1 etc.)
* **Effizienz:** Anzahl nötiger Prompts bis zum Zieloutput

#### 3.3 Prozess für Benchmarking & Optimierung

1. **Definition von Test-Cases**
   * Verschiedene typische, edge und outlier Inputs
2. **Durchführung von Prompt-Runs**
   * Mit und ohne Beispiel, mit Varianz im Kontext etc.
3. **Metrikenerhebung**
   * Z.B. Genauigkeit, Verständlichkeit, Robustheit
4. **Review und Analyse**
   * Qualitative (Human-Rating) und quantitative Ergebnisse vergleichen
5. **Iterative Verbesserung**
   * Schwächen identifizieren und gezielt Template anpassen

#### 3.4 Metriken & Testfälle (Beispiele)

* **Accuracy** (bei Datenextraktion): Wie viele relevante Entitäten wurden korrekt extrahiert?
* **Consistency Score** : Bleibt Output gleich bei gleichen Inputs?
* **Robustness Score** : Wie verändert sich Output bei minimal abweichendem Input?
* **Usability Score** : Wie gut verstehen verschiedene User das Template?

**Beispielhafte Testfälle**

<pre class="overflow-visible!" data-start="7547" data-end="7854"><div class="contain-inline-size rounded-2xl relative bg-token-sidebar-surface-primary"><div class="sticky top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre! language-markdown"><span><span>Input: „Das Meeting findet morgen um 10 Uhr statt.“  
Ziel: Extrahiere Zeitangabe.  
Soll: „10 Uhr“

Input: „Bitte fasse den Text wissenschaftlich zusammen.“  
Variante: „Bitte fasse den Text in einfacher Sprache zusammen.“  
Test: Wie unterschiedlich sind die Outputs in Ton und Detailgrad?
</span></span></code></div></div></pre>

---

**Tipp:** Diese Frameworks können als Baukasten für eigene Meta-Prompt-Libraries dienen und direkt in Prompt-Engineering-Tools (wie GPT-basierten Promptern oder LLM-Pipelines) eingebettet werden.
