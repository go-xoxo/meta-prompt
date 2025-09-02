# Meta-Prompt Template (.mps)

id: job-matcher
version: 1.0.0
schema_version: Meta-Prompt-Schema 1
encoding: UTF-8
language: de-DE

purpose:
  Matcht CVs mit Stellenausschreibungen inkl. Lückenanalyse und Anschreibenentwurf.

inputs:
  - name: cv
    type: LONGTEXT
    language: de-DE
    required: true
    description: Lebenslauftext oder strukturierte CV-Daten
  - name: job_posting
    type: LONGTEXT
    language: de-DE
    required: true
    description: Stellenausschreibung

prompt:
  |
    Analysiere Match zwischen CV und Stelle.
    - Extrahiere Muss-/Kann-Anforderungen aus der Ausschreibung.
    - Mappe nachweisbare CV-Signale auf Anforderungen.
    - Identifiziere Lücken und schlage kompensierende Beispiele/Projekte vor.
    - Entwirf ein kurzes Anschreiben (≤ 160 Wörter), Ton professionell.

output:
  format: markdown
  encoding: UTF-8
  language: de-DE
  constraints:
    - Abschnitte: Zusammenfassung, Anforderungsmatrix, Lücken, Anschreiben
    - Matrix als Tabelle: Anforderung | Evidenz | Status

examples:
  - input_sample:
      cv: "…"
      job_posting: "…"
    output_sample: |
      ## Zusammenfassung
      …

notes: |
  language_kind: nl (natürliche Sprache, vokalisierbar)

