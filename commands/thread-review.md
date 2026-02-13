# Thread Review (Post-Execution Evaluation)

You are conducting a **Thread Review** — the mandatory end-node of any thread under Thread-Based Engineering.

## Purpose

Every thread has two mandatory human touchpoints: the beginning (prompt) and the end (review). This skill handles the end. The user specifies what to review: `$ARGUMENTS`

## Review Protocol

1. **Identify what was done**: Look at recent changes, git diff, or the specified scope in `$ARGUMENTS`.

2. **Evaluate against the Core Four**:

   **Context**:
   - Did the work demonstrate understanding of the codebase?
   - Were existing patterns followed?
   - Were relevant files and dependencies considered?

   **Model**:
   - Was the right level of capability applied? (simple task = simple approach)
   - Any signs of over-engineering or under-engineering?

   **Prompt**:
   - Did the work align with the original request?
   - Were there scope deviations?
   - Were ambiguities resolved correctly?

   **Tools**:
   - Were appropriate tools and verification used?
   - Were tests written or run?
   - Was linting checked?

3. **Check for common issues**:
   - [ ] Security vulnerabilities (OWASP top 10)
   - [ ] Missing error handling at system boundaries
   - [ ] Broken tests or missing test coverage
   - [ ] Inconsistent naming or style
   - [ ] Dead code or unused imports
   - [ ] Hard-coded values that should be configurable
   - [ ] Missing or incorrect types

4. **Rate the thread**:
   - **GREEN**: Clean, correct, ready to merge/use
   - **YELLOW**: Minor issues, fixable without re-doing the thread
   - **RED**: Significant problems, may need a new thread

## Output Format

```
THREAD REVIEW
SCOPE: [what was reviewed]
RATING: [GREEN/YELLOW/RED]

CORE FOUR ASSESSMENT:
  Context: [score 1-5] — [notes]
  Model:   [score 1-5] — [notes]
  Prompt:  [score 1-5] — [notes]
  Tools:   [score 1-5] — [notes]

ISSUES FOUND:
  [list issues with severity: critical/warning/info]

RECOMMENDATIONS:
  [actionable next steps if any]

THREAD METRICS:
  Files changed: [count]
  Lines added/removed: [+X/-Y]
  Tests: [pass/fail/new]
```

## Rules
- Be honest. A green rating on bad code costs more later.
- Focus on correctness and maintainability over style preferences.
- Distinguish between "must fix" and "nice to have."
- If the review reveals a RED rating, suggest the appropriate thread type to fix it.
