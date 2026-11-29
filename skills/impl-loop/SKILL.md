---
name: impl-loop
description: >-
  Runs a per-phase implementation loop. For each phase, surface open
  questions with 2-3 options and a recommendation, have an Opus 5.5
  subagent decide them from the requirement, the codebase, extensibility,
  and logical future-proofing, implement that phase, then have a Grok 4.7
  high subagent review only that phase. Every review point must include
  2-3 solutions, one recommendation, and why. Verify the review against the
  code for hallucinations, implement the recommended fixes that survive,
  then repeat for the next phase. Use only when the user invokes impl-loop
  or /impl-loop.
disable-model-invocation: true
---

# impl-loop

Apply this skill only when the user invokes it (`impl-loop` or `/impl-loop`). Do not auto-start it from ambient planning or review context.

You are the orchestrator. Subagents decide or review. You implement. One phase at a time. Finish the phase, including review fixes, before starting the next.

Invoking this skill authorizes implementation of each phase after its decision step. Do not insert a separate low-vs-high or "should I implement?" pause.

## Phases

Use the phases the user gave. If they named a plan file, use that plan's phases.

If no phases exist, split the request into the smallest sequence that can be implemented and reviewed independently. State that list once, then start phase 1. Stop and ask only when the split itself is a product choice the codebase cannot settle.

## Loop

For every phase, run these steps in order. Do not batch phases. Do not start the next phase early.

### 1. Open questions

Look only at this phase.

- No open questions: skip to step 3.
- A question the requirement and codebase can settle: do not wait for the user. In the same turn, show each question with 2-3 suggestions and one recommendation, then go to step 2.
- A question only the user can settle (missing product intent, audience, pricing, a preference with no codebase signal): stop. Ask with 2-3 suggestions and a recommendation. Continue only after they answer. Pass their answer to step 2 as a constraint, not as a question to reopen.

Suggestions are real alternatives, not restatements of one option.

### 2. Decision subagent

Launch one Task subagent. It decides every open question for this phase. It does not edit files.

- `subagent_type`: `generalPurpose`
- `model`: `claude-opus-5-5-low`
- `run_in_background`: false
- If that slug is rejected, do not substitute another model. Tell the user the slug failed and stop the loop.

The subagent does not see this conversation. Put all of this in its prompt:

- The phase goal and the requirement, verbatim where the user stated it.
- Each open question, the 2-3 suggestions, your recommendation, and any user answer that already constrains it.
- Files, symbols, and patterns it should read. Tell it to search the repo itself before deciding.
- Decide from the requirement, the codebase, openness to extension, maintainability, and logical future-proofing.
- Return one decision per question: the choice, why, what this phase must implement, and what to leave for later.
- Do not edit files. Do not implement.

If the user already answered a question, the decision must follow that answer.

Show the user the decisions in a few lines, then implement.

### 3. Implement this phase

Implement only this phase, using those decisions. Do not implement later phases. Do not widen the diff to neighboring refactors.

Follow the repo's existing patterns. Match the phase's verification to the kind of change (tests, typecheck, or the flow the user named). Do not run database commands.

### 4. Review subagent

Launch one Task subagent on what this phase just changed. It does not edit files.

- `subagent_type`: `generalPurpose`
- `model`: `grok-4.7-high-fast`
- `run_in_background`: false
- If that slug is rejected, do not substitute another model. Tell the user the slug failed and stop the loop.

Prompt it with:

- The phase goal and the decisions from step 2.
- The exact files and diff hunks that belong to this phase. Exclude other dirty work in the tree.
- Review only that slice for correctness, regressions, missed requirement, and maintainability.
- For every point, return all of the following. Omit a point that has no concrete change:
  - What is wrong, with file and symbol.
  - 2-3 solutions.
  - One recommendation.
  - Why that recommendation.
- Severity: must-fix or optional. Do not invent issues to fill the format.
- Do not edit files.

### 5. Show the review, check it, fix what holds

For every review point, show the user the 2-3 solutions, the recommendation, and why. Then check the point against the files before changing code.

For each point:

1. Restate the claim (file, symbol, behavior).
2. Read the cited code. Do not trust the reviewer's summary of it.
3. Mark it confirmed, overstated, or hallucinated.
4. Hallucinated, or the cited code does not exist: say so and do not implement a fix.
5. Overstated: implement only the part the code supports.
6. Confirmed: implement the recommended solution.

Do not run a second review. Do not ask the user to pick among the solutions. The recommendation is the fix, after this check.

### 6. Next phase

State what was fixed, then start the next phase at step 1. After the last phase, stop with a short list of phases, decisions, and fixes. Do not open a new review of the whole branch.

## Subagent rules

- One decision subagent and one review subagent per phase, in that order. Never in parallel with each other.
- Parent implements. Subagents do not.
- Do not resume a subagent into the next phase. Each launch starts fresh.
- Do not use a different reviewer or decision agent than the two models above.
- When you mention a subagent to the user, link it as `[Name](id)` using the id the Task tool returned.

## Review point shape

Use this shape both in the review prompt and when you relay the review:

```markdown
### [must-fix | optional] Short title
Claim: file, symbol, what is wrong.
1. Solution A
2. Solution B
3. Solution C (omit if only two real options exist)
Recommendation: A
Why: one or two sentences.
Check: confirmed | overstated | hallucinated — what the code actually says.
```
