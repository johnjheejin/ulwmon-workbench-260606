# Bring-Up Checklist

Use this checklist before any serious autonomous run.
The goal is to fail fast and avoid blaming the model for environment problems.

## Phase 1 — Local environment

- [ ] `mGBA` installed or verified
- [ ] `mGBA-http` installed or verified
- [ ] `pss-mgba` dependencies installed
- [ ] ROM path confirmed
- [ ] `.env` configured
- [ ] no duplicate emulator server instances running

## Phase 2 — Connectivity truth

- [ ] `/core/currentframe` responds
- [ ] `/core/getgamecode` responds
- [ ] `/core/getgametitle` responds
- [ ] `/mgba-http/button/getall` responds

### Expected outcome
You can confirm the emulator bridge is alive before asking the agent to do anything.

## Phase 3 — Observation truth

- [ ] screenshot can be captured on demand
- [ ] screenshot is cropped correctly to Game Boy area
- [ ] red movement grid is visible and aligned
- [ ] black/loading frame detection behaves plausibly
- [ ] current game title/code look reasonable

### If this fails
Do not continue to agent prompt tuning.
Fix observation first.

## Phase 4 — Control truth

- [ ] one A press visibly changes the game when appropriate
- [ ] one B press visibly changes the game when appropriate
- [ ] one directional movement produces one bounded movement step
- [ ] no invalid button errors under normal use
- [ ] supervisor normalization behaves as expected

### If this fails
Do not continue to autonomous runs.
Fix timing/control first.

## Phase 5 — State truth

- [ ] map ID looks plausible
- [ ] x/y position looks plausible
- [ ] facing direction looks plausible
- [ ] battle flag changes plausibly
- [ ] Korean ROM compatibility status recorded

### Verdict options
- [ ] RAM trustworthy enough for milestones
- [ ] RAM partially trustworthy; use mixed oracle
- [ ] RAM unreliable; prefer screenshot/trace oracle

## Phase 6 — Minimal agent run

- [ ] agent emits exactly one action-plan block per turn
- [ ] agent executes exactly one meaningful action per turn
- [ ] recent actions are tracked
- [ ] stuck memory is updated
- [ ] run trace files are produced
- [ ] no immediate crash within short test window

## Phase 7 — Monitoring truth

- [ ] metrics endpoint responds
- [ ] viewer can open local traces
- [ ] milestone status is visible somewhere
- [ ] stuck/supervisor counts are visible somewhere
- [ ] operator can tell whether the run is healthy within 30 seconds

This last check matters more than people think.
If you cannot tell whether the system is healthy quickly, autonomous runs will waste time.

## Recommended stop conditions during bring-up

Stop and fix before continuing if any of these occur:

- repeated screenshot failure
- repeated bridge timeout
- repeated invalid tool calls
- repeated directional miscalibration
- obviously false RAM state
- uncontrolled A-spam or repetition loops

## Bring-up completion rule

Bring-up is only complete when all of these are true:

1. observe works
2. act works
3. state is understood well enough
4. traces are written
5. monitoring is visible

Until then, do not call the system autonomous.
