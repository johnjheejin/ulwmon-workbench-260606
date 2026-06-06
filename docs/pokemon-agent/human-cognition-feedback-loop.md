# Human-Cognition Feedback Loop

## Purpose

Pokémon Red is a human-designed game.
It communicates progress through a mixture of:

- visual layout
- spatial affordances
- dialogue and menus
- repeated genre conventions
- gated progression and scripted triggers

A strong agent harness should not treat the game as only pixels or only RAM.
It should build a feedback loop that respects:

1. human-readable scene meaning
2. current local context
3. walkthrough structure
4. remembered lessons from prior failures and successes

This document defines that loop.

## Core idea

> The agent should act inside a memory-guided, walkthrough-aware interpretation of a human-designed world.

That means the project should continuously reconcile four layers:

- **Game design layer** — what the game is trying to signal to a human
- **Context layer** — what the current state likely means right now
- **Route layer** — what the walkthrough says the next correct objective is
- **Memory layer** — what this project has already learned about what works and what fails

## The four-layer model

## 1. Game design layer

This game was made for humans, not for a raw optimizer.
So the harness should reason about human-facing signals such as:

- stairs imply transitions
- doors imply exits
- counters, beds, TVs, and PCs often imply flavor interaction rather than route progress
- northward edges, chokepoints, or suspicious map exits often imply progression triggers
- repeated text boxes usually require button advancement rather than exploration

The harness should learn these as design priors.

## 2. Context layer

The current scene matters more than generic rules.
The agent should classify the present situation into context classes such as:

- intro text
- naming menu
- bedroom
- downstairs house interior
- outside house / Pallet Town
- north edge of Pallet Town
- Oak interception
- lab / starter scene
- unknown or ambiguous

The chosen action should be appropriate for the current context, not merely globally plausible.

## 3. Route layer

The walkthrough provides high-level structure.
Early route sequence:

1. finish intro
2. finish naming
3. reach bedroom
4. go downstairs
5. leave house
6. walk north
7. trigger Oak
8. go to lab
9. choose starter

The route layer prevents the agent from over-exploring before it has earned the right to explore.

## 4. Memory layer

The project should remember:

- what scene classifications were reliable
- what action patterns worked in those scenes
- what repeated mistakes happened
- what anti-loop fixes helped
- what route-specific hints improved progress

This memory should live both:

- inside the run (recent actions, stuck memory)
- across runs (ledger, notes, docs, baselines)

## The feedback loop

This project should use the following loop:

1. Observe the scene
2. Interpret the scene using game-design priors
3. Map the scene to the current walkthrough objective
4. Choose an action appropriate to that specific scene and route target
5. Observe the resulting outcome
6. Judge whether the outcome advanced the route
7. Store the lesson in run memory and, when important, project memory
8. Refine prompts, rules, or monitoring based on repeated patterns

That is the real feedback loop.

## Review questions for the loop

### Human-design review
- What would a human infer from this scene?
- Which objects are likely flavor-only vs progress-relevant?

### Context review
- What state is the game in right now?
- What action makes sense in this exact context?

### Walkthrough review
- What should the next correct objective be?
- Is the agent spending effort on irrelevant interactions?

### Memory review
- Have we seen this failure mode before?
- Do we already know a better action policy for this scene?

## Scene-specific memory concept

A powerful next step is to treat memory as scene-conditioned.

Examples:

### Bedroom memory
- stairs are the true objective
- TV/bed/PC are tempting but mostly not route-progressing
- down / down-right should be favored over furniture interaction

### Oak intro memory
- repeated A is appropriate until naming or bedroom transition appears
- movement or menu actions are mostly wrong here

### North Pallet memory
- leaving town northward is intentional
- free wandering around houses is less aligned than seeking the Oak trigger

This is much stronger than generic anti-repetition.

## What harmony means here

Real harmony in this project means:

- the game's human-facing cues are taken seriously
- the current context is classified correctly
- the walkthrough target is explicit
- memory retains what worked in similar contexts
- reviews measure whether actions fit all of the above

If one of these layers is missing, the system drifts.

## Practical project rule

For every important run review, ask:

1. What scene is this?
2. What would a human think the next objective is?
3. What does the walkthrough say the next objective is?
4. Does the agent's chosen action match both?
5. If not, what memory or hint should be added?

## My recommendation

Make this the standing project principle:

> Progress should emerge from the harmony of scene understanding, local context, walkthrough structure, and remembered lessons.

That is a much stronger standard than simple action generation.
