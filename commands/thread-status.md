# Thread Status (Metrics & Tracking)

You are running **Thread Status** — the metrics and tracking dashboard for Thread-Based Engineering.

## Purpose

Track thread execution metrics to enable systematic optimization. The user may specify a scope: `$ARGUMENTS`

## Status Protocol

1. **Scan current state**: Check the task list, recent git history, and any active work.

2. **Report on active threads**: For each active or recently completed thread:
   ```
   ACTIVE THREADS:
   ├── [Thread Type] [ID]: [description] — [status]
   │   Progress: [phase/step info]
   │   Started: [when]
   │   Checkpoints: [completed/remaining]
   └── ...
   ```

3. **Calculate metrics** (based on available data):
   - **Thread count**: How many threads are active/completed this session
   - **Thread types used**: Distribution of Base/P/L/B/F/C/Z threads
   - **Checkpoint frequency**: How often human review was needed
   - **Success rate**: Threads completed without RED review ratings
   - **Escalation rate**: How often Z/L threads had to escalate

4. **Optimization suggestions**: Based on the metrics, suggest improvements across the four dimensions:
   - **More Threads**: Can any current work be parallelized?
   - **Longer Duration**: Are frequent checkpoints slowing things down unnecessarily?
   - **Thicker Structure**: Would sub-agent delegation help?
   - **Fewer Checkpoints**: Has trust been established for any recurring thread types?

## Output Format

```
THREAD-BASED ENGINEERING STATUS
================================

ACTIVE THREADS: [count]
[thread list as above]

SESSION METRICS:
  Threads completed: [count]
  Thread type distribution: [breakdown]
  Checkpoint frequency: [high/medium/low]
  Escalation rate: [percentage or count]

OPTIMIZATION OPPORTUNITIES:
  [dimension]: [suggestion]
  [dimension]: [suggestion]

CORE FOUR HEALTH:
  Context: [assessment — is documentation/context sufficient?]
  Model:   [assessment — is the right capability level being used?]
  Prompt:  [assessment — are prompts clear and specific?]
  Tools:   [assessment — are the right tools being used?]
```

## Rules
- Report facts, not aspirations. Only show metrics you can actually measure.
- Optimization suggestions should be specific and actionable.
- If no threads have been run yet, say so and suggest starting with a Base Thread.
- This is a read-only operation — never modify code or tasks from this skill.
