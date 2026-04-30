# Retro: 2026-04-30T17:07Z
Window: last 24h. Sessions: 12. Agents: main.

## Lessons
1. If a human says the agent is off-task, stop and recover the intended task before continuing. [scope-failure, solid]
   - Source: sessions/example.jsonl around turn 31
   - Status: NEW

2. For high-friction coding blocks, require one concrete edit in the first five minutes. [new-technique, solid]
   - Source: sessions/example.jsonl around turn 84
   - Status: EXTENDS memory/topics/focus.md:task-initiation
   - For EXTENDS: add the first-edit rule as the activation mechanism.

3. Do not treat backend roles as the default target when the current strongest market proof is frontend/full-stack. [preference-uncovered, solid]
   - Source: sessions/example.jsonl around turn 119
   - Status: CONFLICTS memory/job-search.md:backend-priority
   - For CONFLICTS: existing says backend-first, new says frontend-first. Recommended winner: new, because it is a direct correction from the human.

## Skill changes proposed
- Update job-search skill: encode frontend-first targeting and right-to-represent guardrails.

## Memory file updates proposed
- memory/topics/focus.md: add first-edit-by-minute-five rule.
- memory/job-search.md: update targeting priority after conflict approval.

## Open questions
- Confirm frontend-first replaces backend-first as the default targeting rule.
