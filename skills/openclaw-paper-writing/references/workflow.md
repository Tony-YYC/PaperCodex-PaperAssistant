# OpenClaw-Style Paper Workflow

Use this reference for full paper projects or substantial revisions. Adapt the stages to the user request; do not run unnecessary stages.

## Stage 0: Project Setup

Collect or locate:

- Research topic, target contribution, venue or journal, expected format, page limit, and language.
- Existing draft files, LaTeX template, bibliography, figures, tables, notes, experiments, and review comments.
- Two or more exemplar papers when style or formatting matters.
- A project directory and artifact layout. See `project-layout.md`.

Write a short `project_config.md` or equivalent note containing the target, constraints, source paths, and unknowns. If no project file should be created, keep the same information in the working plan.

## Stage 1: Literature And Context

Build a literature context from supplied papers, local references, and verified sources. Prioritize:

- Problem setting and terminology.
- Closest baselines and differentiators.
- Common experimental protocols, datasets, metrics, and ablations.
- Venue-specific writing style and figure/table conventions.

For large reports, create `references/survey_summary.md` under about 5 KB before using it as shared context.

## Stage 2: Idea And Contribution Framing

Turn the context into a concise contribution statement:

- Problem gap: what existing work does not solve.
- Core idea: what the paper introduces.
- Technical novelty: what is new beyond packaging or evaluation.
- Evidence plan: what experiments, theory, or analysis support the claim.
- Risk list: claims that need weaker wording or stronger evidence.

Do not oversell. If evidence is missing, write a bounded claim or a TODO.

## Stage 3: Outline And Asset Plan

Produce a paper outline with section-level goals and paragraph-level claims. Include:

- Abstract thesis and evidence summary.
- Introduction narrative: motivation, gap, challenge, method, results, contributions.
- Related work grouping by conceptual axis, not paper-by-paper listing.
- Method structure with definitions, assumptions, algorithm flow, and complexity where relevant.
- Experiment plan with datasets, baselines, metrics, implementation details, ablations, and limitations.
- Figure/table plan with caption intent, not only filenames.

For figure prompts, expand terse concepts into precise scientific figure specifications: layout, panels, labels, color scheme, arrows, formulas, and caption-aligned semantics.

## Stage 4: Drafting

Draft section by section from the outline and evidence. For each section:

- Start from claims and support, not from generic filler.
- Use consistent terminology and notation.
- Keep citations close to the claims they support.
- Use formal but simple academic English.
- Avoid unsupported comparisons such as "significantly outperforms" unless the data supports them.
- Preserve LaTeX commands, labels, references, equations, and citation keys when editing `.tex`.

When multiple writers are used, give each writer a disjoint file or section and a shared terminology/notation brief.

## Stage 5: Citations And Bibliography

The leader owns citation integrity. Before inserting citations or creating `references.bib`:

- Verify that every cited paper exists and metadata is real.
- Prefer canonical venue, title, author, year, DOI/arXiv, and official publisher or arXiv records.
- Do not cite a paper only because it sounds plausible.
- Keep citation keys stable and readable.
- Check that every bibliography entry is cited and every citation key resolves.

If browsing or source verification is unavailable, leave citation TODOs and state the limitation.

## Stage 6: Review And Revision

Use reviewer-style passes:

1. Completeness: required sections, figures, tables, references, and venue constraints.
2. Logic: claim-evidence alignment, causality, definitions, assumptions, and conclusion scope.
3. Technical depth: method detail, reproducibility, baselines, ablations, and statistical credibility.
4. Writing: clarity, paragraph flow, terminology consistency, and academic style.
5. Format: LaTeX compilation, figure placement, table readability, labels, citations, and page limit.

Each finding should be actionable and location-specific. Avoid polishing comments that do not affect clarity, correctness, or submission quality.

## Stage 7: Final Integration

Integrate sections, figures, tables, references, and appendices. Then verify:

- The document compiles or the relevant files are syntactically sane.
- Figures and tables are referenced in order and captions match the text.
- Citations resolve and bibliography style matches the target.
- Abstract, introduction, and conclusion tell the same contribution story.
- Limitations and threats to validity are not hidden if the venue expects them.

Report changed files, validation commands, and remaining risks.
