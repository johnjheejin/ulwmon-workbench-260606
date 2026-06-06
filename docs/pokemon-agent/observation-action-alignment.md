# Observation-Action Alignment

## Purpose

A Pokémon agent should not be judged only by whether it is alive, emitting actions, or changing frames.
It should be judged by whether:

- the current observation is interpreted correctly
- the chosen action matches that observation
- the resulting state moves the game toward the intended route

This document defines that review standard.

## Core idea

> Good agent behavior is not just action. It is aligned action.

A run is only truly healthy when observation, action, and resulting progress are coherent.

## The alignment chain

Every meaningful step should be reviewable as:

1. **Observation** — what state is the game actually in?
2. **Action** — what did the agent do?
3. **Outcome** — what changed after the action?
4. **Route alignment** — did that change help the intended walkthrough path?

## Why this matters

Without alignment review, it is easy to be fooled by:

- visually changing screens with no real progress
- action diversity that is still strategically pointless
- coordinate changes that move away from the objective
- repeated button use in the wrong state

## Observation classes

For early Pokémon Red progress, useful observation classes include:

- Oak intro text
- player naming menu
- rival naming menu
- bedroom
- upstairs house interior
- downstairs house interior
- outside house / Pallet Town
- north edge of Pallet Town
- Oak interception scene
- Oak's lab
- starter selection scene
- Route 1
- unknown / ambiguous

## Action classes

Useful action categories include:

- `advance_text` — A in intro/dialogue
- `cancel_or_back` — B when appropriate
- `menu_probe` — Start/Select when strategically justified
- `move_up`
- `move_down`
- `move_left`
- `move_right`
- `interact_a`

## Alignment verdicts

Every reviewed step or recent action batch should be labeled with one of:

### `ALIGNED`
The observation class and chosen action fit the expected route.

Example:
- Oak intro text -> press A to advance text
- bedroom -> move toward stairs
- outside house -> move north to trigger Oak

### `WEAKLY_ALIGNED`
The action is not obviously wrong, but is inefficient or under-justified.

Example:
- trying B once during intro to test whether the text can be skipped
- one exploratory movement when the exact route is uncertain

### `MISALIGNED`
The action does not fit the observation state or works against the route.

Example:
- repeated Start/Select on clear intro text
- wandering laterally in Pallet Town when northward progression is the known goal
- repeated A in a state where A is clearly no longer advancing anything

### `UNKNOWN`
The observation class is too uncertain to judge the action confidently.

## Early-game route alignment standard

Before obtaining the starter Pokémon, the intended route is:

1. advance Oak intro
2. complete naming screens
3. reach bedroom
4. go downstairs
5. leave the house
6. walk north out of Pallet Town
7. trigger Oak
8. follow Oak to the lab
9. select starter

All early-game action review should be measured against this sequence.

## Review questions

For any recent batch of turns, ask:

### Observation review
- What state was the game actually in?
- Is this classification high confidence or ambiguous?

### Action review
- Was the chosen action appropriate for that state?
- Was the action the most route-aligned option?

### Outcome review
- Did the action produce a meaningful state change?
- Did it unlock the next step in the route?

### Repetition review
- Is repetition still useful progress?
- Or is it repeated failure with surface variation?

## Simple review table

```md
- turn:
- observed state:
- chosen action:
- outcome:
- route target:
- alignment verdict: ALIGNED / WEAKLY_ALIGNED / MISALIGNED / UNKNOWN
- note:
```

## What this should change in the workflow

Periodic review should no longer ask only:

- is the run alive?
- are frames changing?
- are actions varied?

It should also ask:

- are the actions appropriate for the observed game state?
- are they helping the walkthrough target?

## Strong warning

A changing screen is not enough.
A different action is not enough.
A new coordinate is not enough.

Only a state-appropriate action that improves route progress counts as a good step.

## My recommendation

From this point forward, treat observation-action alignment as a first-class review axis alongside run health, harness health, and progress health.
