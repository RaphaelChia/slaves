# Phase File Templates

Copy the relevant template into `/phellmds/` when starting a phase. Append and refine as interviews progress.

## architect-progress.md

Create this file at the start of architect mode. Update it **every turn** — it is the resume manifest when context is lost, compacted, or the user returns in a new chat.

```markdown
# Architect Mode — Progress

> Last updated: YYYY-MM-DD
> Active phase: 1 — Overview

## Phase Status

| Phase | File | Status | Signed off |
| ----- | ---- | ------ | ---------- |
| 1 Overview | overview.md | in_progress | — |
| 2 User Stories | user_stories.md | not_started | — |
| 3 Technical Specs | technical_specs.md | not_started | — |
| 4 Implementation Plan | implementation_plan.md | not_started | — |

Status values: `not_started` | `in_progress` | `signed_off`

## Resume Context

**Last question asked:**
**Next gap to resolve:**
**Blockers:**

## Session Log

<!-- Append-only. Keep last 3–5 entries. One line each. -->
<!-- YYYY-MM-DD: [action] — e.g., "Drafted hypothesis, asked about target user" -->
```

## overview.md

```markdown
# Overview

## Core Hypothesis
<!-- One sentence: we believe X for Y will achieve Z -->

## Problem Statement

## Target User

## Success Criteria

## Non-Goals

## Constraints
<!-- time, team, budget, compliance, tech stack limits -->

## Key Risks

## Open Questions
```

## user_stories.md

```markdown
# User Stories

## Actors

## MVP Stories
<!-- As a [actor], I want [action], so that [goal] -->
<!-- Acceptance criteria per story -->

## Later (Post-MVP)

## Explicit Exclusions
```

## technical_specs.md

```markdown
# Functional Specifications

## System Context

## Components

## Data Model

## API / Contracts

## Auth & Authorization

## Persistence

## Observability

## Local Development

## Kubernetes / Production
<!-- pods, storage volumes, config maps, secrets, networking, scaling -->

## Open Technical Questions
```

## implementation_plan.md

```markdown
# Implementation Plan

> Signed off: [ ] — Do not write application code until checked.

## Prerequisites

## Phase A — Foundation
- [ ] Task (done when: …)

## Phase B — Core Features
- [ ] Task (done when: …)

## Phase C — Hardening & Ops
- [ ] Task (done when: …)

## Verification Checklist
```
