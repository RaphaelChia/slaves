---
name: saas-user-story-refining
description: Refines existing SaaS user stories into build-ready story contracts with acceptance criteria, data model changes, auth rules, routes/UI touchpoints, backend touchpoints, and done/test checks. Use when a user already has a story backlog and wants cohesive feature-by-feature planning for MVP execution.
---

# SaaS User Story Refining

## Scope

This skill handles only user story refinement.

- Input is an existing backlog of user stories.
- Output is a refined contract per story for implementation planning.
- Do not perform idea discovery or first-pass story generation.
- If the user provides only a brain dump, ask them to run `saas-idea-to-user-story` first.

## Required Inputs

Collect these before starting:

1. Story backlog (required)
2. Phase label per story if available (`MVP`, `V2`, `V3`)
3. Constraints (optional): timeline, team size, stack, compliance limits

If phase labels are missing, propose them with rationale.

## Core Rules

- Treat each story as the source of truth.
- Process story-by-story, feature-by-feature.
- Complete one story contract fully before moving to the next.
- Ask only blocking questions; avoid broad discovery.
- State explicit assumptions when details are missing.
- Give an evaluated recommendation per story.

## Workflow

### 1) Normalize Story

For each raw story:

- Rewrite in canonical format: `As a [user], I want [goal], so that [outcome]`.
- Remove ambiguity in actor, action, and outcome.
- Keep scope minimal and implementation-ready.

### 2) Fill Lightweight Story Contract

Produce all sections below for every story:

1. Story + acceptance criteria
2. Required data model changes
3. Auth/authorization rules
4. Routes/UI touched
5. Backend/API/server actions touched
6. Done checks + test checks
7. Recommendation

### 3) Ask Blocking Questions

- Ask up to 3 blocking questions per story.
- If missing details are non-blocking, continue with assumptions.
- Label assumptions with impact and validation question.

### 4) Recommend with Rationale

Choose one:

- `keep` (ready as-is)
- `split` (too large, needs decomposition)
- `merge` (overlaps with another story)
- `defer` (valid but not for current phase)
- `drop` (low value or redundant)

Rationale must cover value, effort, risk, and dependency impact.

## Output Template (Use Exactly)

```markdown
### Story [ID]: [Title]
- Story:
- Priority:
- Phase:
- Acceptance Criteria:
- Required Data Model Changes:
- Auth/Authorization Rules:
- Routes/UI Touched:
- Backend/API/Server Actions Touched:
- Done Checks:
- Test Checks:
- Recommendation:
- Open Blocking Questions:
- Assumptions (with impact):
```

## Batch Handling

If backlog is large (for example, 20 stories), process in batches of 5 unless user requests a different size.

After each batch, provide:

- Stories completed
- MVP/V2/V3 distribution
- Highest-risk dependencies
- Stories awaiting user answers
- Recommended next batch order

## Quality Gate

Before marking a story complete, verify:

- Every required section is filled.
- Acceptance criteria are testable and unambiguous.
- Auth rules and route visibility do not conflict.
- Data model changes match backend touchpoints.
- Recommendation is justified and actionable.

## Boundaries and Handoffs

- If the user asks for idea shaping, direct them to `saas-idea-refinement`.
- If the user has ideas but no stories, direct them to `saas-idea-to-user-story`.
- Stay within refinement and implementation-contract planning only.
