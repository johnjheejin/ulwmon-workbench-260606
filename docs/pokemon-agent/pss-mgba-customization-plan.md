# `pss-mgba` Customization Plan

## Purpose

Adapt `pss-mgba` into a version that supports:

- English-ROM-first baseline work and Korean-ROM-aware experimentation
- milestone oracles
- operator-visible monitoring
- bounded autonomy modes
- LazyCodex-style evidence-driven workflow
- read-heavy, write-minimal emulator leverage
- progress-oriented speed experimentation

## High-level strategy

Do not rewrite everything.
Start from the current strengths of `pss-mgba` and add a thin project layer on top.

The repo already has:

- control supervision
- observation injection
- stuck memory
- milestone tracking
- traces
- viewer support
- metrics server

That means the right move is not a rebuild.
It is a focused adaptation.

## Priority areas

## Priority 1 — Korean ROM validation path

### Why
The biggest technical uncertainty is RAM/state compatibility.

### What to inspect or modify first

- `src/pokemon-state.ts`
- `src/pokemon-milestones.ts`
- any milestone logic that assumes trustworthy RAM fields

### Near-term goal
Support three explicit modes:

- `state-first`
- `mixed`
- `visual-first`

### Recommendation
If Korean ROM state is shaky, do not delete RAM support.
Instead, degrade gracefully toward mixed or screenshot-first verification.

## Priority 2 — Oracle-aware milestones

### Why
Current milestone tracking is useful, but project success should be based on explicit verification.

### What to add
A project layer that records milestone verdicts using:

- RAM/state oracle when trustworthy
- screenshot oracle when clearer
- trace oracle for post-run review
- human oracle during early development

### Recommendation
Do not overload the internal milestone tracker.
Keep the current tracker lightweight and add explicit oracle evaluation as a separate layer.

## Priority 3 — Bounded autonomy modes

### Why
The current loop is intentionally infinite.
That is fine for a harness, but not ideal for controlled experiments.

### What to add
Explicit run modes such as:

- `bringup`
- `milestone-attempt`
- `exploratory`
- `long-run`

### Behavior differences
Each mode can vary:

- max runtime
- max turns
- stop/review conditions
- alert thresholds
- evidence requirements

## Priority 4 — Emulator leverage policy

### Why
You want to use emulator-native strengths to move faster without collapsing the task into cheating.

### What to emphasize

- read-only memory introspection
- emulator status reads
- compact derived state
- careful speed-up experiments
- explicit distinction between clean baseline and fast research mode

### What to avoid

- memory writes that shortcut progress
- hidden state edits
- acceleration that destroys observation quality or invalidates timing assumptions

## Priority 5 — Operator-facing monitoring

### Why
You want autonomy that is visible and diagnosable.

### What to surface clearly
- run id
- turn number
- current/furthest milestone
- last action
- supervisor count
- stuck count
- RAM availability
- progress stall time
- health color or status

### Recommendation
Do not start with a fancy dashboard.
First create a reliable health-summary block and make sure it is truthful.

## Priority 6 — Experiment workflow layer

### Why
You want a LazyCodex-style workflow, not just raw runs.

### What to add outside the core harness
- task templates
- experiment ledger
- milestone oracle definitions
- baseline config notes

This can stay mostly in docs at first.

## Suggested implementation order

## Step 1 — Bring-up, no code changes yet

- verify the current repo runs
- verify bridge + screenshot + control
- inspect current traces and metrics
- identify which signals are already enough for monitoring

## Step 2 — Add explicit health summary

Create a small status summary that can be printed or logged periodically.

Initial fields:

- alive/dead
- turn
- current milestone
- furthest milestone
- last action
- stuck events
- supervisor interventions
- RAM available/unavailable
- recommendation

## Step 3 — Add autonomy modes

Introduce mode-specific stopping/review behavior.

Suggested first implementation:

- environment variable or config flag
- simple switch in the main loop
- different stop/review thresholds per mode

## Step 4 — Add oracle recording layer

Record milestone verdicts separately from raw milestone tracker output.

This can begin as a markdown or JSON artifact per run.

## Step 5 — Add Korean-ROM state validation notes

Document which RAM fields are confirmed trustworthy, uncertain, or broken.
This should become part of baseline configuration.

## Concrete first code-touch candidates

If you start editing code, look here first:

### `src/index.ts`
Best place to:

- introduce bounded run modes
- emit periodic health summaries
- record higher-level experiment metadata

### `src/pokemon-state.ts`
Best place to:

- add ROM-awareness or compatibility notes
- separate trustworthy vs untrusted state fields

### `src/pokemon-milestones.ts`
Best place to:

- keep lightweight internal milestone scoring
- avoid overloading it with project-specific verification complexity

### `src/run-metrics.ts`
Best place to:

- expose additional monitoring signals
- define health-oriented aggregates

### `src/viewer-*`
Best place to:

- surface operator-facing run summaries
- add milestone and alert visibility

## Recommended non-code additions first

Before editing code, create and use:

- `bringup-checklist.md`
- `milestone-oracles.md`
- `experiment-ledger.md`
- `task-template.md`

This reduces random coding.

## Success definition for customization

Customization is successful when the system is:

- still compatible with upstream mental model
- easier to monitor live
- clearer to evaluate after a run
- safer to use with Korean-ROM uncertainty
- more disciplined about milestone verification

## What not to do

Avoid these mistakes:

- rewriting the runtime loop too early
- mixing milestone scoring with heavyweight oracle logic everywhere
- adding flashy dashboards before trustworthy signals exist
- assuming Korean ROM state is correct without validation
- treating long runs as progress when monitoring is weak

## My recommendation

The first adaptation pass should feel incremental, not revolutionary.

Use this rule:

> add visibility and verification before adding more autonomy.

That will keep the project honest.
