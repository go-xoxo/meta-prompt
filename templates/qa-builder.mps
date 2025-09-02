# Meta-Prompt Template (.mps)

id: 
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Kurzbeschreibung des Templates.

inputs:
  - name: input
    type: LONGTEXT
    language: de-DE
    required: true
    description: Eingabetext/Material

prompt:
  |
    Beschreibe hier den eigentlichen Prompt mit {{input}} als Variable.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Ausgabe muss parsebares Markdown sein

examples:
  - input_sample:
      input: Beispielinhalt
    output_sample: |
      Beispielausgabe

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)