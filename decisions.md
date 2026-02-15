# Interview Decisions: Unified Dev Flow

> Anchor: A single orchestrated flow that gates quality, compounds learning, and eliminates skill selection confusion between IDD and Superpowers.

## Decisions

### 1. Deliverable
- **Question**: What should the unified flow become?
- **Decision**: Both an orchestrator skill (`/dev-flow`) AND CLAUDE.md updates
- **Rationale**: Skill provides the detailed sequencing logic; CLAUDE.md makes it the mandatory default process

### 2. Target User
- **Question**: Who will use this?
- **Decision**: Personal use (Rob's setup)
- **Rationale**: Optimized for existing skill paths and memory structure. Not designed for portability.

### 3. Location
- **Question**: Where does the skill live?
- **Decision**: `~/.claude/skills/dev-flow/`
- **Rationale**: Personal skills dir for quick iteration. Skills are symlinked or direct.

### 4. Integration Model
- **Question**: How should the orchestrator call existing skills?
- **Decision**: Invoke via Skill tool (orchestrator is a sequencer)
- **Rationale**: Skills stay independent and updatable. Orchestrator sequences them. No inlining.

### 5. Failure Handling
- **Question**: What happens when a step fails?
- **Decision**: Auto-loop back to the appropriate earlier step
- **Rationale**: Critique failure → back to interview. Test failure → systematic-debugging → retry build. Keeps flow moving.

### 6. Compound Learning Trigger
- **Question**: When should memory be updated?
- **Decision**: After every completed cycle
- **Rationale**: Even small insights compound. Append structured entry to `## Dev Flow Learnings` in MEMORY.md.

### 7. Tier 1 Behavior
- **Question**: Which steps run for quick fixes?
- **Decision**: Build → Verify (verification-before-completion) → Learn
- **Rationale**: Minimal overhead but still captures learning. Skip brainstorm/interview/critique/plan.

### 8. Replaces IDD Gate
- **Question**: Should this replace or supplement the current IDD decision gate?
- **Decision**: Replace entirely
- **Rationale**: New hook replaces `~/.claude/scripts/idd-gate.sh`. CLAUDE.md updated to reference `/dev-flow`.

### 9. Context Management (Tier 3)
- **Question**: How to handle context window pressure?
- **Decision**: Delegate to `/swarm run` for execution
- **Rationale**: Swarm manages its own context per agent. Orchestrator handles pre-execution phases only.

### 10. Trigger Mechanism
- **Question**: Hook-triggered or manual?
- **Decision**: Hook-triggered via UserPromptSubmit (replace current IDD hook)
- **Rationale**: Every dev request automatically enters the flow. No manual invocation needed.

### 11. Memory Format
- **Question**: What format for learning entries?
- **Decision**: Structured entries in `## Dev Flow Learnings` section of MEMORY.md
- **Rationale**: Table rows with date, project, tier, and key insight. Quick to scan, searchable.

## Tier-Adaptive Pipeline

### Tier 1 (Quick Fix): < 50 LOC, zero ambiguity
1. Build (just do it)
2. Verify → `verification-before-completion`
3. Learn → append to MEMORY.md

### Tier 2 (Focused): < 500 LOC, single module
1. Brainstorm → `brainstorming`
2. Interview → `intent-interview`
3. Critique → `intent-critique`
4. Plan → `intent-plan`
5. Build → `intent-build-now` (includes TDD via `test-driven-development`)
6. Verify → `verification-before-completion`
7. Learn → append to MEMORY.md

### Tier 3 (Significant): Multi-module, architectural
1. Brainstorm → `brainstorming`
2. Interview → `intent-interview`
3. Critique → `intent-critique`
4. Review → `intent-review` (lock critical sections)
5. Plan → `intent-plan`
6. Execute → `/swarm run` (delegates to agents)
7. Verify → `verification-before-completion`
8. Code Review → `requesting-code-review`
9. Sync → `intent-sync` + `intent-check`
10. Learn → append to MEMORY.md

### Non-dev: Questions, research, explanations
- Respond directly (no pipeline)

## Failure Loop-back Rules

| Failure At | Loop Back To | Reason |
|------------|-------------|--------|
| Critique (over-engineering) | Interview | Scope needs narrowing |
| Plan (unclear requirements) | Interview | Missing decisions |
| Build (test failures) | systematic-debugging → retry Build | Fix root cause |
| Build (architecture issues) | Plan | Re-plan approach |
| Verify (incomplete) | Build | Missing implementation |
| Code Review (issues found) | receiving-code-review → Build | Address feedback |
| Sync (intent drift) | Interview | Re-align intent with implementation |

## Out of Scope
- Portability to other users' setups
- Publishing as a marketplace plugin
- Automatic tier classification (hook tells Claude to classify, Claude decides)
- Metrics/quantitative tracking (may add later)
