# Meta-Prompt Template (.mps)

id: evaluator
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Bewertet LLM-Antworten entlang Kriterien inkl. Rubrik und Belegen.

inputs:
  - name: task
    type: SHORTTEXT
    language: de-DE
    required: true
    description: Aufgabe oder Prompt, der bewertet wird
  - name: response
    type: LONGTEXT
    language: de-DE
    required: true
    description: Zu bewertende Ausgabe
  - name: criteria
    type: LONGTEXT
    language: de-DE
    required: false
    description: Bewertungskriterien (z. B. Korrektheit, Tiefe, Stil)

prompt:
  |
    Bewerte die Antwort zu "{{task}}" anhand der Kriterien: {{criteria}}.
    - Erzeuge eine Rubrik (0–5) je Kriterium mit Begründung.
    - Gib Gesamtscore, Stärken, Schwächen, konkrete Verbesserungen.
    - Zitiere Textstellen (Zeilen/Abschnitte) als Belege.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Tabelle: Kriterium | Score | Begründung | Belege
    - Max. 300 Wörter in Freitextteilen

examples:
  - input_sample:
      task: Erkläre RAG
      response: |
        Retrieval-Augmented Generation …
      criteria: Korrektheit, Vollständigkeit, Klarheit
    output_sample: |
      | Kriterium | Score | … |
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

