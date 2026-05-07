# PaperClaw Codex Toolkit

This directory contains a repo-local Codex toolkit for running an OpenClaw-style academic paper writing multi-agent system.

It is a template, not an active configuration for this repository. Copy its contents into a target paper-writing repository when that repository should use the skill and custom agents.

## Contents

- `config.toml`: Codex project config. It sets `agents.max_threads = 12`, `agents.max_depth = 2`, and enables the bundled paper-writing skill.
- `agents/`: nine Codex custom agents matching the PaperClaw roles:
  - `paperclaw_leader`
  - `paperclaw_surveyor`
  - `paperclaw_ideator`
  - `paperclaw_architect`
  - `paperclaw_writer`
  - `paperclaw_reviewer`
  - `paperclaw_artist`
  - `paperclaw_editor`
  - `paperclaw_checker`
- `skills/openclaw-paper-writing/`: the Codex skill that defines the shared paper-writing workflow, subagent role mapping, quality gates, and project layout conventions.

## Install Into A Paper Writing Repo

Use the installer script:

```bash
install-paperclaw-codex.sh /path/to/target-paper-repo
```

The script installs the project-scoped config, nine custom agents, and the paper-writing skill. If the target repo already has `.codex/config.toml`, `.codex/agents/`, or `.agents/skills/openclaw-paper-writing/`, the old files are first moved into `.paperclaw-codex-backups/<timestamp>/`.

Manual installation is also possible. From the root of a new paper-writing repository, copy this toolkit into Codex's project-scoped config locations:

```bash
mkdir -p .codex .agents/skills
cp -a config.toml .codex/config.toml
cp -a agents .codex/agents
cp -a skills/openclaw-paper-writing .agents/skills/openclaw-paper-writing
```

Then restart or refresh Codex in that repository so project-scoped agents and skills are loaded.

## Expected Layout After Install

```text
target-paper-repo/
├── .codex/
│   ├── config.toml
│   └── agents/
│       ├── paperclaw_leader.toml
│       ├── paperclaw_surveyor.toml
│       └── ...
└── .agents/
    └── skills/
        └── openclaw-paper-writing/
            ├── SKILL.md
            └── references/
```

## Usage Notes

- Invoke the shared workflow explicitly with `$openclaw-paper-writing`.
- Use the `paperclaw_*` custom agents when delegating PaperClaw roles.
- The leader agent should coordinate the full pipeline; specialist agents should receive narrow, path-specific tasks.
- Do not invent citations, results, metrics, experiments, or source claims. Missing evidence should be reported as a TODO or blocker.
- Keep large context files summarized before delegation.

## Verify The Skill

If the Codex system skill validator is available, validate the installed skill:

```bash
python3 ~/.codex/skills/.system/skill-creator/scripts/quick_validate.py .agents/skills/openclaw-paper-writing
```

Expected result:

```text
Skill is valid!
```
