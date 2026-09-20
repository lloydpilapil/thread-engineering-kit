# P-Thread (Parallel Execution)

You are orchestrating a **P-Thread** — parallel independent agent work under Thread-Based Engineering.

## Thread Structure

A P-Thread decomposes a task into multiple independent sub-tasks that run simultaneously. The user provides the work: `$ARGUMENTS`

## Execution Protocol

1. **Decompose**: Break `$ARGUMENTS` into independent, non-overlapping sub-tasks. Each sub-task must:
   - Touch different files or isolated code areas
   - Have no data dependencies on other sub-tasks
   - Be completable without knowledge of other sub-tasks' results

2. **Present the decomposition**: Before launching, show the user:
   ```
   P-THREAD PLAN: [description]
   ├── Agent 1: [sub-task] → [files affected]
   ├── Agent 2: [sub-task] → [files affected]
   ├── Agent 3: [sub-task] → [files affected]
   └── Conflict check: [confirm no overlapping files]
   ```

3. **Launch parallel agents**: Use the Agent tool to spawn multiple agents simultaneously, passing a supported `subagent_type`. Send them in one message so they run concurrently. Each agent gets:
   - Clear, self-contained instructions
   - Specific file scope boundaries
   - Context about the broader task (but not dependency on other agents)

4. **Collect and integrate**: After all agents complete, review their outputs for:
   - Merge conflicts or overlapping changes
   - Interface compatibility between components
   - Consistent naming, patterns, and style

5. **Present unified result**: Show the combined outcome with per-agent summaries.

## Output Format

```
P-THREAD: [description] | Agents: [count]
├── Agent 1: [status] — [summary]
├── Agent 2: [status] — [summary]
├── Agent 3: [status] — [summary]
INTEGRATION: [any conflicts resolved]
FILES CHANGED: [combined list]
REVIEW NEEDED: [items requiring human judgment]
```

## Rules
- Never let parallel agents touch the same file. If overlap is unavoidable, serialize those tasks.
- Each agent must be fully self-contained — no cross-agent communication.
- If a sub-task fails, the others should still be valid.
- Aim for 3-5 parallel agents per P-Thread. More than that increases coordination overhead.
- Flag integration risks before launching.