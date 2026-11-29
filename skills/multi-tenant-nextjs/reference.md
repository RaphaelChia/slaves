# Multi-Tenant Next.js — Reference

Companion detail for [SKILL.md](SKILL.md). Read when implementing or debugging
soft-nav detection, bootstrap, or cache seeding.

## Soft vs hard — accurate request picture

### Soft navigation

1. Browser keeps the existing document and React root.
2. Next issues an RSC fetch for the destination (Flight payload).
3. Shared layouts may re-execute on the server for that RSC request.
4. Client shell components that already mounted typically stay mounted.
5. `{children}` for the new segment streams/swaps in.
6. React Query / Jotai state survive unless you intentionally remount providers.

### Hard load

1. Full HTML document request.
2. Server renders layouts + page from scratch.
3. Client hydrates; providers mount cold.
4. Bootstrap + cache seed prevent a double-fetch waterfalls on first interactive paint.

## `isSoftNavigation` signals

Best-effort only. No official Next.js API
([discussion](https://github.com/vercel/next.js/discussions/49824)).

Check in roughly this order:

1. Search param `_rsc` present (when page passes `searchParams` in)
2. Header `rsc: 1`
3. Header `next-router-prefetch: 1`
4. Header `next-url` present
5. Header `next-router-state-tree` present
6. Fallback: `sec-fetch-dest: empty` **and** `sec-fetch-mode: cors`
   (useful when middleware/`NextResponse.next()` strips Next internal headers)

If any match → soft (or prefetch). Otherwise → treat as hard load.

### Implementation sketch

```ts
import { headers } from "next/headers";

export async function isSoftNavigation(options?: {
  searchParams?: Record<string, string | string[] | undefined>;
}): Promise<boolean> {
  if (options?.searchParams && Object.hasOwn(options.searchParams, "_rsc")) {
    return true;
  }

  const h = await headers();
  if (h.get("rsc") === "1") return true;
  if (h.get("next-router-prefetch") === "1") return true;
  if (h.get("next-url")) return true;
  if (h.get("next-router-state-tree")) return true;

  if (h.get("sec-fetch-dest") === "empty" && h.get("sec-fetch-mode") === "cors") {
    return true;
  }

  return false;
}
```

## `bootstrapOnHardLoad` sketch

```ts
import { unstable_rethrow } from "next/navigation";
import { isSoftNavigation } from "./is-soft-navigation";

export async function bootstrapOnHardLoad<T>(
  fetcher: () => Promise<T>,
  options?: { searchParams?: Record<string, string | string[] | undefined> },
): Promise<T | null> {
  if (await isSoftNavigation({ searchParams: options?.searchParams })) {
    return null;
  }
  try {
    return await fetcher();
  } catch (error) {
    unstable_rethrow(error);
    return null;
  }
}
```

Use `unstable_rethrow` so Next control-flow errors (`redirect`, `notFound`)
still propagate.

## Layout responsibilities

**Always (hard + soft):**

- `auth()` / session presence
- Cheap redirects (login, onboarding)
- Resolve active membership when needed for shell props that must stay correct

**Hard load only:**

- Aggregated shell bootstrap (profile, notifications, badges, etc.)
- Page-level bootstrap reads that would otherwise duplicate React Query work

Pattern:

```ts
const shellBootstrap = shellContext
  ? await bootstrapOnHardLoad(() => readMemberShellBootstrapWithContext(shellContext))
  : null;
```

## Cache seeder sketch

```tsx
"use client";

import { useQueryClient } from "@tanstack/react-query";
import { useState, type ReactNode } from "react";

export function QueryCacheSeeder({
  seed,
  children,
}: {
  seed: (qc: ReturnType<typeof useQueryClient>) => void;
  children: ReactNode;
}) {
  const queryClient = useQueryClient();
  useState(() => {
    seed(queryClient);
    return true;
  });
  return children;
}
```

Seed functions must use the centralized key factory:

```ts
queryClient.setQueryData(qk.workspace.profile(), bootstrap.profile);
queryClient.setQueryData(qk.notifications.inbox(), bootstrap.notifications);
```

## Workspace context sketch

```ts
export async function requireWorkspaceContext(options: {
  authErrorMessage: string;
}) {
  const session = await auth();
  if (!session) throw new Error(options.authErrorMessage);

  const userId = /* resolve from session.appUserId or email */;
  const workspaceId =
    session.activeWorkspaceId /* prefer claim */ ??
    /* fallback: earliest active membership */;

  const membership = /* active membership for userId + workspaceId */;
  if (!membership) throw new Error("No active workspace membership found.");

  return {
    admin,
    userId,
    workspaceId: membership.workspace_id,
    workspaceRole: membership.role,
  };
}
```

Rules:

- Prefer `session.activeWorkspaceId` when membership is still active.
- Fall back to a deterministic membership if the claim is missing/stale.
- Return role when authorization differs by role.

## Proxy / middleware sketch

```ts
// Early auth for member routes; preserve return path
if (isMemberRoute && !isAuthenticated) {
  const loginUrl = new URL("/login", req.nextUrl);
  loginUrl.searchParams.set(
    "redirectTo",
    `${req.nextUrl.pathname}${req.nextUrl.search}`,
  );
  return NextResponse.redirect(loginUrl);
}
```

Keep the matcher list in sync with layout-protected routes.

## `useSearchParams` decision tree

```
Is this component under a statically capable route?
  NO (e.g. members layout already dynamic via auth/DB)
    → Suspense not required for build; optional for UX streaming
  YES
    → Wrap the smallest client subtree that calls useSearchParams in Suspense
    → Or pass searchParams from a Server Component page prop instead
```

Root-level trackers that call `useSearchParams` should always be Suspense-wrapped
because they sit above/static-share with public routes.

## Why soft nav still feels fast

1. No full reload / remount of chrome
2. Expensive bootstrap skipped via `bootstrapOnHardLoad`
3. Warm React Query cache (`staleTime` typically 60s)
4. Prefetch may warm RSC payloads before click
5. Layout `auth()` cost is usually local session decode, not network to Google

## Debugging checklist

- Soft nav unexpectedly slow → is bootstrap still running? Log `isSoftNavigation()`.
- Soft nav always looks like hard load → middleware stripping headers; rely on
  `_rsc` / `sec-fetch-*` fallbacks.
- Flash of empty data on hard load → missing `QueryCacheSeeder` or wrong `qk`.
- Cross-tenant data leak → server path not using `requireWorkspaceContext`.
- Build fails on `useSearchParams` → component is on a static route; add Suspense
  or force dynamic intentionally at a Server Component boundary.
