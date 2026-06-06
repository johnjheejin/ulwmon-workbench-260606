# Auto-Review Loop

This document defines the project's default execution rhythm.
The goal is to let work continue smoothly while keeping every step reviewable, legible, and reversible.

## Purpose

Turn the project into a loop that feels like:

- plan the next bounded task
- run it
- review it automatically
- record the result
- generate the next task

In short:

> plan -> run -> review -> record -> continue

## Why this matters

Without a review loop, autonomous work tends to become:

- noisy
- overly optimistic
- hard to compare
- hard to trust

The auto-review loop is how the project avoids drifting into "busy failure".

## Core loop

## Step 1 — Select task

Choose exactly one meaningful bounded task.

Examples:

- validate emulator bridge
- validate RAM map plausibility
- reach player-control milestone
- leave house from a controlled start state
- test a faster emulator-speed mode

### Output
A task block created from `task-template.md`.

## Step 2 — Freeze fixed conditions

Before running, write down:

- ROM
- repo version / commit
- model
- prompt version
- action vocabulary
- autonomy mode
- speed mode
- oracle

### Rule
If fixed conditions are not written down, the run is not comparable.

## Step 3 — Run bounded experiment

Execute the task with a predefined budget.

Possible budgets:

- 3-minute bring-up run
- 5-minute milestone attempt
- 10-minute exploratory run
- N turns only

### Rule
No open-ended run for a new change.
Use bounded runs first.

## Step 4 — Collect evidence automatically

For each run, collect:

- run id
- screenshots
- trace/events
- milestone state
- health summary
- supervisor counts
- stuck counts
- last action summary
- verdict candidate

### Rule
Evidence should exist before any success claim is made.

## Step 5 — Review the run

This is the heart of the loop.

The reviewer asks:

### Health questions

- Did the bridge stay alive?
- Did the system keep observing?
- Did actions continue executing?
- Did the harness remain healthy enough?

### Behavior questions

- Was the agent stuck in repetition?
- Did supervisor interventions spike?
- Did the model behave coherently?
- Did the environment appear readable?

### Progress questions

- Was the milestone reached?
- Was there real forward movement?
- Was the result stable or just lucky?

### Validity questions

- Did the oracle actually support the claim?
- Was this comparable to the intended baseline?
- Did acceleration invalidate interpretation?

## Step 6 — Emit verdict

Every review ends in exactly one verdict:

- `VERIFIED`
- `FAILED`
- `INCONCLUSIVE`

### VERIFIED
Use only when the evidence and oracle support the completion claim.

### FAILED
Use when the objective was not met or the failure mode is clear enough to reject the change.

### INCONCLUSIVE
Use when evidence quality is too weak to trust either success or failure.

## Step 7 — Record the decision

Record the outcome in:

- `experiment-ledger.md`
- run notes or batch notes if needed
- git commit if project files changed

### Rule
No important run should disappear into chat history only.

## Step 8 — Generate the next move

Based on the verdict:

### After VERIFIED
Choose one of:

- promote to baseline
- widen the milestone
- test reproducibility
- compare speed modes

### After FAILED
Choose one of:

- adjust prompt
- adjust supervisor
- improve observation
- improve monitoring
- reduce task scope

### After INCONCLUSIVE
Choose one of:

- improve oracle
- improve logging
- rerun with cleaner conditions
- shorten the experiment

## Auto-review checklist

Use this compact review block after each run.

```md
## Auto-review
- task:
- run id:
- health: green / yellow / red
- milestone verdict:
- oracle verdict:
- repetition/stuck verdict:
- monitoring verdict:
- overall verdict: VERIFIED / FAILED / INCONCLUSIVE
- keep / revert / branch:
- next action:
```

## Review rubric

### Keep
Use when behavior improved clearly and the evidence is valid.

### Revert
Use when the change worsened reliability, visibility, or milestone performance.

### Branch
Use when the result is interesting but not clearly better than baseline.

## What should be automated first

If you want this loop to feel smooth, automate these summaries first:

1. run health summary
2. milestone summary
3. recent action summary
4. stuck / supervisor summary
5. suggested verdict candidate

This gives a very strong operator experience.

## What should remain human-reviewable

Keep humans involved for:

- ambiguous milestone completion
- oracle disputes
- acceleration validity questions
- baseline promotion decisions

## Recommended operating rhythm

### For bring-up work
- short run
- quick review
- frequent small commits

### For milestone work
- bounded run
- verdict required
- ledger update required

### For monitoring work
- compare readability before/after
- prioritize truthful signals over fancy presentation

### For acceleration work
- verify that faster mode preserves interpretability before trusting results

## Project standard

A task is not done when the run stops.
A task is done when:

1. evidence exists
2. review is completed
3. verdict is explicit
4. the next action is chosen

That is the operating definition of progress.
