# Scene Memory Schema

## Purpose

This document defines a simple way to remember what matters in specific scene types.

## Why scene memory matters

Generic anti-repetition is not enough.
A useful harness should remember scene-specific facts like:

- what the true objective is in this scene
- which actions are productive
- which actions are distractions
- what a common failure looks like

## Suggested schema

```md
## Scene
- name:
- confidence:

## Human-readable meaning
- what a human player would infer here:

## Route objective
- current walkthrough objective:
- next milestone if successful:

## Productive actions
- actions that usually help:

## Unproductive actions
- actions that often waste turns:

## Failure patterns
- repeated mistakes seen here:

## Useful hints
- scene-specific prompt hints:

## Evidence
- run ids:
- screenshot references:
- notes:
```

## Initial scenes to model

### Oak intro
- productive: A to advance text
- unproductive: wandering menu probes unless text is clearly blocked

### Naming screens
- productive: simple default / preset selection behavior
- unproductive: long indecisive text-entry wandering

### Bedroom upstairs
- productive: move toward stairs, generally down / down-right depending on position
- unproductive: inspecting TV, bed, PC, plant unless intentionally testing

### Downstairs house interior
- productive: move toward front door and exit
- unproductive: excessive interaction with mom or furniture before leaving

### Outside house / Pallet Town
- productive: move north toward Route 1 trigger
- unproductive: lateral wandering without route intent

### Oak interception scene
- productive: follow Oak / advance text
- unproductive: resisting the scripted progression

### Lab / starter scene
- productive: move to Poké Balls / confirm selections / advance dialogue
- unproductive: wandering or repeated irrelevant interactions

## Recommended use

The schema should be filled gradually from real runs, not imagined all at once.
Each scene memory should be justified by:

- repeated observation
- walkthrough logic
- or a clear human-readable inference

## My recommendation

Start small: build memory for only the early scenes first.
That is enough to improve real progress.
