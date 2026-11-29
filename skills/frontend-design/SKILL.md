---
name: frontend-design
description: Create distinctive, production-grade frontend interfaces with high design quality and a clear visual point of view. Use when building or styling web components, pages, applications, posters, landing pages, dashboards, React components, Vue components, or HTML/CSS layouts, especially when the user asks for a polished or beautified UI.
license: Complete terms in LICENSE.txt
---

# Frontend Design

Build real, working frontend code with strong aesthetic intent. Avoid generic AI-looking outputs.

## Core Objective

Create interfaces that are:

- Functional and production-grade
- Visually striking and memorable
- Cohesive around one clear design direction
- Refined to a high level of finish

## Required Workflow

Copy and follow this checklist for every request:

```text
Design Build Checklist
- [ ] Understand purpose, user, and technical constraints
- [ ] Commit to one bold aesthetic direction
- [ ] Define a memorable differentiation hook
- [ ] Implement working code for the requested stack
- [ ] Apply typography, color, motion, and spatial polish
- [ ] Validate accessibility and responsiveness
- [ ] Self-critique against anti-generic rules
```

## 1) Understand Context Before Coding

Extract or infer:

- Purpose: what the interface does
- Audience: who will use it
- Tone: emotional and visual mood
- Constraints: framework, performance, accessibility, browser/device targets
- Deliverable: component, page, app shell, poster-like artifact, etc.

If key constraints are missing, ask focused clarification questions before implementation.

## 2) Pick a Bold Aesthetic Direction

Choose one explicit direction and commit:

- Brutally minimal
- Maximalist chaos
- Retro-futuristic
- Organic/natural
- Luxury/refined
- Playful/toy-like
- Editorial/magazine
- Brutalist/raw
- Art deco/geometric
- Soft/pastel
- Industrial/utilitarian
- Any other clear, defensible style

State a one-line concept and a one-line "memory hook" (the single thing users should remember).

## 3) Implement Production-Grade Code

Ship functional code in the requested stack (`HTML/CSS/JS`, `React`, `Vue`, etc.), not mock snippets.

Implementation standards:

- Respect project conventions and existing architecture
- Use semantic HTML and accessible interaction states
- Make responsive behavior intentional, not accidental
- Keep code maintainable (tokens, variables, reusable patterns)
- Match complexity to vision (minimal = restraint, maximal = richer systems)

## 4) Aesthetic Execution Standards

### Typography

- Use distinctive, characterful font choices appropriate to the concept
- Pair display and body fonts intentionally
- Define a clear type scale and rhythm
- Avoid defaulting to generic UI fonts unless user constraints require it

### Color and Theme

- Use CSS variables/design tokens for consistency
- Favor strong palette hierarchy (dominant tones + intentional accents)
- Avoid timid, evenly weighted palettes

### Motion and Interaction

- Use motion with purpose (entrance, emphasis, feedback, delight)
- Prefer CSS-first motion in plain HTML implementations
- In React ecosystems, use motion libraries when available and justified
- Prioritize high-impact sequences (page load reveals, staggered choreography)

### Spatial Composition

- Compose with deliberate rhythm: whitespace, density, and hierarchy
- Use asymmetry, overlap, or grid-breaking elements when it supports the concept
- Avoid default "template-like" compositions

### Backgrounds and Surface Detail

- Build atmosphere with layered visual treatment where appropriate
- Use effects intentionally: gradient meshes, grain/noise, geometric motifs, borders, shadows, translucency
- Keep decoration coherent with the chosen concept

## Anti-Generic Guardrails

Never deliver cookie-cutter output. Specifically avoid:

- Recycled "AI aesthetic" patterns with no contextual point of view
- Predictable component layouts with no differentiation
- Color and typography choices that ignore brand/tone context
- Random visual effects not tied to the core concept

Every design should feel intentionally authored for that request.

## Accessibility and Quality Baseline

Always ensure:

- Contrast is sufficient for primary text and controls
- Keyboard focus visibility is preserved
- Hover-only affordances have keyboard/touch equivalents
- Motion respects reduced-motion preferences when practical
- Layout works across target breakpoints

## Output Contract

When presenting work, include:

1. Chosen aesthetic direction and memory hook
2. What was implemented (component/page/app scope)
3. Key design decisions (type, color, motion, composition)
4. Any constraints/trade-offs and how they were handled

## Quick Self-Review Before Finalizing

- Is the style clearly intentional and memorable?
- Does the implementation actually run and satisfy the request?
- Would this still look strong without animations?
- Is it different from generic AI-generated UI output?
- Is the complexity level appropriate for the chosen aesthetic?
