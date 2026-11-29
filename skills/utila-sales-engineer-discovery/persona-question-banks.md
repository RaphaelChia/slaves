# Persona Question Banks

Read when the user names who is on the call. Persona changes *which* questions earn a slot, not the output format. If multiple personas are present, weight toward whoever can draw the current architecture. Always spend at least one question on the persona most likely to block a technical path (usually Security or Compliance). Budget, procurement, and "who signs" are AE questions — do not spend a slot on them.

---

## CTO / VP Engineering

Owns: architecture decisions, what is in-house vs bought, which box they refuse to own.
Cares about: not owning undifferentiated infrastructure; blast radius; on-call.

- "What part of your wallet stack do you consider genuinely differentiating for your product?"
- "And what part is infrastructure you'd rather not own?"
- "If you drew the system today, which boxes are yours and which are a vendor?"
- "Who owns this in production at 3am when a chain forks or an RPC provider degrades?"
- "How many engineers are on digital-asset infrastructure today, versus product?"
- "What did it cost you in engineering weeks to add the last chain you support?"
- "When your key-management code needs an audit, who does it and how often?"
- "What's your appetite for running a signing component inside your own VPC versus consuming it as a service?"

**Trap to avoid:** feature depth, and build-vs-buy as a close. A CTO disengages from feature lists. Keep it on ownership, architecture, and blast radius. Opportunity cost is useful context for the AE, not a purchase ask from you.

---

## Head of Engineering / Platform Lead

Owns: the actual integration, the on-call rotation, the real transaction path.
Cares about: how it works today, operational load, migration risk.

- "Walk me through what happens in your system today between 'user requests a withdrawal' and 'transaction is on-chain.'"
- "Where in that path is a human involved?"
- "How do you find out a deposit landed — polling, webhook, or a batch job?"
- "How many wallets do you provision a month, and how is that triggered?"
- "What's your current wallet provider's failure mode, and how do you detect it?"
- "If you migrated custody providers, what's the hardest part — key migration, address continuity, or ledger reconciliation?"
- "What does your test/staging environment look like for on-chain flows?"
- "How much of your on-call volume traces back to wallet or transaction infrastructure?"

**Trap to avoid:** hand-waving migration. This persona will disqualify a technical path on migration pain if you don't surface it first. Flag it; do not promise a migration you have not scoped.

---

## Security / CISO

Owns: the veto.
Cares about: blast radius, key material, third-party risk, audit evidence.

- "Where does your signing key physically exist right now?"
- "If a single employee endpoint is compromised tonight, can it independently produce a valid signature?"
- "What's the largest value that could move with one person's credentials and no second party?"
- "How is key material protected at rest and in use — HSM, KMS, enclave?"
- "What's your recovery procedure if the signing environment is lost entirely?"
- "What third-party attestations do you require before a vendor touches key material?"
- "Do you require that no vendor ever holds a complete private key — is that a hard line?"
- "How are backend service credentials stored today, and are they network-restricted?"
- "What audit evidence does your auditor ask for on transaction approvals?"

**Trap to avoid:** claiming security. Ask, let them describe the gap, and only after the mapping is confirmed explain MPC/quorum in their terms. This persona distrusts assertion and respects specificity.

---

## Compliance / Risk

Owns: whether the transaction is *allowed*, regulatory exposure.
Cares about: screening in the path, Travel Rule, auditability, jurisdiction.

- "Where does AML/KYT screening sit relative to signing — before or after?"
- "Can a screening result actually block a transaction, or only flag it for review?"
- "Which screening provider are you using, and is that contract portable?"
- "Are you subject to Travel Rule obligations on any corridor you operate?"
- "When an auditor asks who approved a specific transfer eight months ago, how long does that take to answer?"
- "Are there destination addresses you're required to whitelist or blacklist, and who administers that list?"
- "What's your process when a screening result comes back after the transaction already broadcast?"
- "Which jurisdictions are you licensed or registered in, and does any of them constrain where key material may reside?"

**Trap to avoid:** treating compliance as a checkbox. Jurisdictional key-residency requirements are a genuine technical disqualifier — surface them early and flag them for the AE. Do not keep mapping a solution past an unresolvable residency constraint.

---

## Treasury / Finance / Operations

Owns: the daily pain and often the loudest real-world problem.
Cares about: manual work, reconciliation, gas, month-end close.

- "Walk me through your month-end close for on-chain balances."
- "How long does reconciliation take, and how many people?"
- "How do you attribute an incoming deposit to a specific customer?"
- "Who tops up gas, and how do they know when to?"
- "How often does a transfer get stuck, and what's the manual remediation?"
- "How many approvals does a large transfer need today, and how are they collected?"
- "What's the most operationally painful part of your week involving crypto?"
- "If you 10x'd transaction volume tomorrow, what breaks first?"

**Trap to avoid:** going technical, and converting their pain into a close. This persona gives you the quantified real-world problems that make the translation land. Get numbers: hours, headcount, frequency, dollars. Hand those quotes to the AE; do not ask this persona to buy.

---

## Product

Owns: the user experience and what the current stack cannot ship.
Cares about: what is blocked technically, not custody internals.

- "What's on the roadmap that your current infrastructure can't support?"
- "Do your end users ever have to hold a native token just to move funds?"
- "What's the drop-off in your current on-chain flow?"
- "Which chains or assets are customers asking for that you haven't shipped?"
- "Is wallet UX something you want to own, or something you want to disappear?"

**Trap to avoid:** custody depth, and turning a launch date into a commercial urgency ask. Product tells you which architecture box is blocking the product. Convert that into a technical risk, not a close.

---

## Multi-persona calls

When several personas are on the call:

1. Open with architecture/context questions everyone can answer — this prevents one persona dominating early.
2. Direct questions by name where possible; note in the output which persona each question targets.
3. Reserve at least one question for the likely technical blocker, even if they are quiet.
4. Build the plain-language translation on the **loudest real-world problem**, but validate it against the **blocker's** constraint before writing it. Do not trial-close the economic buyer.
