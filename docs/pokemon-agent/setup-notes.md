# Setup Notes and Practical Caveats

## Your current ROM situation

Observed local file:

- `/Users/daydreamer/Downloads/포켓몬스터 레드(한).gb`

Detected by `file` as:

- Game Boy ROM image: `POKEMON RED` (Rev.00) [SGB] [MBC5+RAM+BATT]

SHA-256 observed:

- `8ac02d8549664830dcd0bb5c97a0bbd45738ff4dcd55e42e9995c4a6ae668de6`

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

Treat the Korean ROM as a valid experiment target, but not as a guaranteed reference ROM.

That means:

1. try it first
2. verify whether screenshot-only control still works
3. verify whether RAM-derived state matches reality
4. if RAM is unstable, compare against a known reference Pokémon Red ROM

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
