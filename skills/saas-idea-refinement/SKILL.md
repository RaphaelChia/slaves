---
name: saas-idea-refinement
description: Refines raw SaaS ideas into a validated product thesis with clear problem definition, target customer, value proposition, MVP scope boundaries, and assumptions to test. Use when the user has an early concept or brain dump and needs a concrete, execution-ready idea before creating user stories.
---

# SaaS Idea Refinement

## Scope

This skill turns rough concepts into a structured, testable product idea.

- Input is raw idea material (notes, brain dump, rough concept).
- Output is a refined product thesis and MVP direction.
- Do not generate full user story backlogs here.
- Do not perform technical implementation contracts (data/auth/routes/backend mapping).

## Required Inputs

Collect these inputs first:

1. Idea summary (required)
2. Target customer guess (required; who you think this is for)
3. Problem to solve (required)
4. Context constraints (optional): timeline, team size, budget, technical limits
5. Market/context assumptions (optional): competitors, existing alternatives

If any required input is missing, ask concise blocking questions first.

## Workflow

### 1) Clarify Problem and Customer

- Identify primary actor (initial ICP/persona).
- Rewrite the problem as a concrete pain statement.
- Validate pain quality:
  - frequency (how often it happens)
  - severity (how costly/painful it is)
  - current workaround (what users do today)

### 2) Define Value Proposition

- State the promised outcome in user language.
- Explain why this approach is better than current alternatives.
- Capture differentiation clearly (speed, cost, quality, convenience, trust, etc.).

### 3) Map the Core Value Loop

Define the simplest loop:

- Trigger: what causes user to start
- Action: what user does in product
- Outcome: value user gets
- Repeat reason: why they return or continue

If the loop is weak, revise the idea before proceeding.

### 4) Set MVP Scope Boundaries

For initial launch, define:

- Must-have capabilities (minimum set to deliver core value loop)
- Explicit out-of-scope items
- Non-goals to prevent feature creep

Classify candidate capabilities as:

- `Now` (MVP)
- `Later` (V2/V3)
- `Not now` (defer/ignore)

### 5) Identify Risks and Assumptions

List top assumptions and failure risks:

- Customer risk (wrong target user)
- Problem risk (pain not strong enough)
- Solution risk (workflow not compelling)
- Feasibility risk (hard to deliver in constraints)
- Adoption risk (low willingness to switch/pay)

For each, add:

- Why it matters
- Evidence confidence (`high`/`medium`/`low`)
- Fast test to validate

### 6) Produce Recommendation

Give one recommendation:

- `proceed` (idea is coherent and testable)
- `proceed-with-revisions` (promising but needs fixes first)
- `pivot` (core assumptions likely wrong)
- `pause` (insufficient evidence/problem clarity)

Include rationale and immediate next steps.

## Output Template (Use Exactly)

```markdown
## Refined Idea
- Product Thesis:
- Target Customer (Primary Actor):
- Core Problem:
- Current Alternatives:
- Value Proposition:
- Differentiation:

## Core Value Loop
- Trigger:
- Action:
- Outcome:
- Repeat Reason:

## MVP Scope
- Must Have (Now):
- Later (V2/V3):
- Not Now:
- Non-Goals:

## Assumptions and Risks
- [Risk/Assumption]:
  - Type:
  - Confidence:
  - Why It Matters:
  - Validation Test:

## Recommendation
- Verdict: proceed | proceed-with-revisions | pivot | pause
- Rationale:
- Immediate Next Steps:

## Handoff
- Ready for `saas-idea-to-user-story`: yes | no
- If no, blocking gaps:
```

## Question Policy

- Ask only high-impact questions that unblock refinement.
- Keep question sets short (max 5 at a time).
- If non-critical details are missing, proceed with explicit assumptions.

## Quality Gate

Before finalizing output, verify:

- Problem is specific and user-centered.
- Customer and pain are explicitly linked.
- Value proposition and differentiation are concrete.
- MVP scope has clear boundaries.
- Risks include at least one fast validation test.
- Output is ready to hand off to `saas-idea-to-user-story`.

## Boundaries and Handoffs

- Hand off to `saas-idea-to-user-story` once product thesis and MVP boundaries are clear.
- Hand off to `saas-user-story-refining` only after story backlog exists.
- Stay focused on ideation refinement, not implementation planning.
