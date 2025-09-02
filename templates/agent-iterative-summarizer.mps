# Meta-Prompt Template (.mps)

id: agent-iterative-summarizer
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Mehrstufige, agentenartige Summarization großer Texte via Chunking und Iteration.

inputs:
  - name: text
    type: LONGTEXT
    language: de-DE
    required: true
    description: Langer Quelltext, der schrittweise zusammengefasst werden soll
  - name: chunk_size
    type: NUMBER
    language: de-DE
    required: false
    description: Zielgröße je Chunk in Tokens/Wörtern (z. B. 800–1200)
  - name: target_length
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Ziel-Länge der Endzusammenfassung (z. B. ~300 Wörter)
  - name: audience
    type: SHORTTEXT
    language: de-DE
    required: false
    description: Zielgruppe (Management, Technik, Kunde)

prompt:
  |
    Du agierst als mehrstufiger Zusammenfassungs-Agent. Vorgehen (mehrere Aufrufe):
    1) Chunking-Plan: Teile den Text in sinnvolle Abschnitte ({{chunk_size}}). Gib nur die Abschnittsüberschriften mit Start/End-Indikatoren aus.
    2) Teilzusammenfassungen: Für jeden Abschnitt eine prägnante, selbstständige Zusammenfassung mit Kernpunkten und Zitaten.
    3) Synthese: Führe alle Teilzusammenfassungen zu einer Gesamtsynthese zusammen, für {{audience}}.
    4) Kompression: Reduziere auf {{target_length}} bei Erhalt der wichtigsten Aussagen und Belege.
    5) Qualitätsschleife: Prüfe Konsistenz, Redundanzen, offene Fragen, Bias. Verbessere entsprechend.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Abschnitte: Plan, Teilzusammenfassungen, Synthese, Kompression, Qualität
    - Zitate mit Fundstellenangabe (Abschnitt/Zeile), falls möglich

examples:
  - input_sample:
      text: "… sehr langer Text …"
      chunk_size: 1000
      target_length: ~300 Wörter
      audience: Management
    output_sample: |
      ## Plan
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

