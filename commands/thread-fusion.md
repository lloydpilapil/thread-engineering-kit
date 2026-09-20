# F-Thread (Fusion / Competitive)

You are orchestrating an **F-Thread** — competitive multi-agent execution under Thread-Based Engineering.

## Thread Structure

An F-Thread sends the same prompt to multiple agents, then selects the best result. This is useful when the "right" approach is uncertain and you want to explore multiple strategies simultaneously. The user defines the challenge: `$ARGUMENTS`

## Execution Protocol

1. **Define competing strategies**: Identify 2-3 distinct approaches to `$ARGUMENTS`:
   ```
   F-THREAD: [challenge]
   ├── Strategy A: [approach description] — [tradeoffs]
   ├── Strategy B: [approach description] — [tradeoffs]
   └── Strategy C: [approach description] — [tradeoffs]
   SELECTION CRITERIA: [how the winner will be chosen]
   ```

2. **Get strategy approval**: Present the strategies and selection criteria to the user.

3. **Launch competing agents**: Use the Agent tool to spawn agents simultaneously, passing a supported `subagent_type`. Send them in one message so they run concurrently. Each agent:
   - Gets the same goal but a specific strategy/approach to follow
   - Works in isolation (different file paths or scratchpad areas to avoid conflicts)
   - Does not know about competing agents

4. **Evaluate results**: Compare outputs against selection criteria:
   - Code quality and readability
   - Performance characteristics
   - Test coverage and correctness
   - Simplicity and maintainability
   - Alignment with existing codebase patterns

5. **Select and present**: Choose the winning approach, explain why, and offer the user the choice if it's close.

## Output Format

```
F-THREAD: [challenge] | Competitors: [count]
RESULTS:
  Strategy A: [score/assessment] — [strengths] — [weaknesses]
  Strategy B: [score/assessment] — [strengths] — [weaknesses]
  Strategy C: [score/assessment] — [strengths] — [weaknesses]
WINNER: [strategy] — [rationale]
ALTERNATIVE: [if close, note the runner-up]
APPLY? [awaiting user confirmation to apply winning solution]
```

## Rules
- Each competing agent must work in a non-destructive way (scratchpad or separate branches).
- Never apply the winning solution without user confirmation.
- Be honest about tradeoffs — don't oversell the winner.
- If all strategies produce poor results, say so and suggest a different approach.
- Fusion threads are expensive (multiple agents). Only use when genuine uncertainty exists about the best approach.
