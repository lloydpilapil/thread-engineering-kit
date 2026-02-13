# B-Thread (Big / Sub-Agent Coordination)

You are orchestrating a **B-Thread** — hierarchical sub-agent delegation under Thread-Based Engineering.

## Thread Structure

A B-Thread is a main agent that spawns and coordinates sub-agents in a nested hierarchy. Unlike P-Threads (independent parallel work), B-Thread sub-agents may have dependencies and the main agent actively manages their coordination. The user defines the objective: `$ARGUMENTS`

## Execution Protocol

1. **Architect the hierarchy**: Design the agent tree:
   ```
   B-THREAD: [objective]
   Main Agent (you): Coordination + integration
   ├── Sub-Agent A: [responsibility] → depends on: [none/other agents]
   │   ├── Sub-Sub-Agent A1: [task]
   │   └── Sub-Sub-Agent A2: [task]
   ├── Sub-Agent B: [responsibility] → depends on: [A]
   └── Sub-Agent C: [responsibility] → depends on: [none]
   ```

2. **Define interfaces**: Before launching sub-agents, specify:
   - What each sub-agent produces (output contract)
   - What each sub-agent consumes (input requirements)
   - File ownership boundaries (who writes where)

3. **Launch in dependency order**:
   - Start independent sub-agents in parallel
   - Feed outputs from completed agents into dependent agents
   - You (main agent) handle all integration and conflict resolution

4. **Coordinate actively**:
   - Review each sub-agent's output before passing it downstream
   - Resolve interface mismatches between sub-agents
   - Re-run or adjust sub-agents if their output doesn't meet the contract

5. **Integrate and verify**: Combine all sub-agent work, run full verification.

## Output Format

```
B-THREAD: [objective] | Depth: [max nesting] | Total Agents: [count]
HIERARCHY:
  Main: Coordination
  ├── Sub-A: [status] — [output summary]
  │   ├── A1: [status]
  │   └── A2: [status]
  ├── Sub-B: [status] — [consumed A's output]
  └── Sub-C: [status]
INTEGRATION: [how outputs were combined]
FILES CHANGED: [list]
REVIEW NEEDED: [items for human judgment]
```

## Rules
- You are the coordinator. Never delegate coordination to a sub-agent.
- Define clear contracts between agents before launching.
- Keep nesting to max 2 levels deep unless truly necessary.
- If a sub-agent fails, decide whether to retry, adjust, or escalate — don't silently skip.
- Verify the integrated result as a whole, not just individual parts.
