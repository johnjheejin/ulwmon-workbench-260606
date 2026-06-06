# Git Workflow

This document defines how git should support the project as an audit trail, not just as storage.

## Purpose

Use git to answer questions like:

- what changed?
- why did it change?
- what experiment motivated it?
- what evidence supported it?
- when should it be reverted?

For this project, git should function as part of the research harness.

## Core rule

> If the project meaningfully changed, the reason for the change should be reconstructible from git.

## What belongs in git

Track:

- docs
- prompts
- configuration
- harness code
- monitoring code
- oracle definitions
- experiment policies
- baseline notes

Do not blindly track:

- external research clones
- huge binary artifacts
- temporary screenshots unless intentionally curated
- local secrets

## Commit philosophy

Commits should be:

- small enough to understand
- large enough to mean something
- tied to one intent when possible

Good examples:

- add milestone oracle definitions
- add health summary for live monitoring
- set English ROM as primary baseline
- refine stuck-memory reporting
- introduce fast research mode config

Bad examples:

- misc changes
- stuff
- updates
- many unrelated edits in one commit

## Recommended commit template

When possible, think in this form:

- what changed
- why it changed
- what task/experiment it belongs to

You do not need all of that in the commit message itself, but the history should make it recoverable.

## Recommended commit message style

Use short imperative subject lines.

Examples:

- `Add milestone oracle definitions`
- `Set English ROM as primary reference baseline`
- `Add monitoring and autonomy plan`
- `Refine health summary output`
- `Introduce fast research mode thresholds`

## Commit timing rules

## Commit when

- a new project principle is established
- a new artifact or workflow doc is added
- a code change affects harness behavior
- a monitoring or oracle change is completed
- a baseline decision is made

## Do not commit every tiny keystroke

Instead, commit after a coherent decision or completed step.

## Relationship between runs and commits

Not every run needs a commit.
But every important change in how runs are conducted should eventually be reflected in git.

### Example

- run discovers RAM mismatch
- ledger records the failure
- docs or code are updated to reflect the lesson
- then commit the resulting change

That is a good flow.

## Relationship between ledger and git

Use them differently:

### Ledger
Answers:
- what experiment happened?
- what verdict did it get?
- what did we learn?

### Git
Answers:
- what project artifact changed because of that learning?

Together, they create a real audit trail.

## Branching guidance

For now, keep it simple.

### Recommended default
Use the main branch for the current working research line unless parallel code directions become substantial.

### Create a branch when

- a risky code path may be thrown away
- a separate speed-mode design is being tested
- a major prompt or monitoring redesign is underway
- you want a clean comparison against main

### Branch naming suggestions

- `exp/fast-mode`
- `exp/korean-rom-validation`
- `exp/health-summary`
- `exp/oracle-refactor`

## Tags and milestones

Consider using lightweight tags for meaningful baselines later.

Examples:

- `baseline/bringup-complete`
- `baseline/player-control`
- `baseline/house-exit`
- `baseline/monitoring-v1`

Tags are useful once the project starts producing real baseline checkpoints.

## What to write in notes or docs instead of commits

Do not overload commit messages with experiment analysis.
Put detailed reasoning in:

- `experiment-ledger.md`
- batch notes
- task files
- oracle notes

Then let commits capture the resulting artifact changes.

## Auditability standard

A strong project state should let someone reconstruct:

1. what the current baseline is
2. what changed recently
3. what experiment justified that change
4. what evidence was used
5. what to revert if the change turns out to be bad

That is the standard git should support.

## Minimal workflow example

1. create task
2. run bounded experiment
3. review and log verdict in ledger
4. update docs/code/config
5. commit the meaningful resulting change

This rhythm is better than either:

- committing blindly without experiment context
- experimenting forever without hardening anything into project state

## My recommendation

Use git as the visible skeleton of the project.
Let traces and logs show what happened during runs, and let git show what changed in response.
