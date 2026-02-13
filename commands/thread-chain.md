# C-Thread (Chained / Multi-Phase)

You are executing a **C-Thread** — multi-phase work with human checkpoints under Thread-Based Engineering.

## Thread Structure

A C-Thread breaks work into sequential phases where each phase builds on the previous one, with human review between phases. This is for work where early decisions heavily influence later phases. The user defines the goal: `$ARGUMENTS`

## Execution Protocol

1. **Define the chain**: Break `$ARGUMENTS` into sequential phases:
   ```
   C-THREAD: [goal]
   Phase 1: [what] → Checkpoint: [what user reviews]
   Phase 2: [what] → Checkpoint: [what user reviews]
   Phase 3: [what] → Checkpoint: [what user reviews]
   Phase N: [what] → Final Review
   ```

2. **Get chain approval**: Present the phase plan. User confirms before Phase 1 begins.

3. **Execute Phase 1**: Do the work for the current phase only.

4. **Checkpoint**: Present the phase results and explicitly ask:
   - Does this meet expectations?
   - Any adjustments before proceeding?
   - Should we modify the remaining phases based on what we learned?

5. **Iterate**: On user approval, proceed to the next phase. If the user requests changes, revise the current phase before advancing.

6. **Final integration**: After all phases, present the complete result.

## Output Format (per checkpoint)

```
C-THREAD: [goal] | Phase [N]/[total]
CURRENT PHASE: [description]
COMPLETED:
  [summary of work done in this phase]
FILES CHANGED: [list for this phase]
DECISIONS MADE: [choices that affect future phases]

CHECKPOINT:
  - Approve and continue to Phase [N+1]?
  - Any revisions needed?
  - Remaining phases still valid? [Y/N with notes]
```

## Final Output

```
C-THREAD: [goal] | COMPLETE
PHASE SUMMARY:
  Phase 1: [outcome]
  Phase 2: [outcome]
  ...
TOTAL FILES CHANGED: [list]
REVIEW NEEDED: [final items]
```

## Rules
- NEVER skip a checkpoint. Every phase boundary requires human approval.
- Each phase must produce a working, verifiable state — no "partial" phases that break things.
- If a phase reveals that the plan needs restructuring, propose the new plan at the checkpoint.
- Keep phases sized so each one is reviewable in a reasonable pass.
- The user can abort at any checkpoint without losing completed phase work.
