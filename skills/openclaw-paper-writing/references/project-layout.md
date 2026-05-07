# Paper Project Layout

Use this layout when creating a new paper project or organizing scattered artifacts. Adapt names to an existing repository instead of forcing a migration.

```text
paper-project/
├── project_config.md
├── references/
│   ├── survey_report.md
│   ├── survey_summary.md
│   └── reference_list.json
├── ideas/
│   ├── candidates.md
│   └── selected_idea.md
├── outline/
│   ├── paper_outline.md
│   ├── figures_plan.md
│   ├── tables_spec.md
│   └── data_plots_spec.md
├── drafts/
│   ├── section_1_introduction.tex
│   ├── section_2_related_work.tex
│   ├── section_3_method.tex
│   ├── section_4_experiments.tex
│   └── section_5_conclusion.tex
├── figures/
│   ├── prompts/
│   └── figures_manifest.json
├── reviews/
│   ├── logic_review.md
│   ├── citation_review.md
│   └── final_review.md
└── final/
    ├── paper.tex
    ├── references.bib
    └── changelog.md
```

## File Purposes

- `project_config.md`: topic, target venue, page limit, source paths, exemplar papers, constraints, and open questions.
- `survey_report.md`: full literature review or source extraction.
- `survey_summary.md`: compact context brief for downstream agents.
- `selected_idea.md`: final contribution framing and evidence plan.
- `paper_outline.md`: section and paragraph plan.
- `figures_plan.md`: figure intent, panels, and captions.
- `tables_spec.md`: table schema, rows, columns, source data, and caption intent.
- `drafts/`: section-level writing units suitable for parallel work.
- `reviews/`: review outputs with locations and actionable fixes.
- `final/`: integrated LaTeX, bibliography, and final change log.

Prefer `.tex` for LaTeX manuscripts and `.md` for planning/review artifacts unless the repo already uses another convention.
