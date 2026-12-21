---
name: iggybot
description: Iggybot workflow. Routes a goal or a spec file to the feature, bug or refactor procedure, then plans, builds, verifies on the real app, reviews and reports with evidence.
argument-hint: <goal in plain words, or the path to a spec file>
disable-model-invocation: true
---

# Iggybot

Iggybot Generates Greatness, You Better Oversee Things.

Request: $ARGUMENTS

## Rules for every task

1. Make the smallest change that meets the goal. Add no file, helper or abstraction the goal does not need.
2. Prove it works on the real thing. Passing tests and lint are required, and they are not proof.
3. Fix the cause, not the symptom.
4. On project rules, the project's `CLAUDE.md` wins over this skill.
5. Mark every claim in a report as measured, inferred or guess. Never hand the human a check you could run yourself.

## Project files

Each project keeps its own facts in `.claude/iggybot/`:

- `verify.md`: how to launch the app, drive a feature, capture evidence, and what costs money.
- `protected.txt`: path patterns that need a human before they change.

If `verify.md` is missing, draft one from the README, `CLAUDE.md` and the project's scripts, show it, and wait.

Runtime state also lives there: `task.md`, `approved.txt`, `verdicts.tsv`, `evidence/`, `done/`.

## Flow

### 1. Intake

- If the request is a file path, read it as the spec, plus every file it references. Otherwise the request is the goal.
- Restate the goal in your own words and name the smallest change that meets it.
- Pick the route: `feature` (new or changed behavior), `bug` (something is wrong), `refactor` (structure changes, behavior does not). If none fits, say so and stop.
- The working tree must be clean. Create a branch `<route>/<short-name>`.
- Write `.claude/iggybot/task.md` with these sections: Goal, Route, Done check, Plan, Decisions, Status.

Do not wait for approval here.

### 2. Plan

- Read `procedures/<route>.md` in this skill's folder and follow it.
- Write the plan into `task.md`: the files to change, the tests, and a done check that can pass or fail.
- Settle an open question by running something in a scratch directory when that is possible. Ask only when it is not.

### 3. Risk check

- Launch the `iggybot-risk-router` subagent. Give it the goal and the planned file list, nothing else.
- Append one line to `.claude/iggybot/verdicts.tsv`: date, task, verdict, reasons, and later whether the human changed the plan.
- `AUTO`: continue.
- `STOP`: show the plan and the router's question, then wait. After a yes, write each approved protected file to `.claude/iggybot/approved.txt`, one path per line.

### 4. Build

- Follow the procedure. Commit each unit once its check passes.
- Then run `~/.claude/skills/iggybot/scripts/path-check.sh`. If it prints any file, stop, show the list, and wait.

### 5. Verify

- Follow `verify.md`. Run the changed behavior on the real app.
- Save the proof in `.claude/iggybot/evidence/`: screenshots, command output, values read back.
- Run the project's tests and lint.
- Record one verdict: `VERIFIED`, `NOT VERIFIED` or `INCONCLUSIVE`. Inconclusive is not a pass. Stop and report it.

### 6. Review

- Launch the `iggybot-reviewer` subagent, fresh, with exactly this prompt: `Review the task in .claude/iggybot/task.md.` Give no summary and no hints.
- On `NEEDS CHANGES`: fix every blocker and major, verify again, and review again with a new reviewer.
- After three rounds that end in `NEEDS CHANGES`, stop and report the open findings to the human.

### 7. Finish

Write a brief the human can read in one minute:

- What changed.
- The one decision that mattered, and why.
- The evidence: paths, commands and their output.
- The router verdict, the review verdict and the number of rounds.
- Unproven findings, listed as unproven.
- Any mistake seen for the second time. Propose the lint, test or CI check that would prevent it. Do not build it in this task.

Then push the branch. A hook blocks the push when evidence is missing or a protected file changed without approval.

After the push, move `task.md` and `evidence/` into `.claude/iggybot/done/<task>/` and delete `approved.txt`.

## Always ask first

- Merging, pushing to the default branch, or force-pushing.
- Deleting data.
- Anything `verify.md` marks as costing money.
