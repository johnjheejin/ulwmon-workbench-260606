# Experiment Playbook

This file is designed to keep experiments readable, comparable, and easy to repeat.

## Rule 1: change one important thing at a time

A run is hard to interpret if you change:

- prompt
- model
- action timing
- observation fields
- ROM
- save state

all at once.

Change one main variable per experiment.

## Rule 2: define milestones before the run

A run without a predefined success condition is storytelling, not evaluation.

## Rule 3: keep short runs early

For early development, prefer many short runs over one heroic long run.

Examples:

- 3-minute run for input reliability
- 5-minute run for movement stability
- 10-minute run for early milestone attempts

## Suggested milestone set for first experiments

### Milestone set M0 — harness health

- emulator launches
- screenshot captured
- action executes
- no crash

### Milestone set M1 — player control

- intro advances
- player control reached
- one-tile movement works

### Milestone set M2 — house exit

- navigate bedroom
- find stairs/door
- leave house

### Milestone set M3 — outdoor navigation

- move outdoors without getting stuck in a loop
- reach a target tile or region
- enter a target building or trigger a target interaction

## Minimal run record template

Use one markdown file per experiment day or per run batch.

```md
# Experiment Batch: YYYY-MM-DD

## Goal
Short description of what this batch is testing.

## Fixed conditions
- ROM:
- Emulator:
- Start state/save:
- Action vocabulary:
- Prompt version:
- Model:

## Variable under test
- Example: shorter settle time after directional movement

## Runs

### Run 01
- Duration:
- Milestone reached:
- Failed because:
- Notable behavior:
- Token cost (if tracked):
- Tool errors:
- Same-action streak max:
- Stuck events:
- Verdict:

### Run 02
...

## Summary
- What improved:
- What regressed:
- Keep or revert:
- Next test:
```

## Recommended metrics

You do not need all of these on day one, but this is the right direction.

### Reliability metrics

- crash/no crash
- tool error rate
- invalid action count
- supervisor intervention count

### Efficiency metrics

- tokens per turn
- average turn duration
- total steps to milestone

### Behavior metrics

- same-action streak max
- unique tiles visited
- repeated failed edge count
- observe-before-act ratio

### Progress metrics

- highest milestone reached
- time to milestone
- milestone consistency across runs

## Failure taxonomy

Label failures consistently.

Suggested labels:

- `INPUT_TIMING` — action duration or settle timing wrong
- `STATE_MISREAD` — observation did not reflect reality
- `MODE_CONFUSION` — dialog/menu/overworld confusion
- `REPETITION_LOOP` — same behavior repeated uselessly
- `TRANSITION_ERROR` — acted during fade/loading/black screen
- `ROM_MISMATCH` — translated ROM or variant broke assumptions
- `PROMPT_FAILURE` — poor decision despite correct state and tools
- `HARNESS_BUG` — bug in glue code, logging, or supervisor

This helps later analysis much more than vague notes.

## Supervisor recommendations

A lightweight supervisor should be allowed to:

- reject unsafe actions
- normalize movement to one tile
- insert waits after actions
- block actions during transitions
- record stuck edges

A lightweight supervisor should usually NOT:

- solve the game for the agent
- inject hidden pathfinding unless explicitly part of the experiment
- manipulate emulator state invisibly

## Prompt recommendations

Keep the prompt compact and stable.

Prompt should emphasize:

- current mode (overworld, battle, dialog, menu)
- immediate local goal
- recent failed actions
- available action list
- rule: choose exactly one useful action

Prompt should avoid:

- giant lore dumps
- too many speculative instructions
- hidden chains of multiple actions

## Good early experiment sequence

1. action timing only
2. observation summary only
3. prompt wording only
4. repetition/stuck guard only
5. combined prompt + guard refinement
6. model comparison

## Decision rubric: keep, revert, or branch

After each experiment, ask:

1. Did milestone performance improve?
2. Did reliability improve?
3. Did behavior become less pathological?
4. Did cost stay acceptable?

If only cost improved but behavior worsened, revert.
If behavior improved but cost rose moderately, often keep.
If results are mixed and interesting, branch.

## First serious goal recommendation

Do not use "beat the game" as the first serious goal.
Use:

> reliably reach an early navigation milestone from a controlled start state.

This is small enough to iterate quickly and large enough to expose real failures.
