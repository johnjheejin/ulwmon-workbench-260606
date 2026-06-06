# Strategy for Building a Pokémon-Playing Agent Harness

## Executive summary

If the goal is to make steady progress without drowning in complexity, use this order:

1. **Prove control** — confirm the emulator can be observed and controlled.
2. **Prove state** — identify the smallest reliable state representation.
3. **Constrain actions** — reduce the action space to safe, predictable primitives.
4. **Detect failure** — add repetition, stuck, and transition detection early.
5. **Measure progress** — define milestones before doing ambitious runs.
6. **Swap models later** — do not blame the model for harness failures.

The central idea:

> In long-horizon game agents, harness quality matters more than model cleverness.

## What to optimize for

### Good optimization targets

- reproducibility
- observability
- iteration speed
- failure visibility
- easy comparison between runs
- progress velocity when it does not destroy interpretability

### Bad optimization targets (at the start)

- full-game completion
- large prompt complexity
- clever autonomous planning systems
- many tools with overlapping meanings
- beautiful architecture before the loop works

## Recommended project phases

## Phase 0 — Environment truth

Goal: confirm the environment is real and controllable.

You should be able to answer yes to all of these:

- Can I launch the ROM consistently?
- Can I capture screenshots on demand?
- Can I issue one button press reliably?
- Can I issue one movement step reliably?
- Can I tell when the game is in a loading or black frame?
- Can I stop and restart experiments cleanly?

If any answer is no, do not move on.

## Phase 1 — Minimal closed loop

Goal: one full observe-think-act cycle.

Inputs:

- screenshot
- optional RAM-derived fields
- recent action history

Outputs:

- exactly one bounded action

Important constraint:

- one turn should produce one meaningful action only

Why:

- debugging is much easier
- attribution of failure is cleaner
- run metrics become interpretable

## Phase 2 — Stable action vocabulary

Use a tiny action vocabulary first.

Suggested starting set:

- move_up_one_tile
- move_down_one_tile
- move_left_one_tile
- move_right_one_tile
- press_a
- press_b
- wait_short

Delay anything fancier until basic motion works.

Avoid early support for:

- free-form hold durations
- complex macros
- menu combo sequences
- reset/reload tools exposed to the model

Those are useful for developers, but dangerous as model-facing tools.

## Phase 3 — State representation

Use the smallest state that improves decisions.

Recommended order:

1. screenshot only
2. screenshot + very small RAM subset
3. screenshot + RAM + derived labels
4. screenshot + RAM + derived labels + local memory

Useful derived fields:

- current map name/id
- tile position if reliable
- facing direction
- battle vs overworld
- dialog active or not
- menu active or not
- recently failed movement edge

Read-only memory introspection is strongly encouraged when it improves reliability and progress velocity.
Do not dump large raw memory slices into prompts unless you know why.

## Phase 4 — Failure handling before intelligence

Most runs fail in boring ways:

- same action repeated too many times
- pushing into walls
- speaking to nothing repeatedly
- acting during transitions
- confusing dialog/menu/world states

Add these before trying stronger models:

### Repetition guard

Track the last N actions and penalize or block long same-action streaks.

### Stuck detector

Detect when movement actions do not change position or visual state enough.

### Transition detector

If the screen is black, fading, or loading, wait rather than decide.

### Unsafe-action filter

If an action is nonsensical for the current mode, reject it.

Examples:

- do not try movement during text-only dialog
- do not press A repeatedly if the screen is clearly transitioning
- do not permit long directional holds if one-tile motion is the design

## Phase 5 — Milestones and evaluation

Do not evaluate success only by total completion.

Use milestone ladders such as:

### Milestone ladder A: very early game

1. boot successfully
2. dismiss intro / reach player control
3. leave bedroom
4. leave house
5. reach a specific outdoor tile
6. enter another building
7. trigger a key early dialog

### Milestone ladder B: navigation quality

1. no crashes
2. low tool error rate
3. low same-action streaks
4. reduced stuck count
5. increased unique tiles visited
6. consistent arrival at target region

### Milestone ladder C: agent quality

1. lower token cost for same outcome
2. fewer supervisor interventions
3. better recovery after failure
4. higher reproducibility across seeds/runs

## Phase 6 — Model experiments

Only after phases 0–5 are healthy should you compare models.

When comparing models, keep fixed:

- ROM
- emulator
- action vocabulary
- prompt structure
- timeout/wait settings
- starting state or save state
- milestone definitions

Otherwise the comparison is mostly noise.

## Recommended build path for your project

Given your current direction, this is the best practical path:

### Path A — Practical research harness

1. clone and inspect `pss-mgba`
2. get screenshots and button presses working
3. verify whether your Korean ROM breaks RAM assumptions
4. keep the first target small: leave house or reach a known tile
5. add run logging immediately
6. only then consider prompt or model improvements

### Path B — Cross-check with a simpler implementation

In parallel, inspect a smaller PyBoy-based project such as `ClaudePlaysPokemonStarter`.
Use it as a sanity check for:

- what is actually essential
- what complexity is optional
- what parts of `pss-mgba` are research infrastructure rather than core gameplay logic

This helps avoid cargo-culting complexity.

## Architecture recommendation

Split the system into four layers:

1. **Environment layer**
   - emulator
   - screenshot capture
   - RAM access
   - action execution

2. **Observation layer**
   - normalized screenshot
   - derived state
   - transition detection
   - compact summary for the model

3. **Decision layer**
   - prompt
   - tool schema / action schema
   - action selection

4. **Supervision layer**
   - stuck memory
   - guardrails
   - metrics
   - experiment records

This separation is useful because most failures are not "model failures".
They are often observation or supervision failures.

## What to avoid

- changing five things at once
- evaluating on uncontrolled starting states
- adding too many actions early
- assuming a translated ROM behaves exactly like the reference ROM
- overfitting prompt text before measuring failure modes
- trusting a single exciting run

## What success looks like after one week

A good first-week result is something like:

- one stable local harness
- one repeatable startup flow
- one compact observation format
- one safe action vocabulary
- one run log per experiment
- one milestone reached more than once

That is real progress.
It is much better than one lucky chaotic run.

## Suggested next action

If you want to move efficiently, the immediate next step is:

> create a concrete experiment plan for the first three milestones and define what logs you will keep for each run.
