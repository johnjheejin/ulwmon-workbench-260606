# Pokémon Agent Research Pack

This folder is a practical, human-readable working set for building and iterating on a Pokémon-playing agent harness.

If you only read one file first, read `strategy.md`.

## Files

- `strategy.md` — recommended strategy, milestones, and build order
- `one-week-plan.md` — a practical seven-day execution plan
- `case-survey.md` — external projects, papers, and what to borrow from each
- `pss-mgba-analysis.md` — architecture notes and practical assessment of the target repo
- `lazycodex-adaptation.md` — how to translate LazyCodex concepts into this game-agent project
- `milestone-oracles.md` — explicit milestone verification rules
- `experiment-ledger.md` — durable cross-run project memory
- `task-template.md` — mini-plan template for bounded, evidence-based work
- `auto-review-loop.md` — default plan → run → review → record → continue rhythm
- `git-workflow.md` — use git as an audit trail for decisions and changes
- `periodic-walkthrough-review.md` — recurring review workflow that compares progress against the intended walkthrough path
- `periodic-review-task.md` — recurring review task prompt for automated upgrade passes
- `observation-action-alignment.md` — review standard for checking whether actions truly match observed game state
- `human-cognition-feedback-loop.md` — project principle for harmonizing game design, context, walkthrough, and memory
- `scene-memory-schema.md` — schema for storing scene-specific lessons and action priors
- `bringup-checklist.md` — fail-fast checklist before serious autonomous runs
- `monitoring-autonomy-plan.md` — how to make autonomy visible and diagnosable
- `emulator-leverage-principles.md` — how to exploit emulator strengths without turning the task into cheating
- `pss-mgba-customization-plan.md` — focused adaptation plan for the target harness
- `experiment-playbook.md` — concrete experiment loop, metrics, and logging templates
- `setup-notes.md` — environment assumptions, ROM caveats, and practical warnings

## Recommended reading order

1. `strategy.md`
2. `lazycodex-adaptation.md`
3. `one-week-plan.md`
4. `bringup-checklist.md`
5. `setup-notes.md`
6. `milestone-oracles.md`
7. `monitoring-autonomy-plan.md`
8. `emulator-leverage-principles.md`
9. `pss-mgba-analysis.md`
10. `pss-mgba-customization-plan.md`
11. `auto-review-loop.md`
12. `git-workflow.md`
13. `case-survey.md`
14. `experiment-playbook.md`
15. `experiment-ledger.md`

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
