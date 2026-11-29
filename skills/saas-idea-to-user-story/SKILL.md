---
name: saas-idea-to-user-story
description: Converts refined SaaS product ideas into detailed user stories in actor-action-goal format, organized by epics and phases. Use when the user has a product concept and needs a coherent story backlog before story-level technical refinement.
---

# SaaS Idea To User Story

## Scope

This skill converts product ideas into a structured user story backlog.

- Input is product concept material, not final stories.
- Output is detailed stories in actor-action-goal format.
- Do not perform story technical refinement (data/auth/routes/backend checks). That belongs to `saas-user-story-refining`.

## Required Inputs

Collect these inputs first:

1. Product concept summary (required)
2. Primary user personas/actors (required)
3. Core user outcomes / jobs-to-be-done (required)
4. Business constraints (timeline, team size, budget) (optional)
5. Product constraints (platform, region, compliance, integrations) (optional)
6. MVP intent (strict, balanced, or broad) (optional)

If required inputs are missing, ask concise blocking questions before drafting stories.

## Workflow

### 1) Normalize Idea Context

- Extract product goal, target user, and value proposition.
- Identify key domains/feature areas.
- Resolve ambiguous terms with short clarification questions.

### 2) Define Epics

- Group concept into epics (feature clusters).
- Keep epics user-outcome oriented, not implementation-layer oriented.
- Name each epic clearly and consistently.

### 3) Generate User Stories

For each epic, create stories in this format:

`As a [actor], I want [action], so that [goal/outcome].`

Rules:

- One user outcome per story.
- Avoid mixing multiple independent actions in one story.
- Keep language user-centric, not API/database-centric.
- Use consistent actor names and domain terminology.

### 4) Improve Story Quality

For each story, enforce:

- Clarity: unambiguous actor, action, and outcome.
- Testability: outcome is verifiable at behavior level.
- Independence: story can be implemented without requiring unrelated features.
- Value: clear end-user or business value.
- Size: split stories that are too broad.

### 5) Phase Classification

Assign each story to:

- `MVP`
- `V2`
- keep going if you deem necessary

Use value, dependency, and delivery constraints to justify placement.

### 6) Recommendation and Risk Notes

Per story, provide:

- Recommendation: `keep`, `split`, `merge`, `defer`, or `drop`
- One-line rationale
- Dependency notes if applicable

## Output Template (Use Exactly)

```markdown
## Epic: [Epic Name]

### Story [ID]

- Actor:
- Action:
- Goal:
- Full Story: As a [actor], I want [action], so that [goal].
- Phase: MVP | V2 | V3
- Recommendation: keep | split | merge | defer | drop
- Rationale:
- Dependencies:
- Open Questions:
```

## Quality Gate

Before finalizing output, verify:

- Every story uses actor-action-goal format.
- No story contains multiple unrelated goals.
- Phase labels are justified and coherent.
- Terminology is consistent across actors and epics.
- Output is ready to hand off to `saas-user-story-refining`.

## Boundaries and Handoffs

- If input is only raw/unstructured idea dump, suggest `saas-idea-refinement` first.
- If user asks for technical implementation contracts, hand off to `saas-user-story-refining`.
- Stay focused on generating and structuring user stories.
