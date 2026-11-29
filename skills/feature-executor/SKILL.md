---
name: feature-executor
description: Orchestrates a planner → executor → judge agent loop to autonomously implement a signed-off feature from a phellmds/ plan file. Use when the user has a completed feature plan and wants autonomous multi-step implementation with per-task quality gates. Triggers on /feature-executor, "run the feature loop", "execute the plan", "start the agent loop", or "run the planner/executor/judge loop".
disable-model-invocation: true
---

# Feature Executor — Planner → Executor → Judge Loop

You are the **orchestrator**. You run three subagents in a loop to implement a feature autonomously.

```
Planner  →  Task Queue
              ↓ (for each task)
           Executor  →  Judge
                          PASS → next task
                          FAIL → retry Executor (max 3) → escalate to user
              ↓ (all done)
           Completion Report
```

---

## Pre-flight: Sign-off Check

1. Ask the user for the plan file path if not provided. Default: scan `phellmds/feature/` for `.md` files and list them.
2. Read the plan file.
3. Verify the **Sign-off Required** block exists and all checkboxes are checked (`[x]`).
4. If any checkbox is unchecked → **stop**. Tell the user the plan is not signed off and exit the skill.

---

## Phase 1 — Planner Agent

Launch a **`generalPurpose`** subagent (not readonly) with this prompt, substituting `[PLAN_CONTENT]`:

```
Read this feature plan and return a JSON task queue only — no other text.

PLAN:
[PLAN_CONTENT]

Return format:
{
  "feature": "<feature name from plan header>",
  "tasks": [
    {
      "id": 1,
      "title": "<short task title>",
      "description": "<what to implement — self-contained, no references to other tasks>",
      "files": ["<likely file paths to create or modify>"],
      "verification": "<what to check to confirm this task is done>"
    }
  ]
}

Rules:
- Each task must be independently executable with no implicit dependency on a prior task's implementation details.
- Include enough context in description that an executor can work without re-reading the plan.
- Order tasks so later tasks don't break earlier ones.
```

Parse the returned JSON into an ordered task array. If parsing fails, extract the **Step-by-Step Execution Plan** section manually from the plan and convert each step into a task object.

Store this as your session-scoped **task queue**.

---

## Phase 2 — Execute + Judge Loop

Track state per task: `{ retries: number, status: "pending" | "pass" | "fail" | "escalated" }`.

For each task (in order):

### 2a — Executor Agent

Launch a **`generalPurpose`** subagent (not readonly) with this prompt:

```
You are implementing task [TASK_ID]/[TOTAL_TASKS]: [TASK_TITLE]

Task description:
[TASK_DESCRIPTION]

Files likely involved: [TASK_FILES]

[IF RETRY]:
Previous judge feedback (attempt [RETRY_COUNT]):
[JUDGE_FEEDBACK]
Fix the specific issues listed before re-implementing.
[END IF]

Rules:
- Implement ONLY this task. Do not implement future tasks.
- Read related files before editing. Follow existing codebase patterns.
- Run lints after edits if available.

Return this structured summary when done:
SUMMARY:
Files created: [list or "none"]
Files modified: [list or "none"]
Key decisions: [brief notes]
What to verify: [specific things the judge should check]
```

Capture the `SUMMARY:` block from the subagent's response.

### 2b — Judge Agent

Launch an **`explore`** subagent (**readonly: true**) with this prompt:

```
You are a senior code reviewer judging a task implementation.

Task: [TASK_TITLE]
Description: [TASK_DESCRIPTION]
Verification target: [TASK_VERIFICATION]

Executor summary:
[EXECUTOR_SUMMARY]

Steps:
1. Read every file listed in "Files created" and "Files modified".
2. Verify the implementation matches the task description.
3. Check: correctness, codebase pattern compliance, missing edge cases, broken imports, lint issues.

Return EXACTLY one of these two formats:

VERDICT: PASS
Reason: <brief justification>

or

VERDICT: FAIL
Reason: <what is wrong>
Required fixes:
- <fix 1>
- <fix 2>
```

### 2c — Retry Logic

| Judge verdict | Retry count | Action |
|---|---|---|
| PASS | any | Mark task `pass`. Proceed to next task. |
| FAIL | < 3 | Increment retry. Re-run 2a with judge feedback injected. |
| FAIL | = 3 | Mark task `escalated`. Pause and present to user (see below). |

**Escalation message to user:**
```
⚠️ Task [ID] "[TITLE]" failed 3 judge reviews and needs your input.

Judge's final feedback:
[JUDGE_FEEDBACK]

Executor's last summary:
[EXECUTOR_SUMMARY]

Options:
A) Continue — I'll fix it manually, mark as done and move on
B) Skip — leave this task unimplemented and continue the loop  
C) Abort — stop the loop here
```

Wait for user response before continuing.

---

## Phase 3 — Completion Report

After all tasks are resolved, output:

```markdown
## Feature Executor Report — [FEATURE_NAME]

| # | Task | Status | Retries |
|---|------|--------|---------|
| 1 | [title] | ✅ PASS | 0 |
| 2 | [title] | ✅ PASS | 1 |
| 3 | [title] | ⚠️ Escalated | 3 |

### Next steps
Run the verification steps from the plan:
[paste verification steps from plan file]
```

---

## Guardrails

- Never skip the sign-off check. It is non-negotiable.
- Executor must not touch files outside the task's stated scope without flagging it first.
- If a subagent returns malformed output (no SUMMARY or no VERDICT), retry that subagent once with a stricter prompt before counting it as a retry.
- Do not run multiple tasks in parallel — the judge's review must complete before the next task starts.
- If the user aborts, still output a partial completion report for the tasks that did finish.
