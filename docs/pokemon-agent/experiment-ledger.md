# Experiment Ledger

This file is the durable cross-run memory for meaningful experiments.
A result is not part of project memory until it is logged here or in a linked batch note.

## How to use this file

For each meaningful experiment, record:

- date
- task or milestone
- fixed conditions
- variable under test
- oracle used
- verdict
- short lesson
- next action

## Entry template

```md
## YYYY-MM-DD / EXP-XXX
- task:
- fixed conditions:
- variable under test:
- oracle:
- verdict: VERIFIED / FAILED / INCONCLUSIVE
- lesson:
- evidence:
- next action:
```

## Entries

## 2026-06-06 / EXP-001
- task: Initial research framing and strategy pack creation
- fixed conditions: early planning phase, no live harness run yet
- variable under test: none
- oracle: documentation completeness review
- verdict: VERIFIED
- lesson: the project now has a reusable strategy, survey, and experiment framework
- evidence: docs in `docs/pokemon-agent/`
- next action: perform environment bring-up and first control validation

## 2026-06-06 / EXP-002
- task: Analyze `pss-mgba` as the main candidate harness
- fixed conditions: upstream repo cloned locally for reading only
- variable under test: none
- oracle: code-structure review against project needs
- verdict: VERIFIED
- lesson: `pss-mgba` is a strong research harness, with Korean ROM compatibility as the main early uncertainty
- evidence: `docs/pokemon-agent/pss-mgba-analysis.md`
- next action: create bring-up checklist and customization plan

## 2026-06-06 / EXP-003
- task: Adapt LazyCodex concepts to the Pokémon agent project
- fixed conditions: documentation and planning phase
- variable under test: workflow design based on plan + oracle + evidence
- oracle: internal consistency review across the docs pack
- verdict: VERIFIED
- lesson: "plan + bounded experiment + oracle + written verdict" is a strong operating model for this project
- evidence: `docs/pokemon-agent/lazycodex-adaptation.md`, `docs/pokemon-agent/milestone-oracles.md`
- next action: add bring-up and task-template artifacts, then begin execution

## 2026-06-06 / EXP-004
- task: Select the primary reference ROM for initial harness work
- fixed conditions: ROM inspection phase, no live emulator run yet
- variable under test: English ROM as baseline candidate vs Korean translated ROM as secondary target
- oracle: ROM metadata inspection plus release-history reasoning
- verdict: VERIFIED
- lesson: the English ROM should be the baseline reference for initial bring-up and milestone validation; the Korean ROM should be treated as compatibility-uncertain
- evidence: `/Users/daydreamer/Downloads/Pokemon - Red Version (E).gb`, `docs/pokemon-agent/setup-notes.md`
- next action: begin harness bring-up using the English ROM

## 2026-06-06 / EXP-005
- task: Define emulator-leverage policy for project execution
- fixed conditions: planning phase, baseline ROM selected, no live acceleration tests yet
- variable under test: project policy favoring progress velocity with read-only introspection and careful speed-up
- oracle: consistency review across strategy and customization docs
- verdict: VERIFIED
- lesson: the right bias is read-heavy, write-minimal, acceleration-aware experimentation aimed at faster progress rather than lowest cost
- evidence: `docs/pokemon-agent/emulator-leverage-principles.md`, `docs/pokemon-agent/strategy.md`, `docs/pokemon-agent/pss-mgba-customization-plan.md`
- next action: reflect this policy in bring-up and implementation planning

## 2026-06-06 / EXP-006
- task: Define the project's default auto-review and git-audit workflow
- fixed conditions: planning phase, no live bounded run yet
- variable under test: default operating rhythm of plan -> run -> review -> record -> continue
- oracle: workflow consistency review across project docs
- verdict: VERIFIED
- lesson: the project now has an explicit execution rhythm and a git audit philosophy suited to long-running autonomous work
- evidence: `docs/pokemon-agent/auto-review-loop.md`, `docs/pokemon-agent/git-workflow.md`
- next action: move from documentation to concrete bring-up and first bounded execution

