# `pss-mgba` Analysis Notes

Repository analyzed:

- URL: https://github.com/minpeter/pss-mgba
- Local clone: `external/pss-mgba`
- Observed commit: `d466290`

## Bottom-line assessment

`pss-mgba` is a serious local research harness, not a toy demo.
It is opinionated in exactly the ways that matter for long-horizon agent work:

- strict action bounding
- repeated observation injection
- supervisor-controlled emulator actions
- stuck memory
- milestone tracking
- run traces and token metrics
- local viewer and observability support

For your purposes, this is a very strong base **if** you want a measurement-oriented system.
It is less ideal if your first priority is the smallest possible path to first movement.

## What the repo is optimized for

The repo is optimized for:

- controlled autonomous play on a live mGBA instance
- comparing experimental runs
- protecting the agent from unsafe or noisy control patterns
- separating harness-specific behavior from a generic runtime

It is not optimized for:

- minimal setup
- plug-and-play beginner onboarding
- broad ROM compatibility guarantees

## Top-level structure

Observed top-level files and folders:

- `README.md`
- `src/`
- `tests/`
- `web/`
- `docker-compose.grafana.yml`
- `observability/`

This tells us the project has three serious layers:

1. runtime/harness code
2. test coverage
3. local observability and viewer tooling

## Key source files

### `src/index.ts`

This is the orchestration entry point.

What it does:

- creates the model provider
- creates the mGBA HTTP client
- creates the control plane tools
- creates run-trace and metrics trackers
- starts the metrics server
- creates the runtime agent session
- loops forever turn by turn

Important design choices:

- repeated turn loop
- observation is injected before turn and after each step
- recent actions are tracked
- stuck memory is tracked
- milestones are tracked
- metrics are persisted continuously

Interpretation:
This file is the central nervous system of the harness.

### `src/runner.ts`

This file contains the objective prompt and supervised run streaming.

Important observations:

- the prompt is strongly constrained
- the agent is told to output exactly one `<action_plan>` block
- the agent is told to take exactly one useful action per turn
- the prompt explicitly discourages blind A-spam
- the system is designed for indefinite continuation rather than short demos

Interpretation:
The repo treats long-horizon consistency as more important than short flashy behavior.

### `src/observation.ts`

This file builds the observation payload.

Important observations:

- every observation contains status + optional Pokémon state + screenshot
- screenshots are injected as images, not only text descriptions
- recent actions and stuck memory are inserted into the text context
- red movement grid lines are explained to the model in the prompt text

Interpretation:
Observation is deliberately multimodal and compact.
This is a major strength.

### `src/pokemon-state.ts`

This file reads compact RAM-derived Pokémon state.

Current RAM fields include:

- map ID
- x/y position
- facing direction
- in-battle flag
- battle type/result

Important limitation:

- the address map is explicitly Pokémon Red oriented
- if RAM reads fail, the harness falls back to unavailable state

Interpretation:
This is exactly the file most likely to be sensitive to a translated Korean ROM.

### `src/supervisor.ts`

This is one of the most important files in the project.

What it does:

- normalizes directional movement to fixed duration (`12`)
- normalizes non-directional taps to fixed duration (`6`)
- rejects unsafe directional multi-holds
- waits a large post-action settle window (`200` frames)
- polls through black/loading frames

Interpretation:
This is the repo's biggest practical insight:

> do not let the model directly own raw emulator timing.

The supervisor turns fuzzy intent into deterministic control.
That is a big reason the project is credible.

### `src/stuck-memory.ts`

This file tracks repeated failed movement attempts.

Important observations:

- movement failures are tracked against context
- context prefers RAM-based position when available
- it falls back to screenshot hash when state is unavailable
- repeated failed attempts increment toward a stuck event
- recent recovery attempts are also recorded

Interpretation:
This is a strong design.
It gives the model memory of failure without requiring giant prompt history.

### `src/pokemon-milestones.ts`

