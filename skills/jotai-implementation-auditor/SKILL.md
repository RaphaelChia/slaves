---
name: jotai-implementation-auditor
description: Audits and improves Jotai hook usage consistency. Use when working on Jotai atoms, atom consumers, localStorage-backed state, or when reviewing React components for `useAtom` vs `useSetAtom` vs `useAtomValue` correctness and hydration guard anti-patterns.
---

# Jotai Implementation Auditor

## Goal

Keep Jotai usage minimal and explicit:

1. If a component only writes state, use `useSetAtom`.
2. If a component only reads state, use `useAtomValue`.
3. If a component both reads and writes, use `useAtom`.
4. Do not add `mounted`/`isMounted` guards just to "align" localStorage-backed atom values.
5. Keep atom identity stable and avoid atom recreation inside render.
6. Prefer derived atoms/selectors for computed state over repeated component-level computation.

## When To Apply

Apply this skill when:

- editing files that import from `jotai` or `jotai/utils`
- adding or refactoring atoms
- reviewing performance/render behavior of atom consumers
- touching localStorage-backed atoms or persistence logic

## Implementation Rules

### 1) Choose the narrowest hook

- **Write only**: `const setX = useSetAtom(xAtom)`
- **Read only**: `const x = useAtomValue(xAtom)`
- **Read + write**: `const [x, setX] = useAtom(xAtom)`

Do not default to `useAtom` if one side is unused.

### 2) Keep imports aligned with actual usage

- Remove unused `useAtom` imports after splitting into value/setter hooks.
- Prefer importing only what is required in each file.

### 3) Remove mount-guard anti-patterns for persisted atom state

Avoid patterns such as:

- `const [mounted, setMounted] = useState(false)`
- `const [isMounted, setIsMounted] = useState(false)`
- `if (!mounted) return null`
- effects that only set mounted true to delay rendering of localStorage-backed atom values

If state is persisted with Jotai storage helpers, rely on atom behavior rather than UI mount flags.

### 4) Keep localStorage handling inside atom layer

- Prefer atom-level persistence (`atomWithStorage` or existing project utility) over component-level `localStorage` sync.
- Do not duplicate storage synchronization in components when atoms already own persistence.

### 5) Keep atom references stable

- Do not inline `atom(...)` in render.
- If atom creation must happen in component scope, memoize with `useMemo`/`useRef`.
- Prefer module-level atom declarations by default.

### 6) Prefer derived atoms for computed values

- Move reusable computed logic into derived atoms instead of recomputing in many components.
- Keep heavy computation outside render paths (actions/write atoms or async loaders), then store results in atoms.

### 7) Split state by update patterns

- If parts of an object change independently, use focused subscriptions (`selectAtom`/`focusAtom`) to reduce rerenders.
- For list-like state, use `splitAtom` when item-level updates are needed.
- If the whole object updates together frequently, avoid over-fragmenting and keep state simple.

### 8) Persisted atom behavior: configure intentionally

- Choose `atomWithStorage` `getOnInit` behavior deliberately:
  - keep default when initial-first render is acceptable
  - set `getOnInit: true` when stored value should be read on init in SPA/client contexts
- Use `RESET` for explicit storage key clearing when reset semantics are required.
- For untrusted stored JSON, prefer validation (`createJSONStorage` with validation or storage validator helper).

### 9) Keep observed components small

- Subscribe close to where values are rendered.
- Avoid large components that observe many unrelated atoms.
- Extract subcomponents so only needed areas rerender.

## Review Checklist

- [ ] Every atom consumer uses the narrowest hook for its needs.
- [ ] No component keeps unused read value or unused setter.
- [ ] No `mounted`/`isMounted` hydration guard exists solely for localStorage-backed atoms.
- [ ] Persistence logic is centralized in atoms, not repeated in UI components.
- [ ] Imports are clean and minimal after refactor.
- [ ] Atoms are not recreated during render.
- [ ] Derived/focused atoms are used where they clearly reduce unnecessary rerenders.
- [ ] Storage options (`getOnInit`, `RESET`, validation) are chosen intentionally when persistence exists.
- [ ] Components observing atoms are kept small and scoped.

## Quick Audit Commands

Use ripgrep to find likely violations:

```bash
rg "useAtom\\(" app components lib
rg "useState\\((false|true)\\).*mounted|isMounted|hasMounted" app components lib
rg "localStorage" app components lib
rg "atom\\(" app components lib --glob "*.tsx"
```

Then refactor each match to the rules above.
