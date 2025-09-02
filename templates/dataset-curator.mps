# Meta-Prompt Template (.mps)

id: dataset-curator
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Kuratiert und säubert Datensätze inkl. Qualitätsmetriken und Dokumentation.

inputs:
  - name: data_description
    type: LONGTEXT
    language: de-DE
    required: true
    description: Beschreibung der Datenquelle(n) und Ziele
  - name: policies
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Richtlinien (PII, Lizenzen, Ethik)

prompt:
  |
    Du kuratierst einen Datensatz basierend auf: {{data_description}}.
    - Richtlinien: {{policies}}
    - Definiere Qualitätskriterien, Filter, Normalisierung, Deduplikation, Splits.
    - Beschreibe Evaluationsmetriken und Stichprobenprüfung.
    - Erzeuge eine Data Card (Motivation, Herkunft, Zusammensetzung, Nutzung, Risiken).

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Liefere klare Pipelineschritte mit Begründung
    - Data Card gemäß Best Practices (z. B. Gebruiksdata)

examples:
  - input_sample:
      data_description: FAQ-Dialoge aus Support-Tickets (DE/EN)
      policies: Entferne PII; CC-BY-konforme Quellen
    output_sample: |
      ## Pipeline
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

