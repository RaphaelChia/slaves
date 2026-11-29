---
name: ui-check
description: >-
  Audits one user-named UI topic for mobile responsiveness, Fitts's law,
  whitespace grouping, over-explaining mobile copy, excess borders and
  padding, and missing codebase-cohesive micro-animations. A Gemini 4
  Hydrogen subagent decides the findings; the main thread implements; a
  Grok 4.6 subagent reviews only that UI diff; the main thread accepts
  or rejects each review point and implements the final fix. Use only when
  the user invokes ui-check or /ui-check.
disable-model-invocation: true
---

# ui-check

Apply this skill only when the user invokes it (`ui-check` or `/ui-check`). Do not auto-start it from ambient UI work.

You are the orchestrator. You find issues and you implement. Subagents decide or review. They do not edit files.

Invoking this skill authorizes implementation after the decision step, and a second implementation after you accept review points. Do not insert a low-vs-high or "should I implement?" pause.

## Topic

The user names the topic: a screen, flow, component, or route. Audit only that topic.

No topic: stop and ask which screen or component. Do not scan the app.

## Audit areas

Read the topic's UI and the surrounding patterns in the repo before writing findings. Check only these areas:

1. Mobile responsiveness
2. Mobile usability (Fitts's law amongst other law)
3. Lack of whitespace and hierarchical grouping between copy and elements
4. Mobile copywriting that over-explains
5. Too much border or padding
6. Lack of codebase-cohesive micro-animations

A miss that is not in this list is out of scope. Do not file it.

For animations, quote an existing motion pattern in the repo (component, duration, easing) before calling motion missing. If the repo has no motion language, say so. Do not invent a new animation system.

Before a control change, name the journey in one line: entry, intent peak, conversion, declared success. If the leak is an earlier handoff, the finding belongs on that step.

## Loop

Run these steps in order. One topic. One pass.

### 1. Findings

Use the real component, the copy on screen, and a mobile viewport. Skip an area that is clean. Zero findings: tell the user, and stop. Do not launch a subagent to invent work.

For each finding use this shape. Solutions must be different changes, not three wordings of one change. Two solutions are enough when a third would be fake.

```markdown
### F1. Short title

Area: one area from the list
Where: file, component, control
Journey: entry → intent peak → conversion → declared success
Wrong: what is wrong
Why: why that fails on this screen
In real use: one concrete moment (hand, viewport, the sentence the user actually sees)

1. Solution A
2. Solution B
3. Solution C
   Recommendation: A
   Why: one or two sentences
```

Show this list to the user, then go to step 2 in the same turn.

### 2. Decision subagent

Launch one Task subagent. It decides every finding. It does not edit files.

- `subagent_type`: `generalPurpose`
- `model`: `gemini-4-hydrogen-high`
- `run_in_background`: false
- If that slug is rejected, do not substitute another model. Tell the user the slug failed and stop.

The subagent does not see this conversation. Put all of this in its prompt:

- The topic and any constraint the user stated, verbatim.
- Every finding in the shape above, including solutions, recommendation, and why.
- Files it should read. Tell it to open those files before deciding.
- Decide from the six areas, the journey, and patterns already in the repo.
- Reject a finding the code does not support. Narrow a finding that is partly right.
- Prefer the change that removes the failure with the smallest visual system. Do not add a new pattern when the repo already has one.
- Return one block per finding:

```markdown
### F1

Verdict: accept | reject | narrow
Choice: solution letter, or the narrowed change
Implement: the exact UI change
Leave: what not to touch
Why: one or two sentences
```

- Do not edit files. Do not implement.

Show the user the verdicts in a few lines, then implement.

### 3. Implement the decision

Implement only accepted and narrowed items. A reject is not implemented.

Match existing components, spacing, type, and motion. Do not restyle neighboring screens. Do not run database commands.

If the decision accepts nothing, stop. Do not launch the review.

### 4. UI review subagent

Launch one Task subagent on the UI just implemented. It does not edit files.

- `subagent_type`: `generalPurpose`
- `model`: `cursor-grok-4.6-medium`
- `run_in_background`: false
- If that slug is rejected, do not substitute another model. Tell the user the slug failed and stop. Leave the step 3 change in place.

Prompt it with:

- The topic, the verdicts, and the exact files and diff hunks from step 3. Exclude other dirty work in the tree.
- Review only that UI. Same six areas. Ignore backend, data loading, and auth.
- For every point, return the finding shape from step 1, plus severity `must-fix` or `optional`.
- Omit a point that has no concrete UI change. Do not invent issues to fill the format.
- Do not edit files.

### 5. Final call

For every review point, read the cited UI before changing it. Then decide. You may reject a recommendation.

For each point:

1. Restate the claim (file, control, what the user would see).
2. Read the cited code. Do not trust the reviewer's summary of it.
3. Mark it confirmed, overstated, or hallucinated.
4. Hallucinated, or the cited code does not exist: reject it. Do not implement.
5. Overstated: accept only the part the screen supports, or reject it.
6. Confirmed: accept or reject the recommendation. Say why in one or two sentences.

Show this before editing:

```markdown
### [accept | reject] Short title

Claim check: confirmed | overstated | hallucinated
Reviewer recommendation: letter and the change
Call: accept or reject
Why: one or two sentences
```

Implement only accepted calls. Use the recommended solution when you accept. Do not launch another review. Do not ask the user to pick among the solutions.

## Subagent rules

- One decision subagent, then one review subagent. Never in parallel. Never a third pass.
- Parent implements. Subagents do not.
- Do not resume a subagent. Each launch starts fresh.
- Decision model is `gemini-4-hydrogen-high`. Review model is `cursor-grok-4.6-medium` (Grok 4.6).
- When you mention a subagent to the user, link it as `[Name](id)` using the id the Task tool returned.

## Done

Stop with a short list: findings, hydrogen verdicts, what shipped, review calls you accepted, review calls you rejected. Do not open a new audit of the same topic.
