---
name: dev-flow
description: Unified development orchestrator combining IDD and Superpowers into a single tier-adaptive pipeline with compound learning. Replaces standalone IDD gate.
---

# Unified Dev Flow

Single orchestrated pipeline that gates quality, compounds learning, and sequences IDD + Superpowers skills automatically.

## Trigger

This skill is invoked automatically via UserPromptSubmit hook on every user message. You do not need to call `/dev-flow` manually.

## Step 0: Classify

Before any action, classify the request:

| Tier | Criteria | Pipeline |
|------|----------|----------|
| **Tier 1** | < 50 LOC, zero ambiguity, single-line fixes, config tweaks | Build → Verify → Learn |
| **Tier 2** | < 500 LOC, single module, clear scope | Brainstorm → Interview → Critique → Plan → Build → Verify → Learn |
| **Tier 3** | Multi-module, architectural, > 500 LOC | Brainstorm → Interview → Critique → Review → Plan → Swarm → Verify → Code Review → Sync → Learn |
| **Non-dev** | Questions, research, explanations | Respond directly (skip pipeline) |

**State your classification** to the user before proceeding:
> "This is a **Tier 2** task. Starting with brainstorming."

## Tier 1 Pipeline

### 1. Build
Execute the fix directly. No ceremony needed.

### 2. Verify
Invoke `verification-before-completion` skill before claiming done:
```
Skill: superpowers:verification-before-completion
```
Confirm: tests pass, no regressions, change is correct.

### 3. Learn
After completion, append a structured learning entry (see Learning section below).

---

## Tier 2 Pipeline

### 1. Brainstorm
Invoke brainstorming skill to explore options BEFORE committing to a direction:
```
Skill: superpowers:brainstorming
```
Output: 3+ approaches considered, one selected with rationale.

### 2. Interview
Invoke IDD interview to capture intent:
```
Skill: intent-interview
```
Output: `decisions.md` with anchor, all technical choices, edge cases.

### 3. Critique
Invoke IDD critique to catch over-engineering:
```
Skill: intent-critique
```
Check for: YAGNI violations, premature abstraction, scope creep.

**On failure:** Loop back to Step 2 (Interview) to narrow scope.

### 4. Plan
Invoke IDD plan to generate phased TDD execution:
```
Skill: intent-plan
```
Output: Phased plan with test categories per phase.

**On failure (unclear requirements):** Loop back to Step 2 (Interview).

### 5. Build
Invoke IDD build-now which includes strict Red-Green-Refactor TDD:
```
Skill: intent-build-now
```
This internally uses TDD discipline (aligned with `superpowers:test-driven-development`).

**On test failure:** Invoke `superpowers:systematic-debugging` to find root cause, then retry Build.
**On architecture issues:** Loop back to Step 4 (Plan) to re-plan.

### 6. Verify
Invoke verification before claiming done:
```
Skill: superpowers:verification-before-completion
```

**On incomplete:** Loop back to Step 5 (Build).

### 7. Learn
Append structured learning entry (see Learning section below).

---

## Tier 3 Pipeline

### 1. Brainstorm
```
Skill: superpowers:brainstorming
```

### 2. Interview
```
Skill: intent-interview
```

### 3. Critique
```
Skill: intent-critique
```
**On failure:** Loop back to Step 2.

### 4. Review
Lock critical sections via interactive review:
```
Skill: intent-review
```

### 5. Plan
```
Skill: intent-plan
```
Generate phased plan with 6 test categories per phase.

### 6. Execute via Swarm
Delegate execution to multi-agent system:
```
Skill: swarm run
```
This manages its own context per agent, preventing context window overflow.

### 7. Verify
```
Skill: superpowers:verification-before-completion
```
**On incomplete:** Create new swarm tasks for gaps.

### 8. Code Review
Request formal code review:
```
Skill: superpowers:requesting-code-review
```
If feedback requires changes, invoke:
```
Skill: superpowers:receiving-code-review
```
Then loop back to Build/Swarm to address feedback.

### 9. Sync
Sync implementation back to intent and validate:
```
Skill: intent-sync
```
Then validate consistency:
```
Skill: intent-check
```
**On intent drift:** Loop back to Step 2 (Interview) to re-align.

### 10. Learn
Append structured learning entry (see Learning section below).

---

## Failure Loop-back Rules

These are automatic - do not ask the user which step to return to:

| Failure At | Loop Back To | Trigger |
|------------|-------------|---------|
| Critique | Interview | Over-engineering detected |
| Plan | Interview | Requirements unclear |
| Build (tests) | systematic-debugging then Build | Test failures |
| Build (arch) | Plan | Wrong approach |
| Verify | Build | Incomplete implementation |
| Code Review | receiving-code-review then Build | Review feedback |
| Sync | Interview | Intent drift |

## Compound Learning

After EVERY completed cycle (all tiers), append to `~/.claude/projects/-Users-robroyhobbs/memory/MEMORY.md`:

### Format

Add a row to the `## Dev Flow Learnings` table:

```markdown
| Date | Project | Tier | Insight |
|------|---------|------|---------|
| 2026-02-14 | dev-flow | T2 | Brainstorm before interview prevents tunnel vision on first idea |
```

### What to Capture

- Patterns that worked well (reusable across projects)
- Mistakes caught by critique/review/verify (so they are caught earlier next time)
- Architectural decisions and their rationale
- Debugging insights (root causes, red herrings avoided)
- Scope changes (what was added/removed during interview and why)

### What NOT to Capture

- Session-specific details (file paths being edited, temporary state)
- Obvious things (tests should pass, code should compile)
- Duplicate insights already in MEMORY.md

## Parallel Agents

For Tier 2+ tasks with independent subtasks, use:
```
Skill: superpowers:dispatching-parallel-agents
```
This applies during the Build phase when the plan identifies independent work items.

For Tier 3, this is handled automatically by `/swarm run`.

## Git Workflow

For Tier 2+ tasks that benefit from isolation:
```
Skill: superpowers:using-git-worktrees
```
Use when the project is a git repo and the task would benefit from branch isolation.

For branch completion:
```
Skill: superpowers:finishing-a-development-branch
```