## 2026-06-06 / EXP-007
- task: Bring-up diagnosis for mGBA + mGBA-http on the English baseline ROM
- fixed conditions: English ROM selected, local mGBA and self-contained mGBA-http prepared, socket script downloaded locally
- variable under test: whether the emulator stack is failing to launch vs failing to connect
- oracle: process launch checks, local HTTP endpoint checks, and runtime log inspection
- verdict: VERIFIED
- lesson: both `mGBA` and `mGBA-http` launch successfully on this machine; the remaining blocker is the Lua script not yet being loaded into the running mGBA instance, which leaves mGBA-http alive but game-control endpoints unusable
- evidence: `/tmp/mgba-run.log`, `/tmp/mgba-http.log`, local process checks, HTTP responses (`/index.html` OK, `/core/getgametitle` 500)
- next action: load `mGBASocketServer.lua` into the running mGBA instance, then rerun the connectivity probe

## 2026-06-06 / EXP-008
- task: Complete core bring-up checks for the English baseline ROM
- fixed conditions: clean mGBA restart, clean mGBA-http restart, Lua script loaded exactly once, English ROM loaded in mGBA
- variable under test: whether the stack supports connectivity, screenshot capture, and basic button control end to end
- oracle: port listen check on 8888, HTTP probe success on core endpoints, screenshot file creation, and basic A-button tap/frame advancement
- verdict: VERIFIED
- lesson: the baseline English ROM stack is now healthy through the core control path; connectivity, screenshot capture, and basic button control all work. The next blocker is no longer emulator bring-up but model configuration for `pss-mgba`.
- evidence: `lsof` listen on port 8888, successful responses from `/core/currentframe`, `/core/getgamecode`, `/core/getgametitle`, `/mgba-http/button/getall`, screenshot output at `/tmp/pss-mgba-screen.png`, and frame advance during A-button tap test
- next action: configure `external/pss-mgba/.env` with a valid model endpoint and API key, then run the first bounded `pnpm dev` session

## 2026-06-06 / EXP-009
- task: Stop same-turn tool loops in the first live `pss-mgba` run
- fixed conditions: English ROM baseline, valid model config, clean emulator stack, first live agent run showed A-spam inside one turn
- variable under test: interrupt the active session after the first `continue` result so each outer turn yields exactly one control action
- oracle: run log should show one step per turn instead of many repeated steps in the same turn
- verdict: VERIFIED
- lesson: the one-action-per-turn local interrupt works and converts intra-turn A spam into bounded per-turn behavior, which is much easier to monitor and review
- evidence: run `00002-2026-06-06T08-03-15-419Z`, logs showing `! turn aborted` after a single action per turn
- next action: reduce cross-turn repetition and improve early-state decision quality

## 2026-06-06 / EXP-010
- task: Evaluate whether repeated early actions are pure no-op loops or evolving state transitions
- fixed conditions: one-action-per-turn enforcement enabled
- variable under test: observation changes across early turns under the current prompting policy
- oracle: screenshot hashes across observations should show whether state is changing materially
- verdict: VERIFIED
- lesson: the screenshots are changing across turns, so the run is not a pure frozen no-op loop; however, the action policy is still weak and repetitive, so further prompt/monitoring refinement is needed
- evidence: run `00003-2026-06-06T08-04-47-110Z`, 12 observation screenshots with changing hashes and sizes
- next action: tighten early-state policy and add operator-facing review signals before longer autonomous runs

## 2026-06-06 / EXP-011
- task: Switch the emulator into a progress-oriented faster operating mode
- fixed conditions: English baseline ROM, successful core bring-up, local mGBA preference-based speed control available
- variable under test: bounded fast-forward ratio 4.0 with frameskip 3 and video/audio sync disabled
- oracle: mGBA preference write succeeds, clean emulator restart succeeds, and the socket server can still be loaded again cleanly afterward
- verdict: VERIFIED
- lesson: a faster research mode can be enabled without breaking the emulator bring-up path; this should improve progress velocity while remaining more controlled than unbounded fast-forward
- evidence: updated `com.endrift.mgba-qt` preferences (`fastForwardRatio=4`, `frameskip=3`, `videoSync=0`, `audioSync=0`), clean mGBA restart, and scripting console ready message on port 8888 after reload
- next action: run a new bounded autonomous session under the faster mode and compare operator-visible behavior

