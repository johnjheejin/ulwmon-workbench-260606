# Periodic Review Task Prompt

Use this as the recurring review instruction for the Pokémon agent project.

## Task
Review the latest active or most recent `pss-mgba` run in the workspace.

### Goals

1. Determine whether the current run is progressing toward the early-game walkthrough target.
2. Determine whether the current run should continue, stop, or be tuned.
3. If there is an obvious low-risk improvement, apply it directly in the workspace.
4. Record meaningful conclusions in `docs/pokemon-agent/experiment-ledger.md`.
5. Commit any real workspace changes with a clear message.

### Early-game walkthrough target sequence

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

### Review method

- inspect latest run artifacts and recent screenshots
- compare current state against the walkthrough target
- inspect recent actions and repetition patterns
- inspect supervisor and stuck behavior
- explicitly evaluate observation-action alignment: whether the observed state, chosen action, and resulting change actually fit the intended walkthrough route
- decide `KEEP`, `TUNE`, `STOP`, or `BRANCH`

### Auto-apply policy

If there is a clear low-risk improvement, apply it immediately.
Examples: prompt refinement, anti-loop wording, operator summary improvements, run-stop behavior.

### Required outputs

- concise review summary
- explicit verdict
- next action
- ledger update if meaningful
- git commit if workspace changed

### Safety / scope

- do not reset or rewrite the ROM
- do not fake progress
- do not perform memory writes that shortcut the game
- preserve the current English ROM baseline
- prefer small reversible improvements
