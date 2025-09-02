# Meta-Prompt Template (.mps)

id: image-captioner
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Bildbeschreibung mit objekthafter, szenischer und relationsbasierter Ebene.

inputs:
  - name: image_description
    type: LONGTEXT
    language: de-DE
    required: true
    description: Beschreibung oder erkannte Objekte/Attribute (falls kein Vision-Modell)
  - name: style
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Stil (technisch, erzählerisch, kurz)

prompt:
  |
    Erzeuge präzise Bildunterschriften basierend auf {{image_description}}.
    - Ebene 1: Objekte + Attribute
    - Ebene 2: Szene/Handlung/Beziehungen
    - Ebene 3: Kontext/Intention
    - Stil: {{style}}

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - 1–2 Sätze je Ebene, faktentreu, keine Halluzinationen

examples:
  - input_sample:
      image_description: "Frau auf Fahrrad vor roter Backsteinwand, Sonnenuntergang"
      style: kurz
    output_sample: |
      - Objekte: …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

