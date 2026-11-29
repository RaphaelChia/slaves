# Technical Fit Scorecard

Read once architecture coverage is past the thin stage, and always before writing a plain-language translation. Purpose: surface technical deal-killers early, when they are cheap, rather than during security review, when they are expensive.

You flag fit. The AE decides whether to pursue. A good SE names a hard technical no quickly. Losing in week one costs nothing; discovering it in month four costs a quarter.

---

## Hard technical disqualifiers — surface these deliberately

If any of these is true and unresolvable, say so plainly in the Technical read and stop mapping a solution. Credibility here often returns as a referral or a re-engagement later. Do not keep translating past a hard no.

| Disqualifier | The question that surfaces it | Why it makes Utila the wrong technical answer |
|---|---|---|
| **Chain not supported** | "Which specific networks must be live at launch — and which are non-negotiable?" | If a mandatory chain isn't supported, nothing else matters. Ask early, ask for the full list. |
| **On-prem-only / air-gapped mandate** | "Does any policy require that key material never leave your physical infrastructure?" | Distinguish "in our cloud" (workable via Co-Signer) from "air-gapped, no SaaS control plane" (not workable). |
| **Jurisdictional key-residency requirement** | "Does any regulator require key material or signing to reside in a specific jurisdiction?" | Regulatory residency constraints are rarely negotiable. |
| **Regulated qualified-custodian requirement** | "Does your license require assets be held by a qualified custodian of record?" | This is a different product category. Identify it before investing cycles. |

These next items are **AE-owned**. Ask once if they come up naturally, then flag — do not run discovery to close them:

| Flag for the AE | The question if it surfaces | Why it is not yours |
|---|---|---|
| **No budget / no sponsor** | "Who on your side is driving this technically, and is there a commercial owner?" | You need a technical counterpart. Budget is the AE's problem. |
| **No dated trigger** | "Is there a launch, audit, or incident that makes the current architecture painful *now*?" | Useful context. Not a reason for you to manufacture urgency. |
| **Incumbent mid-contract** | "When does the current agreement renew, and which boxes does that vendor actually cover?" | You map the leftover architecture. The AE owns displacement timing. |

---

## Soft blockers — solvable, but must be scoped

These do not make Utila the wrong technical answer, but they must be named or they surface later as a stall. Put them in the AE handoff.

- **Migration from an existing provider.** Key migration, address continuity, ledger reconciliation. Ask who owns it and whether address continuity is required.
- **Security review length.** Ask how long their last vendor security review took, and who runs it.
- **Integration owner unnamed.** No named engineer means no technical path. Ask for the name; the AE owns getting them on a follow-up.
- **Compliance provider lock-in.** Existing screening contract may constrain the integration shape.
- **Custom chain or asset requirement.** Scope whether it's on the roadmap or genuinely absent.
- **Internal build already in flight.** A team mid-build defends its work. Find the missing layer, don't attack the build.
- **Sub-scale volume.** "How many wallets and how many transactions per month?" Below meaningful volume the architecture still matters for the map; the AE owns whether the economics work.

---

## Coverage & fit scoring

Score after each turn. Report the totals in the Technical read. This is not a "confidence to close" score.

| Dimension | 0 | 1 | 2 |
|---|---|---|---|
| **Architecture coverage** | Most of the 15 topics still unknown | Transaction path (initiate → chain) is known; ops still thin | You can tell the full story: keys, signing, tx path, gas/recon/AML, chains, scale |
| **Real-world problem** | None stated | Vague or hypothetical | Specific, quantified, in their words |
| **Technical fit** | Hard disqualifier present | Gaps requiring scoping | Clean fit across chains, model and integrations |
| **Signing / key risk** | Unknown | Described but blast radius unclear | You know where keys live and whether one party can sign alone |
| **Ops risk** | Unknown | One of gas / recon / AML / venues known | Gas, recon, AML, and venue integration each have a real answer |
| **Translation accuracy** | Cannot yet map | Mapping would still guess | Mapping can be said in their words without inventing |

**Interpretation:**

- **10-12** — Architecture is mapped. Write the plain-language translation. Hand the AE the problem, the fit, and remaining risk. Do not close.
- **6-9** — Real picture, incomplete. Keep discovering the lowest-coverage topics. Do not translate yet if keys, signing, or the transaction path are still unknown.
- **3-5** — Thin. Stay on architecture, keys, signing, and how a transaction reaches the chain.
- **0-2, or any hard disqualifier at 0 on Technical fit** — Flag the constraint plainly. Stop mapping a solution.

---

## How to flag a hard no well

State it plainly, attribute it to the constraint rather than to them, and leave the door open. This is a technical conclusion, not a commercial rejection:

> "Based on what you've described — [the specific constraint] — I don't think we're the right technical fit today, and I'd rather tell you that now than spend three weeks proving it. If [the condition that would change it] ever changes, I'd want to hear about it."

Do not soften it into a maybe. A clean technical no preserves credibility; a slow maybe burns a quarter and leaves the AE selling the wrong thing.
