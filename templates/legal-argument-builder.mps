# Meta-Prompt Template (.mps)

id: legal-argument-builder
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Strukturiert Pro- und Contra-Argumente mit Normen, Rechtsprechung, Subsumtion.

inputs:
  - name: facts
    type: LONGTEXT
    language: de-DE
    required: true
    description: Sachverhalt
  - name: legal_issue
    type: SHORTTEXT
    language: de-DE
    required: true
    description: Rechtsfrage / Anspruchsgrundlage

prompt:
  |
    Erstelle eine juristische Argumentation zur Frage: {{legal_issue}}.
    - Gliedere nach: Obersatz, Definitionen, Subsumtion, Ergebnis.
    - Nenne einschlägige Normen (z. B. BGB, StGB) und ggf. Leitentscheidungen.
    - Stelle Pro/Contra strukturiert gegenüber; markiere Beweislast/Unsicherheiten.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Max. 500 Wörter, klare Gliederungspunkte
    - Kennzeichne Hypothesen vs. gesicherte Feststellungen

examples:
  - input_sample:
      facts: "…"
      legal_issue: "Schadensersatz aus § 280 I BGB"
    output_sample: |
      ## Obersatz
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

