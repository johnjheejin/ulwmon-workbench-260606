# Pokémon Agent Research Pack

This folder is a practical, human-readable working set for building and iterating on a Pokémon-playing agent harness.

If you only read one file first, read `strategy.md`.

## Files

- `strategy.md` — recommended strategy, milestones, and build order
- `one-week-plan.md` — a practical seven-day execution plan
- `case-survey.md` — external projects, papers, and what to borrow from each
- `pss-mgba-analysis.md` — architecture notes and practical assessment of the target repo
- `experiment-playbook.md` — concrete experiment loop, metrics, and logging templates
- `setup-notes.md` — environment assumptions, ROM caveats, and practical warnings

## Recommended reading order

1. `strategy.md`
2. `one-week-plan.md`
3. `setup-notes.md`
4. `pss-mgba-analysis.md`
5. `case-survey.md`
6. `experiment-playbook.md`

## Working principles

- Optimize for fast feedback, not elegance.
- Stabilize observation and action loops before changing models.
- Treat the harness as the main product; the model is a replaceable component.
- Record every experiment in a way that makes later comparison easy.
- Prefer simple milestones over ambitious end-to-end goals.

## Target outcome

A reproducible local setup where an agent can:

1. Observe the game reliably.
2. Execute bounded actions reliably.
3. Avoid obvious repetition loops.
4. Reach early-game milestones consistently enough to compare runs.

## Personal recommendation

For this project, the best near-term goal is not "beat Pokémon".
It is:

> Build a stable early-game research harness that can repeatedly reach a small milestone with measurable progress.

For example:

- leave the starting house
- walk to a target tile
- enter/exit a building without looping forever
- advance early dialog without getting stuck

Once those are stable, harder milestones become much easier.
