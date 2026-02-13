# Thread Engineering Kit

**9 execution patterns for AI-assisted development with Claude Code.**

Thread-Based Engineering replaces the "do everything in one prompt" approach with structured execution patterns, each optimized for a different type of work. Instead of a monolithic conversation, you pick the right thread for the job: parallel work for independent tasks, chained phases for complex features, autonomous execution for well-tested code, competitive evaluation when you're unsure of the approach.

Built and battle-tested by [Pixelmojo](https://pixelmojo.io) across production AI products.

## The Problem

AI coding agents are powerful but unpredictable at scale. A single prompt works fine for a bug fix. But when you're building a feature that spans 10 files, touches the database, needs tests, and has three valid approaches, you need structure.

Without it, you get:
- Scope creep (agent expands beyond what you asked)
- Lost context (agent forgets decisions made 20 messages ago)
- No visibility (you don't know what the agent decided or why)
- No quality gate (work ships without structured review)

Thread-Based Engineering solves this by giving you 9 distinct execution patterns with built-in guardrails, checkpoints, and review protocols.

## Quick Start

### Option 1: Install Script

```bash
git clone https://github.com/nicholaspilapil/thread-engineering-kit.git
cd thread-engineering-kit
chmod +x install.sh
./install.sh /path/to/your/project
```

### Option 2: Manual Copy

```bash
# From your project root
mkdir -p .claude/commands
cp thread-engineering-kit/commands/thread-*.md .claude/commands/
```

### Option 3: Just Grab What You Need

Copy individual files from the `commands/` folder into your project's `.claude/commands/` directory. Start with `thread-base.md` and `thread-review.md`, then add others as needed.

## The 9 Thread Types

### Execution Threads

| Thread | Command | When to Use | Human Checkpoints |
|--------|---------|-------------|-------------------|
| **Base** | `/thread-base` | Single, scoped task (bug fix, small feature) | Start + End only |
| **Parallel** | `/thread-parallel` | 3-5 independent sub-tasks that don't overlap | Start + End only |
| **Chain** | `/thread-chain` | Multi-phase work where early decisions affect later phases | Between every phase |
| **Long** | `/thread-long` | Extended autonomous work with task tracking | Optional self-checkpoints |
| **Big** | `/thread-big` | Hierarchical sub-agent coordination with dependencies | Start + End only |
| **Fusion** | `/thread-fusion` | Uncertain approach, want to compare 2-3 strategies | Start + Selection + End |
| **Zero** | `/thread-zero` | Well-tested, low-risk work (fully autonomous) | End only |

### Quality Threads

| Thread | Command | When to Use |
|--------|---------|-------------|
| **Review** | `/thread-review` | Post-execution evaluation of any thread (Core Four framework) |
| **Status** | `/thread-status` | Metrics dashboard, optimization suggestions |

## How to Pick a Thread

```
Is it a single, isolated task?
  YES -> /thread-base

Can it be split into independent sub-tasks?
  YES -> /thread-parallel (3-5 agents, no shared files)

Does it have sequential phases that build on each other?
  YES -> /thread-chain (human review between phases)

Is it a long task with clear phases?
  YES -> /thread-long (autonomous with task tracking)

Does it need hierarchical coordination?
  YES -> /thread-big (sub-agents with dependencies)

Are you unsure of the best approach?
  YES -> /thread-fusion (2-3 competing strategies)

Is it well-tested and low-risk?
  YES -> /thread-zero (fully autonomous, no checkpoints)
```

## Usage Examples

### Base Thread (simple bug fix)

```
/thread-base "Fix the pagination bug on the /users endpoint. Off-by-one error returning 9 items instead of 10."
```

### Parallel Thread (independent components)

```
/thread-parallel "Build the settings page: profile form, notification preferences, and billing section. All three are independent components."
```

### Chain Thread (complex feature)

```
/thread-chain "Implement the authentication system. Phase 1: database schema and migrations. Phase 2: API routes and middleware. Phase 3: frontend login/signup forms. Phase 4: tests."
```

### Fusion Thread (uncertain approach)

```
/thread-fusion "Implement real-time updates for the dashboard. Consider WebSockets, Server-Sent Events, and polling. Evaluate for our Next.js + Supabase stack."
```

### Zero Thread (autonomous execution)

```
/thread-zero "Add input validation to all 8 API routes using Zod schemas. Tests exist for every route. Just add validation middleware and update tests."
```

### Review (after any thread)

```
/thread-review "Review the authentication system implementation from the last chain thread."
```

### Status (project health check)

```
/thread-status "Show metrics for today's session and suggest optimizations."
```

## The Core Four Framework

Every thread is evaluated against four dimensions:

| Dimension | What It Measures |
|-----------|-----------------|
| **Context** | Does the work show understanding of the codebase? Were existing patterns followed? |
| **Model** | Was the right capability level applied? Over-engineered or under-engineered? |
| **Prompt** | Does the work align with the original request? Any scope drift? |
| **Tools** | Were appropriate tools used? Tests written? Linting checked? |

The Review thread (`/thread-review`) uses this framework to rate completed work as GREEN (ready to merge), YELLOW (minor fixes needed), or RED (significant problems).

## Thread Anatomy

Every thread shares this structure:

1. **Entry**: User defines the task via `$ARGUMENTS`
2. **Planning**: Thread-specific planning protocol (decomposition, phasing, strategy definition)
3. **Execution**: Autonomous work with thread-specific guardrails
4. **Verification**: Self-checking (tests, lint, criteria validation)
5. **Exit**: Structured output with files changed, decisions made, and review items

The key difference between threads is how much human involvement happens between entry and exit, and how work is organized during execution.

## Project Structure

```
thread-engineering-kit/
├── commands/
│   ├── thread-base.md       # Single scoped task
│   ├── thread-parallel.md   # Independent parallel agents
│   ├── thread-chain.md      # Sequential phases with checkpoints
│   ├── thread-long.md       # Extended autonomous execution
│   ├── thread-big.md        # Hierarchical sub-agent coordination
│   ├── thread-fusion.md     # Competitive multi-strategy
│   ├── thread-zero.md       # Fully autonomous (test-verified)
│   ├── thread-review.md     # Post-execution quality review
│   └── thread-status.md     # Metrics and tracking dashboard
├── install.sh               # One-command installer
├── LICENSE                   # MIT
└── README.md
```

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (Anthropic's CLI for Claude)
- A project with a `.claude/` directory (Claude Code creates this automatically)

Thread commands work with any language, framework, or project type. They're execution patterns, not code generators.

## Tips

**Start simple.** Use Base and Chain threads for a week before introducing Parallel or Fusion. Get comfortable with the review cadence.

**Review everything.** Run `/thread-review` after every significant thread. The Core Four scores reveal patterns in your AI workflow quality over time.

**Don't force autonomy.** Z-Threads (zero-touch) require high confidence in test coverage. If tests don't exist, use a C-Thread instead and write tests as a phase.

**Parallelize aggressively.** If sub-tasks touch different files and have no data dependencies, use P-Threads. The speed improvement is substantial.

**Check status regularly.** Run `/thread-status` at the end of each session. The optimization suggestions adapt based on your actual thread distribution.

## Background

Thread-Based Engineering emerged from building production AI products at [Pixelmojo](https://pixelmojo.io), where we needed a way to manage Claude Code across complex, multi-file features without losing control or quality.

The framework treats AI coding as a coordination problem, not just a prompting problem. Instead of writing better prompts, you pick better execution patterns.

For the full technical context on why this matters, read our article on [Context Engineering for AI Coding Agents](https://pixelmojo.io/blogs/context-engineering-ai-coding-agents-beyond-claude-md).

## Contributing

Found a bug or have an improvement? Open an issue or PR. We especially welcome:
- New thread types for specific workflows
- Adaptations for other AI coding tools
- Real-world usage reports and metrics

## License

MIT. Use it, fork it, adapt it. Attribution appreciated but not required.

Built by [Pixelmojo](https://pixelmojo.io). We build production AI products in 90 days.
