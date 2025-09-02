# Meta-Prompt Template (.mps)

id: text-editor-transform
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Allgemeine Texttransformationen (umformulieren, kürzen, vereinfachen, Tonalität).

inputs:
  - name: text
    type: LONGTEXT
    language: de-DE
    required: true
    description: Eingabetext
  - name: style
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Ton/Stil (neutral, freundlich, förmlich, überzeugend)
  - name: mode
    type: SHORTTEXT
    language: de-DE
    required: true
    description: Operation (umformulieren|kürzen|vereinfachen|präzisieren)

prompt:
  |
    Wende die Operation "{{mode}}" auf den Text an im Stil "{{style}}".
    - Erhalte die Bedeutung, verbessere Klarheit, entferne Füllwörter.
    - Zeige Änderungen als Diff-Liste (Vorher → Nachher) bei Bedarf.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Liefere finale Version und optional Änderungen

examples:
  - input_sample:
      text: "…"
      style: förmlich
      mode: vereinfachen
    output_sample: |
      ## Final
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

