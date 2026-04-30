# Design

Retro Loop is a small self-improvement pattern for AI agents with durable memory.

Most agent retros fail in one of three ways:

1. They summarize instead of changing behavior.
2. They write new rules without checking whether old rules already exist.
3. They ask for permission so often that humans stop running the loop.

Retro Loop fixes this with a buffer and a conflict gate.

## The buffer

The buffer is a working document. It preserves sources, proposed lessons, classifications, and edits before the agent touches durable memory.

It makes the loop inspectable without making every safe write require manual approval.

## The confront step

A new lesson is not useful until it is checked against old instructions.

Classification keeps memory from becoming sludge:

- NEW: add it.
- EXTENDS: merge it.
- REDUNDANT: drop it.
- CONFLICTS: ask the human.

## Auto-apply policy

Safe non-conflicting updates are applied by default. The human should not have to approve every typo-sized memory improvement.

Risky changes still require explicit approval.
