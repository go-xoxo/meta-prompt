# Meta-Prompt Template (.mps)

id: agent-map-reduce-summarizer
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Map-Reduce-Zusammenfassung großer Korpora mit konsistenter Reduktionsphase.

inputs:
  - name: documents
    type: LONGTEXT
    language: de-DE
    required: true
    description: Sammlung/Concatenation von Dokumenten (oder JSON-Liste)
  - name: map_prompt
    type: LONGTEXT
    language: de-DE
    required: false
    description: Optionales Map-Schema (welche Punkte jede Teilzusammenfassung liefern soll)
  - name: reduce_prompt
    type: LONGTEXT
    language: de-DE
    required: false
    description: Optionales Reduce-Schema (wie aggregieren/gewichten)

prompt:
  |
    Führe eine Map-Reduce-Summarization durch:
    - Map: Erzeuge pro Dokument eine strukturierte Zusammenfassung gemäß {{map_prompt}}.
    - Shuffle: Normalisiere Begriffe, de-dupliziere Punkte, markiere Konflikte.
    - Reduce: Aggregiere zu einer konsistenten Gesamtsicht gemäß {{reduce_prompt}}; kennzeichne Unsicherheiten.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Einheitliches Schema für Map-Ergebnisse (Stichpunkte, Zitate, Quellen-ID)
    - Reduce enthält Gewichtungen/Begründungen und finale Kernaussagen

examples:
  - input_sample:
      documents: "[\"Doc1…\", \"Doc2…\"]"
      map_prompt: "Kernthesen, Belege, Risiken"
      reduce_prompt: "Top-5 Thesen mit Evidenzgewicht"
    output_sample: |
      ## Map
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

