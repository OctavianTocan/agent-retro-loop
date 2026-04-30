# Retro Loop

A reusable retrospective loop for AI agents that need to learn from their own sessions without turning memory into sludge.

Retro Loop gathers recent transcripts, extracts behavior-changing lessons, checks them against existing memory and skills, writes a review buffer, then applies safe non-conflicting updates. It asks before conflicts or risky changes.

## Why this exists

A chat summary is not learning.

For an agent to improve, a retrospective has to end in durable changes:

- a memory entry
- a changed skill
- a corrected operating rule
- a logged conflict that needs human judgment

Retro Loop is the pattern I use for that.

## Core loop

1. Gather recent session logs.
2. Extract concrete lessons from mistakes, corrections, surprises, and useful techniques.
3. Confront each lesson against existing memory and skills.
4. Classify each lesson as NEW, EXTENDS, CONFLICTS, or REDUNDANT.
5. Write a review buffer.
6. Auto-apply safe non-conflicting edits.
7. Ask before conflicts, destructive changes, external actions, privacy-sensitive edits, or policy changes.

## What makes it useful

The confront step.

Without it, retros become a pile of new rules that contradict old rules. The agent feels wiser and behaves worse.

The buffer keeps the process inspectable. The auto-apply policy keeps it from becoming approval theater.

## Contents

```text
.
├── SKILL.md                  # Agent skill definition
├── scripts/gather.sh          # Example session gatherer for OpenClaw-style logs
├── examples/RETRO.example.md  # Example retro buffer
├── docs/design.md             # Design notes
├── CHANGELOG.md
└── LICENSE
```

## Install

Copy `SKILL.md` and `scripts/gather.sh` into your agent skills directory, then adapt paths for your runtime.

For OpenClaw-style layouts, the gather script expects:

```bash
$HOME/.openclaw/agents/<agent>/sessions/*.jsonl
```

Override the agents directory with:

```bash
AGENTS_DIR=/path/to/agents scripts/gather.sh 24 main
```

## Usage

Ask your agent for a retro:

```text
Run a retro for the last 24 hours.
```

For a review-only run:

```text
Run a retro for the last 24 hours, but only write the buffer. Do not apply changes.
```

## Safety model

Auto-apply only safe non-conflicting updates.

Always ask before:

- conflicts
- destructive operations
- external actions
- privacy-sensitive edits
- identity or safety policy changes
- broad permission changes

## Tags

`ai-agents`, `agent-skills`, `memory`, `retrospective`, `self-improvement`, `openclaw`, `llmops`, `agentic-workflows`
