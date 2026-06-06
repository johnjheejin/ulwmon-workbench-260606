# Monitoring and Autonomy Plan

## Goal

Build a system that is not only autonomous, but also legible.
The operator should be able to tell:

- what the agent is trying to do
- whether the harness is healthy
- whether progress is real
- whether intervention is needed

In short:

> autonomy without monitoring is just hidden failure.

## Design principle

The project should behave like a small self-driving system:

- the agent acts
- the harness supervises
- the metrics describe health
- the operator can inspect status at a glance

## Three visibility layers

## Layer 1 — Run health

This answers: **is the system operational right now?**

Recommended signals:

- emulator bridge reachable
- current turn number
- last observation time
- last action time
- current run id
- current experiment id
- current model
- crash / alive status

### Why this matters
A system can look alive while actually being stalled.
Run-health signals help distinguish a real live run from a frozen one.

## Layer 2 — Harness health

This answers: **is the harness behaving well?**

Recommended signals:

- supervisor intervention count
- stuck event count
- tool error rate
- black-frame wait count
- same-action streak max
- observe-before-act ratio
- average turn duration
- screenshot capture failures
- RAM read availability rate

### Why this matters
The agent may be working against a sick harness.
Without these signals, failures get misattributed to the model.

## Layer 3 — Progress health

This answers: **is the run meaningfully advancing?**

Recommended signals:

- current milestone
- furthest milestone
- time since last milestone
- unique map states visited
- unique tiles or approximate locations visited
- first-battle detected/completed
- map transition count
- progress verdict: improving / stalled / regressing

### Why this matters
A run can be healthy but useless.
Progress health tells you whether the autonomy is actually going anywhere.

## Operator views to build

## View A — Live console / log view

Good for immediate debugging.
Should show:

- turn number
- action plan summary
- selected action
- milestone change
- supervisor interventions
- stuck warnings

## View B — Local trace viewer

Good for post-run diagnosis.
Should show:

- observation timeline
- screenshots
- action timeline
- token usage
- milestone history
- intervention history

`pss-mgba` already points strongly in this direction.

## View C — Lightweight dashboard

Good for glanceable monitoring during autonomous runs.
Should show:

- run health
- harness health
- progress health
- last screenshot thumbnail
- alert state

This dashboard does not need to be fancy at first.
It just needs to be truthful.

## Suggested alert states

Use simple states at first.

### GREEN
- bridge alive
- recent observation exists
- actions are executing
- no major repetition or stuck escalation
- progress still plausible

### YELLOW
- alive, but something looks off
- high supervisor activity
- no milestone progress for too long
- repeated failed movement edges
- rising same-action streaks

### RED
- bridge down
- repeated screenshot or tool failures
- clear repetition loop
- state obviously invalid
- run not progressing and likely wasting cost

## Suggested operator actions by alert level

### GREEN
- keep watching lightly
- let autonomy continue

### YELLOW
- inspect latest screenshots and recent actions
- decide whether to let it continue for more evidence
- consider bounded intervention

### RED
- stop run
- record failure mode
- fix harness or experiment setup before restarting

## Autonomy modes

The system should support explicit autonomy modes.

## Mode 1 — Supervised short-run

Use for bring-up and new changes.

Properties:

- short time window
- close human observation
- stronger stop conditions

## Mode 2 — Bounded autonomous run

Use for milestone attempts.

Properties:

- fixed time budget
- clear oracle
- visible monitoring
- predefined stop or review point

## Mode 3 — Long exploratory autonomy

Use only after the earlier modes are trustworthy.

Properties:

- longer run window
- stronger dashboard visibility
- alert thresholds matter more
- post-run review required

## Recommended monitoring metrics for version 1

If you want a good first version, track these first:

1. turn number
2. current milestone
3. furthest milestone
4. last action
5. time since last action
6. supervisor interventions
7. stuck events
8. same-action streak max
9. tool error count
10. RAM available/unavailable

These ten metrics already give a lot of leverage.

## Recommended derived metrics for version 2

Later, add:

- unique positions visited
- map transition count
- progress velocity
- cost per milestone
- milestone consistency across runs
- intervention density over time

## Suggested first monitoring implementation

Use what `pss-mgba` already has and tighten it into an operator-facing workflow:

1. console logs for live awareness
2. events trace for post-run diagnosis
3. metrics endpoint for Grafana
4. local viewer for screenshot timeline

Then add a small explicit health summary layer on top.

## Recommended health summary block

At any time, the system should be able to summarize itself like this:

```text
RUN: alive
TURN: 37
MILESTONE: player-control-reached
LAST ACTION: hold Up
HARNESS: yellow
STUCK EVENTS: 2
SUPERVISOR: 18
RAM: available
PROGRESS: stalled for 4m
RECOMMENDATION: inspect recent movement loop
```

This kind of summary is incredibly useful.

## My recommendation

Do not define success as "fully autonomous".
Define success as:

> autonomously acting, continuously observable, and easy to diagnose when wrong.

That is a much more serious standard.
