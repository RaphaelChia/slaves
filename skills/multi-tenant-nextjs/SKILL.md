---
name: multi-tenant-nextjs
description: >-
  Multi-tenant Next.js App Router architecture with workspace-scoped auth,
  soft vs hard navigation, hard-load-only bootstrap, and React Query cache
  seeding. Use when designing or changing protected member layouts, workspace
  tenancy, soft navigation performance, bootstrapOnHardLoad / isSoftNavigation,
  QueryCacheSeeder, useSearchParams Suspense decisions, proxy/middleware auth
  guards, or server-action + React Query data flows in multi-workspace apps.
---

# Multi-Tenant Next.js Architecture

Portable architecture for App Router apps where each signed-in user operates
inside an **active workspace** (tenant), and soft navigations must stay fast
without skipping auth.

## Non-negotiable model

1. **Tenant = workspace**, not user alone.
2. Session carries `activeWorkspaceId` (JWT/session claim).
3. Every server data path resolves: `session → userId → active membership → workspaceId`.
4. Prefer a shared helper (e.g. `requireWorkspaceContext`) for server actions/reads.
5. Never trust client-supplied `workspaceId` as authorization by itself.

## Auth layering (defense in depth)

| Layer | Role |
|-------|------|
| `proxy` / middleware | Early redirect for unauthenticated member routes; preserve `redirectTo` |
| Route-group layout (e.g. `(members)/layout`) | Defense-in-depth `auth()` + onboarding/membership gates |
| Server actions / reads | Re-check auth + membership before any DB access |

- Keep protected paths declared in middleware/proxy **and** layout guards.
- Layout `auth()` may run on soft-nav RSC requests. That is fine if it stays
  **cheap** (cookie/JWT decode), not a remote IdP round-trip.

## Soft nav vs hard load (performance core)

### Soft navigation (`<Link>` / `router.push`)

- **Does** hit the server: fetches an RSC/Flight payload for the target route.
- **Does not** full-document reload: JS, React tree, client shell, Jotai, and
  React Query cache stay mounted.
- Shared client shell (sidebar/topbar/providers) persists; only `{children}` swaps.
- Skip expensive DB bootstrap; client should serve from React Query cache.

### Hard load (refresh, new tab, direct URL)

- Full document + hydrate.
- Run layout/page bootstrap against the DB.
- Seed React Query so first paint and first client fetch share the same data.

### Rule

```
Hard load  → fetch bootstrap → seed QueryClient → render
Soft nav   → return null bootstrap → client cache / hooks fetch as needed
```

Implement with:

- `isSoftNavigation()` — best-effort detection from Next internal RSC signals
  (`rsc`, `next-router-prefetch`, `next-url`, `next-router-state-tree`),
  `_rsc` query param, and `sec-fetch-*` fallback when middleware strips headers.
- `bootstrapOnHardLoad(fetcher)` — runs `fetcher` only when **not** soft;
  returns `null` on soft nav.

There is **no official Next API** for soft-nav detection; treat signals as
best-effort and keep auth guards independent of that optimization.

## Bootstrap + cache seed pattern

### Server page / layout

```ts
const bootstrap = await bootstrapOnHardLoad(() => readXxxBootstrap());
return <XxxPageClient bootstrap={bootstrap} />;
```

### Client

```tsx
if (!bootstrap) return <XxxView />; // soft nav: hooks/cache own the data

return (
  <QueryCacheSeeder seed={(qc) => seedXxxPageCache(qc, bootstrap)}>
    <XxxView />
  </QueryCacheSeeder>
);
```

### Seeders

- Seed with the same composable query keys the hooks use (`qk.*`).
- Seed **once** on mount (e.g. `useState(() => { seed(qc); return true })`),
  not in a render-time side effect loop.
- Layout seeds shell keys (profile, notifications, etc.).
- Pages seed page-domain keys.

### Query defaults

- Root QueryClient: `staleTime: 60_000`, `refetchOnWindowFocus: false`.
- Soft nav feels fast largely because warm cache + mounted shell, not because
  the server is skipped entirely.

## Rendering implications

### Dynamic member trees

A members layout that calls `auth()`, `cookies()`, `headers()`, or request-time
DB work opts the tree into **dynamic rendering**.

Consequences:

- `useSearchParams()` in a client page under that tree does **not** require a
  Suspense boundary to pass `next build`.
- The Suspense/`missing-suspense-with-csr-bailout` rule exists to protect
  **static prerender** shells. Already-dynamic routes never take that path.
- Still wrap `useSearchParams` in Suspense when the component lives on (or is
  shared into) statically capable routes (e.g. root analytics tracker).

### Do not confuse

| Mechanism | What it does |
|-----------|----------------|
| Layout Suspense around analytics | Only wraps that child, not sibling pages |
| `loading.tsx` | Implicit Suspense for the segment |
| Dynamic layout via `auth()` | Skips static CSR-bailout build error for descendants |

## Data access (stack-aligned)

- Default reads/writes: server actions (or dedicated server read fns).
- Client UI: TanStack Query hooks calling those reads; mutations invalidate `qk.*`.
- No direct Supabase from UI components.
- Re-validate inputs with Zod on the server.
- Jotai only for lightweight UI state, never tenant/server source of truth.

## Agent checklist

When adding a protected multi-tenant page/feature:

1. [ ] Auth: proxy matcher + layout guard + server-side workspace context
2. [ ] Scope all queries by resolved `workspaceId` from membership, not client input
3. [ ] Hard-load bootstrap via `bootstrapOnHardLoad` if the page has non-trivial initial data
4. [ ] Soft nav returns `null` bootstrap; client renders from hooks/cache
5. [ ] Seed cache with the same `qk` keys the hooks use
6. [ ] Keep layout auth cheap; put heavy DB work behind hard-load gates
7. [ ] Only add `useSearchParams` Suspense if the route can still be static
8. [ ] Preserve client shell across soft nav (do not remount providers unnecessarily)

## Anti-patterns

- Fetching full shell/page bootstrap on every soft nav
- Trusting client `workspaceId` without membership check
- Putting expensive DB work in layout without hard-load gating
- Assuming soft nav = “no server request”
- Assuming dynamic layout Suspense is required for every `useSearchParams`
- Seeding query cache with ad-hoc keys that hooks do not share
- Using Route Handlers for ordinary app CRUD when server actions suffice

## Additional resources

- Soft-nav detection details and code shapes: [reference.md](reference.md)
