# Case Survey: Pokémon and Game-Playing Agent Projects

This document focuses on projects that are practically useful as references when building a Pokémon-playing agent harness.

## How to read this survey

For each case, pay attention to four questions:

1. How does it observe the game?
2. How does it act on the game?
3. How does it keep the agent from getting lost or stuck?
4. How does it measure progress?

## 1. pss-mgba

**Link**: https://github.com/minpeter/pss-mgba

### What it is
A local-harness-focused repository for autonomous Pokémon gameplay on a running mGBA instance.

### Core ideas

- connect to an already-running emulator through `mGBA-http`
- capture screenshots every turn
- read Pokémon RAM when available
- constrain agent control through a supervisor
- record traces, token usage, metrics, and milestones

### What to borrow

- explicit run traces
- metrics-first thinking
- stuck memory
- milestone scoring
- separation between runtime loop and harness-specific logic

### What to be careful about

- more infrastructure than you need for day-one experiments
- RAM assumptions appear Pokémon Red oriented
- translated ROMs may not match expected memory layout or behavior

### Best use for you
Use this as the **main research harness reference**.

## 2. ClaudePlaysPokemonStarter

**Link**: https://github.com/davidhershey/ClaudePlaysPokemonStarter

### What it is
A minimal starter implementation of Claude playing Pokémon Red using PyBoy.

### Core ideas

- direct PyBoy integration
- screenshot + memory reading
- simple function-calling loop
- minimal file structure

### What to borrow

- smallest plausible end-to-end loop
- low ceremony architecture
- clarity around what is essential

### What to be careful about

- likely less robust than a research harness
- fewer built-in metrics and safeguards
- not necessarily designed for serious long-run evaluation

### Best use for you
Use this as the **sanity-check / MVP reference**.

## 3. NousResearch / pokemon-agent

**Link**: https://github.com/NousResearch/pokemon-agent

### What it is
A headless Pokémon gameplay server with API endpoints, structured state, and optional dashboard.

### Core ideas

- passive game server holds emulator state
- external agent process decides actions
- REST + WebSocket interfaces
- structured JSON state instead of loose text only
- optional dashboard for visibility

### What to borrow

- API separation between environment and decision-maker
- clean state endpoints
- dashboard thinking
- session persistence ideas

### What to be careful about

- may push you toward platform complexity earlier than needed
- clean APIs are great, but only after the core loop works

### Best use for you
Use this as the **future architecture reference** if your project grows.

## 4. PokemonLLMAgentBenchmark

**Link**: https://github.com/CalebDeLeeuwMisfits/PokemonLLMAgentBenchmark

### What it is
An autonomous Pokémon Red agent using PyBoy, screenshots, knowledge base memory, and either Claude or local models.

### Core ideas

- structured knowledge base
- screenshot-driven decision loop
- explicit tool registration
- optional dataset collection

### What to borrow

- compact agent memory design
- practical multi-provider support
- keeping game tools separate from agent logic

### What to be careful about

- benchmark framing may still be loose
- architecture reflects smolagents conventions, which may or may not fit your stack

### Best use for you
Use this for **memory design and agent-loop ergonomics**.

## 5. VideoGameBench

**Link**: https://github.com/alexzhang13/videogamebench

### What it is
A benchmark environment for evaluating VLM/LLM performance on multiple games, including Pokémon Red.

### Core ideas

- standard evaluation across games
- game-specific config folders
- explicit prompts and checkpoints
- unified interfaces for different game classes

### What to borrow

- benchmark discipline
- configuration-driven experiments
- checkpoint/end-state design
- model comparison mindset

### What to be careful about

- benchmark goals differ from product or hobby goals
- some abstractions may be useful only after you want cross-model comparisons

### Best use for you
Use this as the **evaluation design reference**.

## 6. PokemonRedExperiments

**Link**: https://github.com/PWhiddy/PokemonRedExperiments

### What it is
A reinforcement learning project for progressing through Pokémon Red.

### Core ideas

- reward shaping for progress and exploration
- visualization and broadcast tooling
- training metrics and session logging

### What to borrow

- progress measurement ideas
- map/trajectory visualization ideas
- exploration-oriented thinking

### What to be careful about

- RL assumptions differ from tool-using LLM agents
- do not copy reward design directly into an LLM harness without adaptation

### Best use for you
Use this as the **progress-metrics and visualization reference**.

## 7. PokeRL / pokemonred_puffer

**Link**: https://drubinstein.github.io/pokerl/

### What it is
A long-running RL effort to solve Pokémon Red with relatively small policies.

### Core ideas

- Pokémon as a genuinely hard long-horizon benchmark
- leverage game introspection where possible
- think in terms of solution-generating systems, not one brittle run

### What to borrow

- respect for the environment's difficulty
- long-horizon evaluation mindset
- careful use of introspection tools

### What to be careful about

- RL lessons are useful conceptually, but implementation details may not transfer directly

### Best use for you
Use this as the **motivation and benchmark-importance reference**.

## 8. PokéAgent Challenge

**Link**: https://pokeagentchallenge.com

### What it is
A broader benchmark and competition framework for Pokémon, covering both battling and speedrunning-style decision making.

### Core ideas

- large-scale evaluation
- battle and RPG tracks
- reproducibility and leaderboard thinking
- comparison between RL, LLM, and human performance

### What to borrow

- benchmark seriousness
- evaluation framing
- reproducibility mindset

### What to be careful about

- your local project does not need competition-scale machinery yet

### Best use for you
Use this as the **research landscape reference**.

## 9. Voyager (not Pokémon, but highly relevant)

**Link**: https://arxiv.org/abs/2305.16291

### What it is
An LLM-powered embodied agent for Minecraft.

### Why it matters here
Although not a Pokémon project, it is highly relevant because it treats the environment as a long-horizon agent problem with:

- curriculum
- skill accumulation
- iterative improvement from environment feedback
- reusable learned behaviors

### What to borrow

- skill library concept
- iterative prompt improvement using environment feedback
- long-horizon agent framing

### What to be careful about

- Minecraft and Pokémon differ a lot in observation/control style
- do not over-import complexity early

### Best use for you
Use this as the **long-horizon agent strategy reference**.

## Recommended borrowing order

If you want a practical synthesis, borrow in this order:

1. `pss-mgba` for metrics and supervision
2. `ClaudePlaysPokemonStarter` for minimal loop simplicity
3. `PokemonLLMAgentBenchmark` for knowledge-base memory ideas
4. `NousResearch/pokemon-agent` for future environment/agent separation
5. `VideoGameBench` for evaluation discipline
6. `PokemonRedExperiments` for visualization and progress ideas

## My synthesis

If I were building this from scratch, I would combine:

- the minimality of `ClaudePlaysPokemonStarter`
- the supervision and trace mindset of `pss-mgba`
- the structured state/API cleanliness of `pokemon-agent`
- the experiment discipline of `VideoGameBench`

That combination is much more useful than copying any single project wholesale.