## 2026-06-06 / EXP-012
- task: Establish a recurring walkthrough-aligned review-and-upgrade workflow
- fixed conditions: active Pokémon agent experimentation, English ROM baseline, desire for periodic autonomous self-review
- variable under test: 15-minute recurring review loop that checks progress against the early-game walkthrough and applies low-risk upgrades when obvious
- oracle: workflow docs created successfully and cron job scheduled successfully
- verdict: VERIFIED
- lesson: the project now has a periodic review loop that can keep pushing upgrades even while the main run strategy evolves; this should help detect drift and keep progress aligned with the intended route
- evidence: `docs/pokemon-agent/periodic-walkthrough-review.md`, `docs/pokemon-agent/periodic-review-task.md`, cron job `pokemon-agent-periodic-review` (`3aa0da91-9f0d-4266-9751-dbfe291897e9`)
- next action: let the recurring review loop run while continuing manual/autonomous upgrades in the main workspace

## 2026-06-06 / EXP-013
- task: Promote observation-action alignment to a first-class review axis
- fixed conditions: active runs show visible movement and changing screens, but it remains important to distinguish true route-aligned progress from noisy motion
- variable under test: explicit review standard that checks whether observed state, chosen action, and resulting outcome fit the intended walkthrough path
- oracle: docs added successfully and periodic review task updated to include alignment checks
- verdict: VERIFIED
- lesson: the project should judge behavior not just by liveness or frame changes, but by whether the action is appropriate for the observed state and advances the route
- evidence: `docs/pokemon-agent/observation-action-alignment.md`, updated `docs/pokemon-agent/periodic-review-task.md`
- next action: continue runs while using alignment review as a standing criterion for future upgrades

## 2026-06-06 / EXP-014
- task: Define a higher-level feedback loop that harmonizes human-designed game cues, local context, walkthrough structure, and memory
- fixed conditions: ongoing early-game experimentation, desire to improve cognition rather than only tweak actions
- variable under test: project-level design principle and scene-memory structure for storing context-specific lessons
- oracle: docs created successfully and integrated into the docs pack
- verdict: VERIFIED
- lesson: the strongest long-term upgrade path is not just better action selection, but a feedback loop where the agent interprets scenes like a human-designed game, aligns with the walkthrough, and remembers scene-specific lessons
- evidence: `docs/pokemon-agent/human-cognition-feedback-loop.md`, `docs/pokemon-agent/scene-memory-schema.md`
- next action: begin turning the scene-memory idea into practical prompt/runtime hints for early scenes

## 2026-06-06 / EXP-015
- task: Review active run behavior around the upstairs bedroom / house-exit route
- fixed conditions: English Pokémon Red baseline, active run `00007-2026-06-06T08-39-24-572Z`, one-action-per-turn enforcement active
- variable under test: whether explicit scene-hint injection for map 38 improves observation-action alignment by steering the agent away from repeated top-row bedroom interactions and toward the stair/exit route
- oracle: source inspection plus active-run evidence showing the agent is in map 38 with real movement, but still oscillates around the bedroom and intermittently probes the top-right interaction spot with `A`
- verdict: VERIFIED
- lesson: a bedroom-specific hint already existed in code but was not actually included in the injected observation text, so the model was missing the most useful low-risk route cue at exactly the scene where it was needed
- evidence: active run `00007-2026-06-06T08-39-24-572Z` (`events.jsonl`, `run.json`), and patched runtime prompt path in `external/pss-mgba/src/observation.ts`
- next action: continue the run or the next bounded run with the scene hint now injected, and check whether map 38 transitions cleanly into downstairs / house-exit progress instead of repeated upstairs probing

