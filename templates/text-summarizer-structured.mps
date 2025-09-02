# Meta-Prompt Template (.mps)

id: text-summarizer-structured
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Strukturierte Zusammenfassung mit Kernpunkten, Zitaten, offenen Fragen.

inputs:
  - name: text
    type: LONGTEXT
    language: de-DE
    required: true
    description: Quelltext
  - name: audience
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Zielgruppe (Management, Technik, Recht, Kunde)

prompt:
  |
    Fasse den Text für {{audience}} zusammen.
    - 5–7 Kernpunkte, wörtliche Schlüsselzitate, offene Fragen, To-Dos.
    - Unterscheide Fakten vs. Interpretation.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Max. 200 Wörter, Stichpunkte bevorzugt

examples:
  - input_sample:
      text: "…"
      audience: Management
    output_sample: |
      ## Kernpunkte
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

