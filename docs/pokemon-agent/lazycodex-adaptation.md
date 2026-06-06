# Applying the LazyCodex Concept to a Pokémon Agent Project

## Why this concept fits

LazyCodex is presented as a harness for complex codebases with four strong themes:

- project memory
- planning before execution
- durable execution state
- verified completion instead of optimistic claims

Those ideas map surprisingly well to a long-horizon Pokémon agent project.
In fact, they may matter even more here, because gameplay agents fail in subtle, repetitive, and misleading ways.

## The core translation

LazyCodex for code work says:

> memory + plan + execute + verify

For a Pokémon-playing agent harness, the direct translation is:

> remember the project state + plan milestone work + run bounded experiments + verify milestone completion with evidence

That should become the project's operating model.

## The most important mindset shift

Do **not** treat a run as successful because it looked promising.
Treat it as successful only when an external or explicit verification step confirms a milestone.

In other words:

- not "the agent seemed smarter"
- not "it probably left the house"
- not "the model sounded confident"

But instead:

- verified map change
- verified position change
- verified screenshot state
- verified milestone record
- verified run trace evidence

This is the single most useful LazyCodex idea to import.

## The adapted system design

## 1. Project memory

In LazyCodex, memory survives across work.
For this Pokémon project, memory should mean:

- ROM identity and caveats
- current working harness
- known failure modes
- known good prompts
- known bad prompts
- action timing assumptions
- milestone definitions
- run summaries
- experiment decisions (keep / revert / branch)

### What should hold this memory

- `docs/pokemon-agent/strategy.md`
- `docs/pokemon-agent/setup-notes.md`
- `docs/pokemon-agent/experiment-playbook.md`
- a future experiment log directory
- trace artifacts from the harness itself

### Recommendation

Create a habit where every meaningful experiment updates memory.
If it is not written down, it does not count as learned.

## 2. Plans before edits

LazyCodex emphasizes planning before product code changes.
For this project, this should become:

- define the milestone
- define the fixed conditions
- define the variable under test
- define the evidence required for success
- only then run the experiment or modify the harness

### Good examples

- "Make house exit reliable from save state A"
- "Validate whether Korean ROM breaks map-id reads"
- "Reduce repeated movement loops without lowering milestone rate"

### Bad examples

- "Make the AI better"
- "Improve navigation somehow"
- "Try a bunch of prompt tweaks"

### Recommendation

Treat each milestone or harness change as a mini plan with:

- purpose
- success condition
- evidence requirement
- rollback condition

## 3. Durable execution state

LazyCodex talks about durable state that survives across turns.
For your project, this should exist at two levels.

### Level A — in-run durable state

Inside a live run:

- recent actions
- stuck memory
- current milestone
- current run id
- current turn number
- current experiment id

`pss-mgba` already does a lot of this well.

### Level B — cross-run durable state

Across many runs:

- baseline configuration
- known stable control settings
- milestone history
- regression notes
- ROM-specific findings
- prompt versions
- supervisor versions

This is where many hobby projects fall apart.
They have live runs, but no durable project memory.

### Recommendation

Keep a durable experiment ledger.
A change is not "real" until it has an entry in the ledger.

## 4. Verified completion

This is the biggest concept to import.

LazyCodex has the idea that completion claims must be verified by an oracle.
For this Pokémon project, the equivalent is:

> every milestone needs an oracle.

## What is an oracle here?

An oracle is the rule or system that decides whether a milestone is actually complete.

Examples:

### Oracle type A — RAM/state oracle

Useful when state is trustworthy.

Examples:

- map ID changed from house to outdoor map
- player coordinates entered a target region
- battle flag became true then false

### Oracle type B — screenshot oracle

Useful when RAM is unavailable or suspicious.

Examples:

- screenshot clearly matches outdoor scene
- target door or building transition is visible
- a known UI or map landmark is present

### Oracle type C — trace oracle

Useful for experiment verification.

Examples:

- events show action + resulting observation sequence
- milestone tracker advanced
- viewer trace contains the expected transition

### Oracle type D — human oracle

Useful early in development.

Examples:

- human checks the final screenshot for milestone completion
- human confirms the state field is believable

The ideal path is:

1. human oracle first
2. semi-automatic oracle next
3. automated oracle later

## A Pokémon version of the LazyCodex loop

Here is the adapted loop:

1. choose a milestone or harness problem
2. write a short plan
3. define the oracle and evidence
4. run bounded experiments
5. review the evidence
6. mark `verified`, `failed`, or `inconclusive`
7. update project memory
8. only then move to the next task

That is the gameplay-agent equivalent of a verified work loop.

## What “verified completion” should mean in practice

For this project, every serious task should end in one of these states:

- `VERIFIED` — milestone reached with agreed evidence
- `FAILED` — objective not reached, failure mode understood enough to log
- `INCONCLUSIVE` — evidence insufficient, rerun or improve oracle

Avoid fuzzy endings like:

- "seems okay"
- "probably works"
- "looked better"

## Recommended task structure

For each task, write a small markdown block like this:

```md
# Task
Validate house-exit milestone on Korean ROM.

## Fixed conditions
- repo version:
- ROM:
- start state:
- model:
- action vocabulary:

## Variable under test
- prompt v2 with stronger anti-repetition language

## Completion oracle
- map transition detected OR
- final screenshot clearly outdoors

## Required evidence
- run id
- final screenshot path
- milestone record
- short verdict

## End state
- VERIFIED / FAILED / INCONCLUSIVE
```

This is simple and powerful.

## What parts of LazyCodex map best

### Best fit: planning discipline
Very strong fit.

### Best fit: verified completion
Extremely strong fit.

### Best fit: durable state
Strong fit.

### Medium fit: subagent orchestration
Useful later, especially for analysis, but not necessary on day one.

### Medium fit: specialist skills
Useful if you later split the system into navigation, dialog handling, battle handling, and experiment review skills.

### Weak fit: codebase-wide automation rituals
Some ideas transfer, but this is not fundamentally a code-editing loop.
The agent is interacting with a game, not only source files.

## My recommended Pokémon-LazyCodex principles

Adopt these as project rules:

### Rule 1 — No milestone without an oracle
If a milestone cannot be verified, it is not a proper milestone.

### Rule 2 — No experiment without a plan
Even a short plan is enough, but it must exist.

### Rule 3 — No learning without a written record
Update docs or logs after meaningful runs.

### Rule 4 — No prompt change without fixed conditions
Otherwise you do not know what changed.

### Rule 5 — No “done” without evidence
A completion claim must point to screenshots, state, or traces.

## Suggested project additions

To fully apply the concept, add these artifacts:

- `milestone-oracles.md`
- `experiment-ledger.md`
- `baseline-config.md`
- `task-template.md`

These will make the project feel much more like a serious harness and much less like a loose collection of runs.

## My practical recommendation

If you want the shortest useful version of LazyCodex for this project, make it this:

> Every meaningful change needs a plan, a bounded experiment, an oracle, and a written verdict.

That one sentence is enough to guide a lot of good decisions.