This file scores coarse progress milestones.

Examples include:

- title menu handled
- new game started or resumed
- player control reached
- first map transition
- first dialogue completed
- first battle detected/completed

Interpretation:
This is a lightweight but very useful evaluation layer.
It is not full semantic understanding, but it is good enough for experiment comparison.

### `src/screenshot-image.ts`

This file:

- crops mGBA screenshots to Game Boy dimensions
- optionally overlays a red movement grid
- detects black/loading frames by pixel ratio

Interpretation:
This is another high-value file.
A lot of agent failures happen because the observation pipeline is sloppy.
This file is doing real work.

### `src/mgba-http.ts`

This is the emulator transport layer.

It exposes methods such as:

- `tap`
- `tapMany`
- `hold`
- `holdMany`
- `clear`
- `status`
- `read8`
- `screenshot`

Important note:
The client supports `loadFile` and `reset`, but model-facing tools intentionally do not expose them.

Interpretation:
Good separation of capability vs allowed agent action.

## Architecture summary

The project can be understood as four layers.

### 1. Emulator layer

- `mgba-http.ts`
- actual running mGBA instance

### 2. Observation layer

- `observation.ts`
- `pokemon-state.ts`
- `screenshot-image.ts`

### 3. Control / decision layer

- `runner.ts`
- `tools/`
- model instructions

### 4. Supervision / evaluation layer

- `supervisor.ts`
- `stuck-memory.ts`
- `pokemon-milestones.ts`
- `run-metrics.ts`
- trace/viewer files

This is a good architecture.

## What looks especially strong

### 1. One-action-per-turn discipline

This makes behavior easier to debug and compare.

### 2. Supervisor-owned timing

Excellent choice.
Without this, the action space becomes too noisy.

### 3. Observation reinjection after steps

The agent gets fresh state frequently.
That reduces compounding hallucination.

### 4. Stuck memory with fallback modes

Very practical. It still works even when RAM is unavailable.

### 5. Trace and metrics infrastructure

This is what turns experiments into real evidence.

## What looks risky or likely to need attention

### 1. Korean ROM compatibility

The repo clearly says the RAM map is Pokémon Red oriented.
Your Korean ROM may still work, but this is the first place to validate.

### 2. Long settle wait (`200` frames)

This may be correct for stability, but it can also become expensive in time and tokens if not well matched to the game state.
You may want to evaluate whether this is conservative or necessary.

### 3. Strong prompt assumptions about environment interpretation

The prompt makes nontrivial claims about blocked/open/object classification.
That may work well, but it is also worth checking whether the model actually follows those distinctions reliably.

### 4. Infinite loop by design

There is no natural stop condition.
That is fine for a harness, but it means you need good experiment discipline outside the code.

## Best use of this repo for your project

Use this repo as:

- the main architectural reference
- the main supervision reference
- the main metrics reference
- the first real target for serious experiments

Do **not** use it as your only mental model for simplicity.
Pair it with a smaller PyBoy-based reference so you remember what is essential.

## Recommended first investigation targets

If you continue exploring the code, inspect these next:

1. `src/tools/` — exact model-facing action schema
2. `src/run-metrics.ts` — what is already measured
3. `src/observation-bookkeeping.ts` — how observations become tracked state
4. `tests/` — what behaviors the author considered important enough to lock down

## Recommended adoption strategy

### Option A — Use as-is first

Good if your goal is to learn the harness and run experiments quickly.

### Option B — Fork and simplify

Good if you find the observability or runtime layers too heavy for first experiments.

### Option C — Mine patterns, build your own small harness

Good if you want maximum clarity, but slower if you eventually need the same metrics again.

## My recommendation

For you, the best path is:

1. run or partially run `pss-mgba`
2. validate Korean ROM behavior
3. keep notes on what breaks
4. only after that decide whether to fork, simplify, or stay close to upstream

That gives you the most signal for the least wasted design work.
