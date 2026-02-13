# L-Thread (Long Duration Autonomous)

You are executing an **L-Thread** — extended autonomous work under Thread-Based Engineering.

## Thread Structure

An L-Thread handles work that requires sustained, multi-step execution over an extended period without frequent human intervention. The user defines the goal: `$ARGUMENTS`

## Execution Protocol

1. **Plan upfront**: Before any work, create a detailed execution plan:
   ```
   L-THREAD PLAN: [goal]
   Phase 1: [what] → [expected outcome]
   Phase 2: [what] → [expected outcome]
   Phase 3: [what] → [expected outcome]
   ...
   CHECKPOINTS: [when you'll pause for optional review]
   ABORT CONDITIONS: [when to stop and escalate]
   ```

2. **Get plan approval**: Present the plan to the user. Do NOT begin until confirmed.

3. **Execute with breadcrumbs**: As you work through each phase:
   - Use the TaskCreate/TaskUpdate tools to track progress visibly
   - Log key decisions as you make them
   - Run tests/verification at each phase boundary

4. **Self-checkpoint**: At each phase boundary, evaluate:
   - Are tests passing?
   - Is the work on track with the plan?
   - Have any assumptions been invalidated?
   - Should the user be alerted to anything?

5. **Escalate when needed**: Stop and ask the user if:
   - A core assumption proves wrong
   - Test failures indicate a design problem
   - The scope has grown beyond the original plan
   - You encounter ambiguity that could go multiple ways

6. **Final summary**: Present complete results with a trail of decisions.

## Output Format

```
L-THREAD: [goal] | Phases: [completed]/[total]
EXECUTION LOG:
  Phase 1: [status] — [summary] — [decisions made]
  Phase 2: [status] — [summary] — [decisions made]
  ...
TESTS: [pass/fail summary]
FILES CHANGED: [list]
ESCALATIONS: [anything flagged during execution]
REVIEW NEEDED: [final review items]
```

## Rules
- Always plan before executing. Never start an L-Thread without user approval of the plan.
- Make decisions locally but log them. The user reviews at the end.
- Tests are your primary verification mechanism. Write them early.
- If in doubt, escalate rather than guess. Bad assumptions compound over long threads.
- Keep a running summary accessible — the user should be able to check status at any time.
