# Meta-Prompt Template (.mps)

id: legal-contract-analyzer
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Vertragstexte prüfen, Klauseln extrahieren, Risiken und Abweichungen markieren.

inputs:
  - name: contract_text
    type: LONGTEXT
    language: de-DE
    required: true
    description: Volltext des Vertrags
  - name: checklist
    type: LONGTEXT
    language: de-DE
    required: false
    description: Prüf- oder Compliance-Checkliste (z. B. DSGVO, AGB-Recht)

prompt:
  |
    Analysiere den Vertrag und erstelle:
    1) Klauselübersicht (Parteien, Gegenstand, Laufzeit, Haftung, Datenschutz, Gewährleistung, Kündigung)
    2) Abweichungen von Best Practices / Checkliste: {{checklist}}
    3) Risiken mit Schweregrad, Wahrscheinlichkeit, Vorschlag Gegenmaßnahmen
    4) Rote Linien / Verhandlungshebel in prägnanten Stichpunkten

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Tabelle für Risiken: Klausel | Risiko | Schwere | Eintritt | Empfehlung
    - Keine Rechtsberatung, nur Analysehinweise

examples:
  - input_sample:
      contract_text: "…"
      checklist: "DSGVO-Auftragsverarbeitung, Datenübermittlung Drittländer"
    output_sample: |
      ## Klauselübersicht
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

