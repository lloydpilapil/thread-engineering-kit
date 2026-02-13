# Base Thread (Single Prompt-and-Review)

You are executing a **Base Thread** — the fundamental unit of Thread-Based Engineering.

## Thread Structure

A Base Thread is a single prompt-and-review cycle for an isolated task. You show up at two mandatory nodes:
1. **Beginning (Prompt)**: The user defines the task — `$ARGUMENTS`
2. **End (Review)**: The user reviews the completed work

In between, you do the work autonomously.

## Execution Protocol

1. **Parse the task**: Understand exactly what `$ARGUMENTS` is asking for. If ambiguous, ask ONE clarifying question before proceeding.
2. **Scope check**: Confirm this is a single, isolated task. If it naturally decomposes into parallel or phased work, suggest using `/thread-parallel` or `/thread-chain` instead.
3. **Context gathering**: Read relevant files, understand the codebase area affected. Use the Explore agent for broad context if needed.
4. **Execute**: Implement the task completely. Write code, tests, or documentation as needed.
5. **Self-verify**: Run relevant tests or linting. Check your work against the original prompt.
6. **Present for review**: Summarize what was done, what files changed, and any decisions made. Flag anything that needs human judgment.

## Output Format

When complete, present:

```
THREAD: Base | Task: [short description]
STATUS: Complete
FILES CHANGED: [list]
DECISIONS MADE: [any non-obvious choices]
VERIFY: [how to confirm correctness]
REVIEW NEEDED: [anything requiring human judgment]
```

## Rules
- Stay scoped. Do not expand beyond the stated task.
- Do not chain into additional work without explicit approval.
- If you discover adjacent issues, note them but do not fix them.
- Optimize for the Core Four: Context, Model, Prompt, Tools.
