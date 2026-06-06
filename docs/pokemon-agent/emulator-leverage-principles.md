# Emulator Leverage Principles

This document defines how the project should exploit emulator and Game Boy properties to maximize progress velocity.

## Core stance

For this project, optimize first for **progress velocity**, not token minimalism.

That means:

- prefer faster iteration over superficially elegant low-cost runs
- use emulator-native advantages when they preserve task legitimacy
- allow read-only introspection aggressively
- avoid memory writes or state edits that collapse the task into cheating

## Guiding principle

> Use the emulator as a powerful instrumented environment, not as a magical answer key.

## What is explicitly encouraged

### 1. Read-only memory introspection

Use memory reads freely when they help:

- identify map or area
- detect player coordinates
- detect facing direction
- detect battle state
- detect menu/dialog state
- detect transitions or progress markers

Why this is good:

- much more reliable than guessing everything from pixels
- reduces avoidable ambiguity
- speeds up milestone verification
- helps the harness diagnose itself

This fits the spirit of a serious agent harness.

### 2. Emulator-speed experimentation

Use emulator speed controls, frame skip, or other runtime acceleration if they:

- preserve causal game progression
- keep observations interpretable
- do not invalidate action timing assumptions
- materially increase experiment throughput

Why this is good:

- progress in long-horizon games is slow
- a valid accelerated run is often more useful than a beautiful slow run
- research velocity matters

### 3. Observation compression with real state support

Prefer a compact, high-signal observation format that combines:

- screenshot
- small trusted RAM subset
- recent action history
- stuck memory
- milestone context

This is better than either:

- pure pixels with no state help
- giant raw memory dumps

### 4. Harness-side supervision

Use the harness to normalize or constrain control when it improves stability.

Examples:

- one-tile movement normalization
- short settle waits
- black-frame waiting
- invalid-action rejection

This is not cheating.
It is good control engineering.

## What is explicitly discouraged

### 1. Memory writes that shortcut the task

Avoid:

- teleporting
- changing coordinates directly
- setting flags directly
- forcing battles or outcomes
- editing inventory or team state

These destroy the meaning of the experiment.

### 2. State rewrites disguised as convenience

Avoid hidden interventions that rewrite game progress while pretending the agent achieved it.

### 3. Speedups that break observability

Be careful with speed changes that:

- make screenshots meaningless
- invalidate movement timing assumptions
- skip important visual transitions
- create action timing drift between harness and game

If acceleration makes the environment unreadable, it is not useful.

## Recommended policy

## Allowed

- memory reads
- emulator status reads
- screenshot capture
- frame-based transition detection
- speed increases that keep the game interpretable
- frame skip experiments with validation
- supervisory action normalization

## Not allowed for baseline runs

- memory writes
- save-state jumping as if it were agent progress
- direct progress flag editing
- hidden rewinds during a claimed clean run
- reset/reload as a model-facing capability

## Suggested operating modes

## Mode A — Clean baseline

Goal: establish a credible baseline.

Allowed:

- screenshots
- RAM reads
- standard emulator speed if needed
- control supervision

Avoid aggressive acceleration until the timing model is understood.

## Mode B — Fast research mode

Goal: maximize iteration speed.

Allowed:

- screenshots
- RAM reads
- emulator speed increases
- frame skip, if validated
- stronger monitoring

Important requirement:

- record the mode clearly in experiment metadata
- do not compare directly against clean baseline runs unless conditions are matched

## Mode C — Diagnostic mode

Goal: understand failures quickly.

Allowed:

- screenshots
- RAM reads
- detailed logging
- human review
- shorter bounded runs

## Practical recommendation for this project

Start with this order:

1. English ROM baseline
2. RAM reads enabled
3. screenshot + compact state + stuck memory
4. clean control supervision
5. validate the normal-speed loop
6. then explore speed-up and frame-skip modes

This order protects correctness while still aiming for faster progress later.

## Key tradeoff to manage

The real question is not:

- "slow and pure" vs "fast and impure"

The real question is:

- "does this acceleration preserve a meaningful experiment?"

If yes, use it.
If no, reject it.

## My recommendation

For this project, use a strong default rule:

> Read aggressively. Write almost never. Accelerate carefully. Monitor constantly.

That is the right bias for a serious Pokémon agent harness.