## 2026-06-06 / EXP-016
- task: Periodic review of latest bounded run for bedroom-to-stairs alignment
- fixed conditions: English Pokémon Red baseline, most recent run `00008-2026-06-06T09-01-42-747Z`, one-action-per-turn enforcement active, map 38 bedroom scene still active
- variable under test: whether replacing a soft bedroom hint with an explicit position-keyed primary/fallback button recommendation improves adherence to the intended serpentine stair-search routine
- oracle: review of `events.jsonl` should show real movement but route drift; code/test inspection should confirm the observation text now names an exact recommended next button and fallback for the current bedroom coordinates
- verdict: VERIFIED
- lesson: run `00008` was not frozen — it advanced from `(2,7)` to `(4,5)` on map 38 — but observation-action alignment was still weak because the hint described the bedroom search abstractly enough that the agent could drift between rows. A low-risk improvement is to inject a deterministic next-button recommendation and explicit blocked-edge fallback so the model commits to the sweep instead of improvising.
- evidence: run `00008-2026-06-06T09-01-42-747Z` (`run.json`, `events.jsonl`), patch in `external/pss-mgba/src/observation.ts`, and validating coverage in `external/pss-mgba/tests/observation.test.ts`
- next action: start the next bounded run and check whether map 38 now exits downstairs more reliably before making broader prompt or architecture changes

## 2026-06-06 / EXP-017
- task: Periodic review of the active `pss-mgba` bedroom run for repeated blocked-edge violations
- fixed conditions: English Pokémon Red baseline, active process on iteration 8 / run `00008-2026-06-06T09-01-42-747Z`, one-action-per-turn enforcement active, deterministic bedroom sweep hint already present
- variable under test: whether adding explicit current-tile blocked-direction memory to the observed prompt reduces immediate re-use of directions that already failed from the same bedroom tile
- oracle: run evidence should show repeated same-tile failed moves despite the deterministic sweep policy; code/test inspection should confirm the observation text now surfaces blocked directions for the exact current tile from `stuckMemory`
- verdict: VERIFIED
- lesson: the deterministic sweep improved structure, but run `00008` still violated its own fallback rule at blocked tiles like `(4,5)` by repeating `Left` twice and later revisiting other already-failed edges. The missing piece was not another global bedroom instruction, but local memory made legible at decision time: from this exact tile, these directions already failed, so do not choose them again until the tile changes.
- evidence: run `00008-2026-06-06T09-01-42-747Z` (`events.jsonl` shows repeated blocked same-tile attempts, including `(4,5)->Left` twice and later revisits in the bedroom loop), patch in `external/pss-mgba/src/observation.ts`, and test coverage in `external/pss-mgba/tests/observation.test.ts`
- next action: let the next bounded run validate whether surfacing current-tile blocked-direction memory converts the bedroom sweep from oscillatory motion into a true stair-exit search

## 2026-06-06 / EXP-018
- task: Periodic review of the still-active bedroom run for route-model mismatch
- fixed conditions: English Pokémon Red baseline, active run `00008-2026-06-06T09-01-42-747Z`, one-action-per-turn enforcement active, blocked-direction memory already exposed in observations
- variable under test: whether replacing the bedroom's generic serpentine sweep policy with an explicit upper-right stair-approach policy better matches the real room layout and the walkthrough objective
- oracle: active-run evidence should show a stable motion cycle that never reaches map transition, while source/test updates should confirm the observation text now explicitly names the upper-right stair opening as the route target and recommends movement that approaches it directly
- verdict: VERIFIED
- lesson: run `00008` is still alive and not totally harmful, but its local route model was wrong. The loop `(1,7) -> (1,6) -> (1,5) -> (2,5) -> (2,6) -> (2,7) -> ...` shows the agent obediently following a bad bedroom policy rather than randomly failing. The lowest-risk fix is not to stop the run, but to retune the prompt so map 38 is described as an upper-right stair approach problem instead of a bottom-row serpentine sweep.
- evidence: run `00008-2026-06-06T09-01-42-747Z` latest `events.jsonl` observations/actions, scene check from `manual-room-check.png`, patch in `external/pss-mgba/src/observation.ts`, and passing validation in `external/pss-mgba/tests/observation.test.ts`
- next action: keep the current run if desired, but restart into the next bounded run with the new bedroom hint so the updated policy can be exercised toward downstairs progress
