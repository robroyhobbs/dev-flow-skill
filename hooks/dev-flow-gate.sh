#!/bin/bash
# Unified Dev Flow Gate - runs on every user prompt submission
# Invokes the dev-flow skill which orchestrates IDD + Superpowers

cat << 'GATE'
## DEV FLOW GATE (MANDATORY)

Before responding to this request, you MUST follow the Unified Dev Flow:

1. **CLASSIFY** this request into a tier:
   - **Tier 1 (Quick Fix):** < 50 LOC, zero ambiguity → Build → Verify → Learn
   - **Tier 2 (Focused):** < 500 LOC, single module → Brainstorm → Interview → Critique → Plan → Build → Verify → Learn
   - **Tier 3 (Significant):** Multi-module, architectural → Full pipeline with Swarm + Code Review + Sync
   - **Non-dev:** Questions, research, explanations → respond directly

2. **STATE YOUR CLASSIFICATION** to the user before proceeding.

3. **For Tier 2+:** Invoke `/dev-flow` skills in sequence: brainstorming → intent-interview → intent-critique → intent-plan → intent-build-now → verification-before-completion → learn

4. **COMPOUND LEARNING:** After every completed cycle, append insight to MEMORY.md `## Dev Flow Learnings` table.

5. **FAILURE LOOPS:** Critique fails → back to interview. Tests fail → systematic-debugging → retry. Verify incomplete → back to build.

Full pipeline details: `~/.claude/skills/dev-flow/SKILL.md`
GATE
