# Periodic Walkthrough Review Workflow

## Purpose

Upgrade the Pokémon agent continuously by running a recurring review loop that checks:

1. whether the current run is actually progressing
2. whether current behavior matches the expected early-game walkthrough
3. whether there is an obvious low-risk improvement to make
4. whether that improvement should be applied, deferred, or rejected

This is a LazyCodex-style periodic upgrade loop for the project.

## Review cadence

Recommended default cadence:

- every 15 minutes during active experimentation

This is frequent enough to catch drift and slow enough to avoid thrashing.

## Inputs to each review

- latest `run.json`
- latest `events.jsonl`
- latest `token-usage.jsonl`
- latest observation screenshots
- current prompt / policy files
- current experiment ledger
- early-game walkthrough target

## Review questions

### Progress review

- Is the current milestone still moving?
- Is the agent closer to the next walkthrough step?
- Is the run stalled, looping, or regressing?

### Walkthrough review

- For the current early-game phase, what should the next correct objective be?
- Does the current policy reinforce that objective clearly enough?
- Is the agent still spending effort on actions that are no longer appropriate?

### Harness review

- Is the environment healthy?
- Are supervisor interventions too high?
- Is one-action-per-turn still behaving as intended?
- Is the current speed mode helping or hurting interpretability?

### Improvement review

- Is there an obvious low-risk change?
- Is the change prompt-only, policy-only, monitoring-only, or code-level?
- Should it be applied immediately or only documented for later?

## Output of each review

Every periodic review should end with:

- a short status summary
- a verdict (`KEEP`, `TUNE`, `STOP`, `BRANCH`)
- a recommended next action
- a ledger note if the review produced a meaningful conclusion
- a commit if a real workspace change was made

## Decision meanings

### KEEP
The current run/policy is acceptable; keep going.

### TUNE
There is a small, obvious improvement worth applying now.

### STOP
The current run is wasting time/tokens and should be stopped before continuing.

### BRANCH
The current line is interesting but should be separated from baseline for clearer comparison.

## Early-game walkthrough target sequence

For this project, the periodic reviewer should treat the early-game route as:

1. finish Oak intro text
2. complete player naming
3. complete rival naming
4. reach bedroom
5. go downstairs
6. leave the house
7. walk north from Pallet Town
8. trigger Oak interception
9. follow Oak to the lab
10. choose the starter Pokémon
11. leave the lab and continue to Route 1

Until the starter is obtained, review should strongly prefer progress on this sequence over free-form wandering.

## Low-risk upgrades that periodic review may apply automatically

Examples:

- tighten anti-repetition wording
- sharpen current objective wording
- improve operator summary output
- improve run stopping conditions
- clarify early-game route priorities
- reduce obviously harmful action freedom

## Changes that should usually not be auto-applied casually

Examples:

- ROM changes
- major architecture rewrites
- major runtime behavior changes
- broad prompt rewrites without clear evidence

## Standard periodic review summary format

```md
## Periodic Review
- latest run:
- current milestone:
- walkthrough target:
- progress status: advancing / stalled / regressing
- harness health: green / yellow / red
- review verdict: KEEP / TUNE / STOP / BRANCH
- next action:
- evidence:
```

## Recommended behavior

If the agent is still progressing and the policy is not obviously harmful, prefer `KEEP`.
If the current run is active but wasteful, prefer `STOP` + targeted `TUNE`.
If there is a clear low-risk improvement, apply it, record it, and continue.
