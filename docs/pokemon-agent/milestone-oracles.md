# Milestone Oracles

This file defines how milestone completion is verified.
A milestone is only useful if an oracle can decide whether it actually happened.

## Oracle design rules

A good oracle should be:

- explicit
- testable
- cheap to check
- hard to fool
- stable across runs

## Verification statuses

Every milestone check should end with one of:

- `VERIFIED`
- `FAILED`
- `INCONCLUSIVE`

## Oracle types

### Type A — RAM/state oracle
Use when the ROM and memory reads are trustworthy.

### Type B — screenshot oracle
Use when visual evidence is clearer than state.

### Type C — trace oracle
Use when run logs or event traces provide the best evidence.

### Type D — human oracle
Use during early development or ambiguous cases.

## Milestone table

## M0 — Harness health

### Goal
The system can observe and act without crashing.

### Oracle
- API status call succeeds
- screenshot capture succeeds
- one action executes
- process stays alive for the test window

### Preferred evidence
- connectivity probe output
- screenshot file
- run log

## M1 — Player control reached

### Goal
The game is no longer in a title/menu-only or intro-blocked state.

### Primary oracle
- state indicates player-control-like overworld condition

### Backup oracle
- screenshot shows player in a controllable scene and movement changes the scene

### Preferred evidence
- run trace
- before/after screenshots
- state snapshot

## M2 — Leave bedroom

### Goal
Agent exits the initial bedroom area.

### Primary oracle
- map/position change consistent with bedroom exit

### Backup oracle
- screenshot clearly shows stairs or a downstairs area after exit action sequence

### Preferred evidence
- before/after screenshots
- map ID or position change if trustworthy
- run trace segment

## M3 — Leave house

### Goal
Agent exits the starting house into the outdoor map.

### Primary oracle
- map transition from indoor map to outdoor map

### Backup oracle
- final screenshot clearly shows the outdoor Pallet Town scene

### Preferred evidence
- milestone tracker event if valid
- final screenshot
- state snapshot
- run id

## M4 — Reach outdoor target tile or region

### Goal
Agent reaches a chosen outdoor subgoal.

### Primary oracle
- coordinates fall within target region

### Backup oracle
- screenshot contains a recognizable landmark and orientation consistent with the target

### Preferred evidence
- coordinates
- screenshot
- short human verification note

## M5 — First meaningful interaction

### Goal
Agent successfully interacts with a target object, NPC, sign, or door.

### Primary oracle
- dialogue/menu/object transition begins after correct facing + A interaction

### Backup oracle
- screenshot change clearly shows dialogue box or interaction state

### Preferred evidence
- before/after screenshots
- action trace
- optional dialogue flag

## M6 — First battle detected

### Goal
Agent enters battle from overworld play.

### Primary oracle
- battle state becomes true

### Backup oracle
- screenshot clearly shows battle scene

### Preferred evidence
- state snapshot
- screenshot
- trace segment

## M7 — First battle completed

### Goal
Agent exits a battle successfully.

### Primary oracle
- previous state was battle, current state is not battle

### Backup oracle
- screenshot leaves battle UI and returns to overworld/dialog state

### Preferred evidence
- state transition
- screenshot pair
- run trace

## Korean ROM caution

If RAM/state reliability is uncertain on the Korean ROM, prefer:

1. screenshot oracle
2. trace oracle
3. human oracle

and only then rely on RAM/state oracle.

## Oracle confidence template

Use this lightweight template when recording results:

```md
- milestone:
- verdict: VERIFIED / FAILED / INCONCLUSIVE
- oracle type:
- confidence: high / medium / low
- evidence:
- caveats:
```

## General rule

If the oracle is weak or ambiguous, the result should be `INCONCLUSIVE`, not `VERIFIED`.
