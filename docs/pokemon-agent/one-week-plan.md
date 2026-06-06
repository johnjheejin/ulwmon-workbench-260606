# One-Week Plan

This is a practical seven-day plan for building momentum without getting lost.

## Primary goal for the week

Do **not** aim to beat Pokémon this week.
Aim to produce:

- one working local harness path
- one reliable observe-think-act loop
- one early milestone reached at least once
- one experiment log you can trust

## Day 1 — Environment and control truth

### Objective
Prove that the emulator setup is real and controllable.

### Tasks

- install or verify `mGBA`
- install or verify `mGBA-http`
- clone and install `pss-mgba`
- launch the ROM in mGBA
- verify the emulator bridge answers basic status endpoints
- verify screenshots can be captured
- verify one button press works

### Deliverable
A short note confirming:

- ROM launches
- bridge responds
- screenshots work
- control input works

### Failure threshold
If button presses or screenshots are unreliable, do not continue to prompt work.

## Day 2 — Minimal observation and action loop

### Objective
Get one complete loop working with bounded actions.

### Tasks

- confirm screenshot crop and red movement grid look correct
- inspect current action tools
- run one short experiment window
- verify the model produces exactly one action-plan block and one action
- inspect whether the supervisor normalizes movement as expected

### Deliverable
A run where the system performs several turns without crashing.

### Success criteria
- no crash
- no invalid tool calls
- action execution visible on screen

## Day 3 — ROM validation and state truth

### Objective
Figure out whether the Korean ROM breaks important assumptions.

### Tasks

- compare observed behavior against RAM-derived state
- check whether map ID, position, direction, battle state seem plausible
- identify any obviously wrong state reads
- determine whether the Korean ROM is usable with current RAM assumptions

### Deliverable
A short verdict:

- `RAM mostly usable`
- or `RAM unreliable; use screenshot-first mode`
- or `need reference English ROM for comparison`

### Important note
This day can save many hours of confusion later.

## Day 4 — Stuck and repetition analysis

### Objective
Understand the first real failure modes.

### Tasks

- run several short experiments
- inspect recent actions and failed movement memory
- note repetition loops
- note interaction loops
- note black-frame / transition errors
- check whether supervisor waits are too long or too short

### Deliverable
A ranked list of top 3 failure patterns.

## Day 5 — First milestone push

### Objective
Choose one small target and optimize only for that.

### Recommended milestone
Use one of these:

- leave bedroom
- leave house
- reach one outdoor target tile
- enter a target building

### Tasks

- define a single milestone clearly
- run multiple short attempts from a controlled state
- adjust only one main variable
- record results consistently

### Deliverable
At least one run that reaches the chosen milestone, or a clear diagnosis of why not.

## Day 6 — Prompt and supervision refinement

### Objective
Improve behavior without increasing chaos.

### Tasks

- refine prompt wording only if observation/control are healthy
- refine supervisor or stuck handling only if prompt is not the main issue
- keep run conditions fixed
- compare before/after on the same milestone

### Deliverable
One documented keep-or-revert decision.

## Day 7 — Consolidation

### Objective
Turn exploration into a usable research baseline.

### Tasks

- summarize what works
- summarize what fails
- freeze one baseline configuration
- write down next experiments
- decide whether to continue on `pss-mgba`, cross-check with a PyBoy project, or branch your own harness

### Deliverable
A baseline note that future work can build on.

## Weekly decision rubric

At the end of the week, answer these questions:

1. Is the environment stable enough for repeated experiments?
2. Is the Korean ROM workable, or should you compare with a reference ROM?
3. Is the main bottleneck observation, action timing, supervision, or prompt quality?
4. Is `pss-mgba` the right main base, or is a smaller harness better for the next phase?

## Anti-patterns for the week

Avoid these:

- switching models too early
- adding lots of tools
- chasing long runs before short runs are stable
- changing prompt and timing and state representation all together
- assuming a good-looking run means a good system

## Best-case outcome for this week

A successful week looks like this:

- emulator control confirmed
- screenshot and observation loop confirmed
- supervisor behavior understood
- ROM caveat understood
- one early milestone reached in a repeatable-enough way
- baseline docs updated for the next week
