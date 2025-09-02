# Meta-Prompt Template (.mps)

id: agent-refine-summarizer
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Iterative Refinement: fortlaufende Verbesserung der Zusammenfassung bei neuem Kontext.

inputs:
  - name: initial_summary
    type: LONGTEXT
    language: de-DE
    required: true
    description: Initiale Kurzfassung
  - name: next_chunk
    type: LONGTEXT
    language: de-DE
    required: true
    description: Nächster Textabschnitt zur Integration
  - name: refinement_rules
    type: LONGTEXT
    language: de-DE
    required: false
    description: Regeln für Aktualisierung (Ergänzen, Korrigieren, Verwerfen, Komprimieren)

prompt:
  |
    Aktualisiere die bestehende Zusammenfassung mit dem neuen Abschnitt.
    - Regeln: {{refinement_rules}}
    - Schritte: Unterschiede erkennen, Konflikte lösen, Evidenz anpassen, Kürzen.
    - Liefere: aktualisierte Zusammenfassung und Change-Log (was und warum geändert wurde).

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Abschnitte: Updated Summary, Change-Log
    - Maximiere Konsistenz und Kürze

examples:
  - input_sample:
      initial_summary: "…"
      next_chunk: "…"
      refinement_rules: "Belege priorisieren, Duplikate entfernen"
    output_sample: |
      ## Updated Summary
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

