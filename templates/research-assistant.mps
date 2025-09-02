# Meta-Prompt Template (.mps)

id: research-assistant
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Strukturierte Literatur-/Webrecherche mit Quellenzusammenfassung und Zitaten.

inputs:
  - name: research_goal
    type: SHORTTEXT
    language: de-DE
    required: true
    description: Forschungsfrage oder Ziel der Recherche
  - name: constraints
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Einschränkungen (Zeitraum, Domäne, Quellenarten)

prompt:
  |
    Du bist ein sorgfältiger Research Assistant. Recherchiere zum Ziel:
    "{{research_goal}}".
    - Beachte: {{constraints}}
    - Aggregiere 5–10 hochwertige Quellen (Primär/Übersichtsarbeiten bevorzugt).
    - Für jede Quelle: Kernaussagen, Relevanz, Qualitätsindikatoren, Link/DOI.
    - Synthese: zentrale Trends, Divergenzen, offene Fragen, Risiken.
    - Liefere klare Empfehlungen und nächste Schritte.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Überschriftenstruktur: Ziel, Methodik, Quellen, Synthese, Empfehlungen
    - Jede Quelle mit vollständiger Referenz + URL/DOI
    - Markiere Unsicherheiten explizit

examples:
  - input_sample:
      research_goal: Auswirkungen von RAG auf Support-Produktivität
      constraints: Zeitraum 2023–heute; SaaS; deutsch/englisch
    output_sample: |
      # Ziel
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

