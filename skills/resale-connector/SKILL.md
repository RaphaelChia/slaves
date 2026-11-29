---
name: resale-connector
description: >-
  Research and add a paid third-party connector on the existing seller-resale
  sidecar. Use when shipping a resale seller, a new vendor on seller-resale,
  or tickets under AIPAY-216.
---

# Resale connector

Ship on `apps/seller-resale` (port 8094). Do not add a Railway service, a new app, or a split-out seller. Match the closest client already in `packages/catalog/src/resale/`. Request shape follows the smoke: JSON, a URL, or binary.

Finish the research below and record it before any route exists. A failed smoke does not ship. Keys stay in the environment. Never put a key in Linear, git, a comment, a log, or this skill.

## Research first

Read the Linear child and its parent AIPAY-216. The child names the one call to sell and any blocker. The key is in 1Password, not in the issue. Do not paste it.

Then read the vendor's docs, pricing, and terms. Write the answers into the client comment and the `docs/deploy/real-products.md` cost row.

Answer these before coding:

1. **One billable operation.** The thing a payment buys. Method, URL, and auth as the vendor actually requires (header, raw token, or query). A query token is allowed only when there is no header, and it is never copied into the response or an error. A credential can be more than one env var; a partial set is a boot error. A key the vendor rejects stops the work. A second HTTP call is allowed only when it spends nothing more and the host is pinned to the vendor.
2. **Buyer vs operator.** Fields the buyer sends. Everything else is pinned in the client. Extra buyer fields are rejected. An input that changes the price is refused, or the ceiling is the dearest allowed input.
3. **Billable unit.** What the vendor charges for that one operation, on the plan we hold, in micro-USD. Ignore a dearer published pack. That number is `*_MAX_UPSTREAM_COST_MICRO_USD`. The dev sale is at or above it.
4. **Side effects.** A readiness probe is allowed only when it is unbilled and returns inside the gateway readiness budget. Otherwise `ready()` does not call the vendor, and a bad key fails on the paid call. Do not follow a redirect. Do not return a URL that still carries the key. Do not let the vendor fetch a buyer URL when that fetch is billable.
5. **Response.** JSON, binary, or both. Cap bytes. The buyer body must fit the 64KB paid-body cap. Strip secrets. If the licence requires attribution, the response carries it.
6. **Errors.** 401, 403, 402, and 429 already map in `resale-http.ts`. Also read a 200 body: quota and failure can sit there. An empty success is a product decision, because payment has already settled. Do not treat HTTP 200 as proof the buyer received the thing.
7. **Terms.** Resale allowed or not, attribution, and anything we must not store or return. No written permission is fine only when the child does not demand it. Do not list the product publicly until this is read.
8. **Smoke.** One throwaway call with the env key, before the route exists. Record HTTP status, whether the body is the thing the buyer paid for, and that it contains no key. Wrong key, empty payload, or terms that forbid the sale: stop.

Timeout and max response bytes come from that smoke and the vendor's limit, not a guess.

## Rules the copies already follow

- One payment, one billable vendor operation. No retry. Use `resaleFetch` + `throwUnlessOk` from `packages/catalog/src/resale-http.ts`. `resaleFetch` already refuses redirects.
- `ready()` calls the vendor only for an unbilled probe that fits the readiness budget.
- No credential → client `null` → product `not_configured`. Sidecar still boots. A partial credential set, a missing price, or a price below `*_MAX_UPSTREAM_COST_MICRO_USD` → boot error. USDC, 6 decimals, one atomic unit = one micro-USD. `pricedClient` in `apps/seller-resale/src/config.ts` enforces this.
- Buyer JSON is a closed field list (`rejectUnknown`). Provider settings stay in the client.
- Do not return a vendor URL that still carries the key. Do not let the vendor fetch a buyer-supplied URL when that fetch is billable.
- Map failure and emptiness in a 200 body before returning it as the product.
- Card line is `Powered by <Vendor>`, never "partnered with". `productBrandLine` owns the wording.

## Code, in this order

1. `packages/catalog/src/resale/<vendor>.ts` — scope, ceiling (micro-USD), timeout, max bytes, `REQUEST_SCHEMA`, `parse*Request`, `create*Client`.
2. Export it from `packages/catalog/src/index.ts`.
3. `packages/catalog/src/products.ts` — id, `FirstPartyProductId` union, product object, append `FIRST_PARTY_PRODUCTS`. Price env is `SUIPAY_PRICE_<ID>` with hyphens turned into underscores (`productPriceEnvKey`).
4. `packages/catalog/src/body-validator.ts` — one `case` calling the parser. The `never` default fails compile if you skip it.
5. `apps/seller-resale`: `products/routes.ts` (client slot + `post(...)`), `config.ts` (`pricedClient`), `app.ts` (empty client, health, readiness), `manifest.ts` (suggested price, must match the dev sale).

Gateway origin env is `SUIPAY_UPSTREAM_ORIGIN_<ID>` (`apps/gateway/src/env/product-env.ts`). Point it at the same origin as the other resale products. Seed walks `FIRST_PARTY_PRODUCTS` and refuses boot when real products are on and any origin is missing.

## Same-change lists

Add the product everywhere the existing resale products already appear:

- `infra/railway-topology.yaml` `seller-resale.products` (`rail: delegate`, dialects `mpp` + `x402`)
- `packages/dev-cli/src/processes.ts` origin default `http://localhost:8094`
- `.env.example` and `.env.testnet.example` — origin, commented price, commented `# KEY= # [secret]`
- `docs/deploy/real-products.md` route table + cost row (what one payment buys, timeout, ceiling, dev sale, basis)
- `docs/deploy/env-vars.md` and the product sentence in `docs/deploy/railway.md`
- `packages/e2e/tests/dev-env-parity.test.ts`
- price fixtures: `packages/catalog/tests/product-prices.test.ts`, `packages/e2e/tests/product-price-parity.test.ts`, `apps/gateway/tests/backend.test.ts`, `product-env.test.ts`, `managed-co-advertise-seed.test.ts`
- `apps/seller-resale/tests/health.test.ts` id list and manifesto length
- `packages/catalog/tests/resale-products.test.ts` for parser rejects

## Deploy

`seller-resale` already exists. Origin `seller-resale.railway.internal:8094` is already on gateway `SUIPAY_UPSTREAM_ALLOW`. Do not create a service.

After the code is on `dev`:

1. Redeploy `seller-resale` and `gateway`. Gateway must redeploy because it seeds every id in `FIRST_PARTY_PRODUCTS`.
2. On `seller-resale`: vendor key via the platform secret UI, and `SUIPAY_PRICE_<ID>` at or above the ceiling. Asset and decimals are already USDC / 6.
3. On `gateway`: the same `SUIPAY_PRICE_<ID>`, and `SUIPAY_UPSTREAM_ORIGIN_<ID>` equal to the other resale origins.
4. Check seller `GET /health` (`configured: true` only when the key is set) and `GET /health/services/<id>`. Absent key is `not_configured`, not an outage.
5. Confirm the id on gateway `GET /v1/services` as managed. A 503 `upstream_not_allowlisted` means the origin string is not on `SUIPAY_UPSTREAM_ALLOW`.

Local dev-cli already injects resale origins at `SUIPAY_SELLER_RESALE_PORT` (8094) once `processes.ts` has the new key.
