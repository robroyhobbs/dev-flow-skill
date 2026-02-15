# Dev Flow - Unified Development Orchestrator

A Claude Code skill that integrates **IDD (Intent-Driven Development)** and **Superpowers** into a single tier-adaptive pipeline with compound learning.

## What It Does

Instead of manually deciding which development skills to invoke, Dev Flow automatically sequences the right tools based on task complexity:

| Tier | When | Pipeline |
|------|------|----------|
| **Tier 1** | Quick fixes (< 50 LOC) | Build → Verify → Learn |
| **Tier 2** | Focused features (< 500 LOC) | Brainstorm → Interview → Critique → Plan → Build → Verify → Learn |
| **Tier 3** | Significant work (multi-module) | Full pipeline + Swarm + Code Review + Sync + Learn |

## Key Features

- **Tier-adaptive** - Right amount of process for each task size
- **Auto-loop on failure** - Critique fails? Back to interview. Tests fail? Debug and retry.
- **Compound learning** - Every cycle logs insights to memory, making future cycles better
- **Skill sequencer** - Invokes existing IDD and Superpowers skills, keeping them independent and updatable

## Prerequisites

- [Claude Code](https://claude.ai/claude-code) CLI
- [IDD Skills](https://github.com/robroyhobbs) (intent-interview, intent-critique, intent-plan, etc.)
- [Superpowers Plugin](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/superpowers) (brainstorming, verification, debugging, etc.)

## Installation

Copy the skill to your Claude Code skills directory:

```bash
cp SKILL.md ~/.claude/skills/dev-flow/SKILL.md
```

### Optional: Hook Integration

Replace your IDD gate hook to auto-trigger the unified flow:

```bash
cp hooks/dev-flow-gate.sh ~/.claude/scripts/idd-gate.sh
```

## How It Works

```
Request arrives → Classify tier → Execute pipeline → Log learning
                                        ↑                    ↓
                                  Auto-loop on failure   MEMORY.md
```

### The Compound Learning Loop

Each completed cycle appends a structured insight to your MEMORY.md:

```markdown
| Date | Project | Tier | Insight |
|------|---------|------|---------|
| 2026-02-14 | auth-system | T2 | JWT refresh needed edge case testing |
```

Over time, these insights accumulate and inform future development decisions.

## License

MIT
