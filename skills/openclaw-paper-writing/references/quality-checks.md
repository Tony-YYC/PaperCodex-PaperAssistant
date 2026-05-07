# Paper Quality Checks

Use this reference for review, revision, polishing, scoring, and final submission checks.

## Logic Check

Review with a strict but high-signal filter. Flag only issues that affect correctness, comprehension, or submission quality.

For each issue, report:

- Location: section, paragraph, sentence, equation, figure, table, or line when available.
- Type: unclear premise, unsupported claim, causal gap, inconsistent term, undefined notation, overclaim, weak evidence, contradiction, missing baseline, or conclusion beyond evidence.
- Impact: why it matters to the paper.
- Fix: concrete change, added evidence, softened claim, or structural move.

Avoid low-value comments about style preference unless the wording changes meaning.

## Academic Polish

When polishing:

- Correct grammar, spelling, punctuation, and sentence structure.
- Prefer simple, precise, formal academic English.
- Avoid contractions.
- Avoid possessive `'s` for technical entities; prefer "the performance of X".
- Preserve paragraph structure unless restructuring is explicitly requested.
- Keep technical terms, variables, citations, labels, and LaTeX commands intact.
- Do not make claims stronger than the source text supports.

## Quantitative Review Score

When the user asks for a score or acceptance readiness, evaluate six dimensions from 0 to 100:

| Dimension | Weight | Meaning |
| --- | ---: | --- |
| `scientific_depth` | 20% | Research problem depth, novelty, theoretical or conceptual contribution |
| `technical_execution` | 20% | Experiment design, baselines, reproducibility, result credibility |
| `logical_flow` | 15% | Overall argument chain and section transitions |
| `writing_clarity` | 15% | Language clarity, terminology, sentence structure |
| `evidence_presentation` | 15% | Figures, tables, data presentation, citation density |
| `academic_style` | 15% | Venue fit, format, abstract/conclusion completeness |

Return JSON when a machine-readable score is requested:

```json
{
  "version": "<draft id or path>",
  "scores": {
    "scientific_depth": 0,
    "technical_execution": 0,
    "logical_flow": 0,
    "writing_clarity": 0,
    "evidence_presentation": 0,
    "academic_style": 0
  },
  "overall": 0.0,
  "verdict": "REVISE",
  "key_weaknesses": [],
  "key_strengths": []
}
```

Use `ACCEPT` only when overall is at least 75 and no dimension is below 60.

## Citation Check

Check:

- Every factual literature claim has a nearby citation.
- Citation keys exist in `.bib`.
- Bibliography entries are real and metadata is plausible or verified.
- Related work does not cite irrelevant papers only by keyword overlap.
- Introductory claims cite surveys or seminal work where appropriate.

If citation verification cannot be completed, state that clearly and leave TODOs instead of inventing entries.

## Abbreviation And Terminology Check

Check:

- Each abbreviation is defined on first use in the abstract and main text, if venue style requires both.
- The same concept uses one term throughout.
- Method names, dataset names, metric names, and baselines are spelled consistently.
- Symbols are not reused for conflicting meanings.

## Final Manuscript Gate

Before final handoff:

- Compile LaTeX if possible, or at least inspect `.tex`, `.bib`, labels, and citations.
- Confirm figures/tables are referenced in order.
- Confirm abstract, introduction, method, experiments, and conclusion share the same contribution story.
- Confirm limitations, failure cases, ethics, or reproducibility sections are present when relevant.
- Report remaining blockers with concrete file paths.
