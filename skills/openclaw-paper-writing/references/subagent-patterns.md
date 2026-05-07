# Codex Subagent Patterns

Use this reference only when the user explicitly asks for subagents, delegation, or parallel agent work. If the user did not authorize subagents, execute locally and optionally prepare delegation-ready prompts without spawning agents.

## Leader Responsibilities

The parent Codex agent is the leader. It must:

- Decide what is on the critical path and keep immediate blockers local.
- Split only independent side tasks into subagents.
- Give each worker a disjoint write scope.
- Tell workers they are not alone in the codebase and must not revert edits made by others.
- Review returned artifacts before integration.
- Own final consistency, citations, verification, and user-facing summary.

## Role Mapping

| OpenClaw role | Preferred custom agent | Built-in fallback | Use for | Output |
| --- | --- | --- | --- |
| Leader | `paperclaw_leader` | `default` | Full project orchestration and quality gates | Stage plan, task briefs, integration summary |
| Surveyor | `paperclaw_surveyor` | `explorer` | Literature, draft, or repo context extraction | Survey summary, source map, risks |
| Ideator | `paperclaw_ideator` | `explorer` or `default` | Contribution alternatives and positioning | Ranked ideas, assumptions, evidence needs |
| Architect | `paperclaw_architect` | `explorer` or `worker` | Outline, method structure, figure/table plan | Outline files or design notes |
| Writer | `paperclaw_writer` | `worker` | Drafting or revising a specific section/file | Edited section or draft file |
| Reviewer | `paperclaw_reviewer` | `explorer` | Logic, evidence, citation, formatting review | Location-specific review report |
| Artist | `paperclaw_artist` | `worker` | Figure prompts/specs, tables, plots, result assets | Figure prompt/spec files or assets |
| Editor | `paperclaw_editor` | `worker` | LaTeX integration, label/citation fixes, final assembly | Edited `.tex`, `.bib`, manifest |
| Checker | `paperclaw_checker` | `worker` | LaTeX compile checks and mechanical repairs | Compile report and fixed LaTeX files |

Use `explorer` for read-only analysis. Use `worker` only when edits are needed and the write scope can be clearly bounded.

## Delegation Prompt Template

```text
You are working as the <role> for an academic paper project.

Task:
<one concrete task>

Inputs:
- <path or pasted brief>
- <path or pasted brief>

Context constraints:
- Use only the supplied or verified sources.
- Do not invent citations, results, metrics, or claims.
- Preserve terminology and notation from <path/brief>.

Ownership:
- You own <files/sections>.
- Other agents may be editing other files. Do not revert or overwrite unrelated changes.

Required output:
- Write <path> or return <format>.
- Include assumptions, TODOs, and source paths.

Validation:
- Check <specific criteria>.
```

## Useful Parallel Splits

- Surveyor extracts literature claims while the leader reads the draft.
- Reviewer checks logic while a worker fixes LaTeX formatting in a disjoint file.
- Multiple writers draft independent sections from the same outline and context brief.
- Artist expands figure prompts while writer revises prose, if no shared file is touched.

Do not split tasks that require constant cross-section decisions, such as final contribution wording, citation insertion strategy, or resolving contradictory experimental claims.

## Context Brief Format

Before delegation, compress large context into:

```markdown
# Context Brief

## Goal
<paper goal and target venue>

## Core Claim
<one paragraph>

## Terminology And Notation
<definitions>

## Evidence
<datasets, metrics, key results, known gaps>

## Source Map
- <path>: <why it matters>

## Constraints
<style, format, citation, page limit, no-go claims>
```

Keep the brief focused on what the subagent needs for its exact task.
