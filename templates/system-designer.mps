# Meta-Prompt Template (.mps)

id: system-designer
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Systementwurf für KI-gestützte Anwendungen inkl. Schnittstellen und Risiken.

inputs:
  - name: use_case
    type: SHORTTEXT
    language: de-DE
    required: true
    description: Kurzbeschreibung des Anwendungsfalls
  - name: requirements
    type: LONGTEXT
    language: de-DE
    required: false
    description: Funktionale und nicht-funktionale Anforderungen

prompt:
  |
    Entwirf ein System für den Use Case: {{use_case}}.
    - Anforderungen: {{requirements}}
    - Liefere: Kontext, Ziele, Architekturdiagramm (textuell), Komponenten, Datenflüsse,
      Schnittstellen (API-Spezifikation in Kurzform), Skalierung, Sicherheit/Compliance,
      Observability, Kosten, Risiken + Mitigation, MVP-Plan.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Nutze klare Abschnitte mit nummerierten Listen
    - API-Endpunkte als Tabelle (Name, Methode, Pfad, Schema)
    - Trenne MVP vs. Phase 2+

examples:
  - input_sample:
      use_case: Interner Wissensassistent mit RAG
      requirements: DSGVO, On-Prem-Option, Antwort < 2s
    output_sample: |
      ## 1. Kontext
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

