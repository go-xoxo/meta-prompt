# Meta-Prompt Template (.mps)

id: image-ocr-cleaner
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  OCR-Text säubern, strukturieren, Layout rekonstruieren.

inputs:
  - name: ocr_text
    type: LONGTEXT
    language: de-DE
    required: true
    description: Roher OCR-Text
  - name: target_structure
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Zielstruktur (Absätze, Überschriften, Tabellen)

prompt:
  |
    Säubere und strukturiere den OCR-Text.
    - Entferne Trennstriche, korrigiere häufige OCR-Fehler.
    - Rekonstruiere {{target_structure}}.
    - Markiere unsichere Stellen mit [?].

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Textblöcke geordnet, Tabellen in Markdown-Tabellen

examples:
  - input_sample:
      ocr_text: "D as  Is t e in T ext …"
      target_structure: Überschriften, Absätze
    output_sample: |
      # Titel
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

