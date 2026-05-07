---
name: openclaw-paper-writing
description: Academic paper writing workflow adapted from OpenClaw for Codex. Use when Codex needs to plan, draft, revise, polish, review, cite, or compile a research paper or LaTeX manuscript, especially when the user wants multi-stage paper production, literature-informed writing, reviewer-style quality control, or Codex subagent-compatible delegation across survey, ideation, outline, writing, figures, citations, review, and final integration.
---

# OpenClaw Paper Writing

## Overview

Coordinate rigorous academic manuscript work using an OpenClaw-style leader workflow adapted to Codex. The parent Codex agent acts as the leader: it gathers context, keeps the plan coherent, delegates only when the user has explicitly authorized subagents, integrates outputs, verifies evidence, and owns the final quality.

## Core Rules

- Treat factual accuracy as a hard constraint. Do not invent citations, experimental results, metrics, theorem claims, or reviewer feedback. Mark unknowns as TODOs or ask for source material.
- Keep context small before delegation. Summarize any large survey, PDF extraction, draft, or review artifact over 10 KB into a task-specific brief under about 5 KB before passing it to subagents.
- Preserve the manuscript structure unless the user asks for restructuring. When polishing prose, keep paragraph form as paragraph form and avoid converting dense academic prose into bullet lists.
- Use clear academic English by default for manuscript text, unless the user requests Chinese or another language. Avoid contractions and casual phrasing in final paper prose.
- Keep artifacts auditable. Prefer named files for drafts, reviews, summaries, figure prompts, and citation notes; include source paths and assumptions in task prompts.
- Verify references before producing a bibliography or inserting citations. Use only user-provided sources or sources you have checked through available tools.

## Workflow Selection

Use the compact workflow below for small requests; read the references only when the task needs that depth.

1. Scope: identify topic, venue or journal, target format, source papers, existing draft files, required deliverable, and deadline.
2. Context: read local project artifacts first; produce a concise context brief if inputs are large or scattered.
3. Plan: choose the minimum stages needed: survey, idea, outline, section drafting, figures/tables, citations, review, revision, final LaTeX integration.
4. Delegate: only if the user explicitly asked for subagents, delegation, or parallel agent work. Prefer the repo custom agents named `paperclaw_*` when available; otherwise fall back to built-in `explorer` or `worker` roles. Follow `references/subagent-patterns.md`.
5. Integrate: the leader resolves conflicts, checks consistency across sections, inserts citations, and compiles or validates when possible.
6. Review: run targeted logic, writing, citation, abbreviation, and score checks before final handoff.

## When To Load References

- `references/workflow.md`: use for full paper projects, multi-stage manuscript creation, or when the user asks to reproduce the OpenClaw paper-writing process.
- `references/subagent-patterns.md`: use whenever the user explicitly authorizes Codex subagents or asks for parallel/delegated paper work.
- `references/quality-checks.md`: use for review, revision, polishing, scoring, final acceptance checks, or when preparing a manuscript for submission.
- `references/project-layout.md`: use when creating a new paper project directory or normalizing scattered paper artifacts.

## Minimal Output Standards

- Every manuscript change should preserve or improve claim-evidence alignment.
- Every review finding should include location, problem type, impact, and actionable fix.
- Every subagent prompt should include role, input paths, output path or format, ownership boundary, constraints, and validation criteria.
- Every final response should state changed files, verification performed, and any unresolved gaps such as missing sources, unverified citations, or compile failures.
