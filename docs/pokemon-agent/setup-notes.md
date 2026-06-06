# Setup Notes and Practical Caveats

## Current ROM inventory

### 1. Korean translated ROM candidate

Observed local file:

- `/Users/daydreamer/Downloads/포켓몬스터 레드(한).gb`

Detected by `file` as:

- Game Boy ROM image: `POKEMON RED` (Rev.00) [SGB] [MBC5+RAM+BATT]

SHA-256 observed:

- `8ac02d8549664830dcd0bb5c97a0bbd45738ff4dcd55e42e9995c4a6ae668de6`

Working assumption:

- translated / unofficial / compatibility-uncertain ROM

### 2. English ROM candidate

Observed local file:

- `/Users/daydreamer/Downloads/Pokemon - Red Version (E).gb`

Detected by `file` as:

- Game Boy ROM image: `POKEMON RED` (Rev.00) [SGB] [MBC3+RAM+BATT]

SHA-1 observed:

- `5713d0f37ebb9d1de9ba018f178ddcb6aa3335ac`

SHA-256 observed:

- `770845dc1607e14c74c85c5c02303c01efeba9b01310aef60825f3af1f74f5bf`

Working assumption:

- primary reference ROM candidate for initial harness work

## Why this matters

Many Pokémon agent projects quietly assume a specific ROM identity.
That affects things like:

- memory offsets
- map IDs
- event flags
- dialog encodings
- some timing assumptions

A translated ROM may still boot and play fine, but the harness may misread RAM-derived state.

## Practical recommendation

Use the English ROM as the primary reference ROM for initial harness bring-up and milestone work.
Treat the Korean ROM as a secondary experiment target, not as the baseline reference.

That means:

1. bring up the harness on the English ROM first
2. verify screenshot, control, RAM state, and milestone behavior there
3. establish a baseline configuration on the English ROM
4. only then compare the Korean ROM against that baseline

## Environment assumptions from the projects surveyed

Across the cases we looked at, common dependencies include:

- Game Boy emulator (`mGBA` or `PyBoy`)
- a ROM you provide yourself
- Python or Node runtime depending on the project
- optional HTTP bridge or headless API layer
- optional dashboards or metrics stacks

## Two practical setup paths

## Path 1 — Stay close to `pss-mgba`

You will likely need:

- `mGBA`
- `mGBA-http`
- Node.js
- `pnpm`
- the target repo

Advantages:

- close to the event/project you were looking at
- better metrics and harness ideas
- more directly relevant to your intended direction

Disadvantages:

- more moving parts
- emulator bridge complexity
- more setup friction

## Path 2 — Start with a PyBoy-based reference

You will likely need:

- Python
- `PyBoy`
- the target repo
- model API access or local model access

Advantages:

- smaller local loop
- easier first success
- simpler debugging surface

Disadvantages:

- may not reflect the exact architecture you want long term
- may lack the research instrumentation you eventually want

## My recommendation

Use both, but in different roles:

- `pss-mgba` as the main target harness
- one smaller PyBoy project as a control or sanity-check reference

That gives you both realism and simplicity.

## Minimum viability checklist

Before running long experiments, confirm all of the following:

- ROM launches
- screenshot capture works
- A button works
- one-tile movement works consistently
- loading/black frames can be detected
- logs are written per run
- you can stop a run cleanly

If any of these are broken, fix them before touching prompts.

## Strong warning about ROM mismatch

If the agent behaves absurdly, do not immediately conclude the model is weak.
Check first whether:

- map position is wrong
- battle/dialog flags are wrong
- text decoding is wrong
- milestones depend on reference-RAM assumptions

For translated ROMs, this is a very real failure mode.

## Good first troubleshooting order

1. emulator control
2. screenshot correctness
3. action timing
4. RAM field validity
5. transition detection
6. prompt quality
7. model choice

This order saves a lot of wasted time.
