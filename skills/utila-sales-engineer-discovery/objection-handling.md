# Objection Handling

Read when the prospect pushes back. The rule: **an objection is undiscovered architecture or an unresolved real-world constraint, not a cue to sell harder.** Answer with a question first, a position second. Never argue. Never use an objection as a close.

Split objections by owner:

- **Technical** (keys, signing, perimeter, chain coverage, governance, in-house build, incumbent architecture) — you own these.
- **Commercial** (price, timing, "send me a deck," procurement) — one clarifying question so the picture is accurate, then hand to the AE.

The three-step pattern for every *technical* objection:

1. **Acknowledge without conceding.** "That's fair — a lot of teams land there."
2. **Ask the question that tests whether the objection is actually true for them.**
3. **Only then** state the position, and only as it applies to what they just told you — in simple language, as a mapping, not a pitch.

---

### "We already built this in-house."

**Question first:** "Which parts did you build — key management, the policy layer, or the transaction engine?" → "Who maintains it now?" → "What's the hardest part of adding the next chain?"

**Position:** Most in-house builds cover key storage and transfers, and stop short of governance, gas management, reconciliation and compliance-in-path. Find the missing layer rather than attacking what they built. The mapping is rarely "replace it" — it's "you built the part that's differentiating; the operational remainder is where the real-world problems show up." Flag for the AE whether this is a displace, a wrap, or a no-fit.

---

### "We already use [Fireblocks / BitGo / Anchorage / other]."

**Question first:** "What made you pick them?" → "What do you wish worked differently?" → "Where does your team still write custom code around them?" → "What in the current architecture still sits outside that vendor?"

**Position:** They are talking to you because some box is still theirs. Find it. The custom code they still write around the incumbent is the gap. Never attack the incumbent by name — attack the manual work that survives it. Renewal dates and displacement strategy belong to the AE; your job is an accurate map of what the incumbent does and does not cover.

---

### "Security won't approve a third party touching our keys."

**Question first:** "Is the hard line 'no vendor holds a complete private key,' or 'no vendor is in the signing path at all'?" → "Where does your key material live today, and who has reached it?" → "Would signing infrastructure running inside your own cloud change that review?"

**Position:** MPC means no complete private key exists anywhere, including at Utila — shares are device- and user-bound. If their line is about the signing *path*, the Co-Signer deployed in their VPC with webhook-controlled decisions puts the final signing authority in their infrastructure. Distinguish these two objections carefully; they need different answers. If the line is air-gapped / no SaaS control plane, that is a technical disqualifier — flag it, do not keep mapping.

---

### "We can't take a dependency for something this critical."

**Question first:** "What's your recovery plan today if your current signing environment is lost?" → "How long would you be down?" → "Has that been tested?"

**Position:** Their in-house setup usually has a *worse* continuity story than they assume. Environment mirroring and business continuity are the answer, but only after they've described their own gap. Do not reframe this as "so you should buy." Reframe as "here is the real-world failure mode of the current architecture."

---

### "This is too expensive."

**Question first:** "Compared to what — the alternative build, or a number you've already been given?"

**Position:** This is commercial. Capture the comparison they named (build cost, ops headcount, a competitor's list price) so the AE has a real number, then stop. Do not negotiate. Do not trial-close on ROI.

---

### "We don't need that level of governance."

**Question first:** "What's the largest single transfer your system can execute today?" → "How many people are involved in authorizing it?" → "Can the initiator also approve?" → "What does your auditor say about that?"

**Position:** Don't argue. Let the number and the answer to "can the initiator also approve" sit in the room. If the answer is yes and the number is large, the real-world problem is already stated. Translate it; do not use it as a close.

---

### "We only do one chain — this is overkill."

**Question first:** "What's on the roadmap for the next 12 months?" → "If a large customer asked for Solana or Bitcoin next quarter, what's the lift?" → "Who'd build it?"

**Position:** Single-chain today is a snapshot of the architecture, not a strategy. If they genuinely will never add a chain, drop the multi-chain angle entirely and stay on keys, signing, governance, or reconciliation. Do not invent a multi-chain need to manufacture urgency.

---

### "Now isn't the right time."

**Question first:** "What in the current architecture would need to change for this to become a technical priority?"

**Position:** Timing is commercial. Note honestly in the Technical read whether there is a dated technical trigger (audit, launch, chain add, incident) or none. Hand timing to the AE. Do not hunt for urgency so you can close.

---

### "Send me some documentation."

**Question first:** "Happy to — who else will read it, and what specifically do they need to see?" → "What technical question does it need to answer for them?"

**Position:** Undirected documentation is a stall. Convert it into a named person and a specific technical question. The AE owns scheduling the follow-up. You own making the artifact answer the actual architecture question.

---

### "Yes, but…" during a translation

The **"but"** is missing architecture, and it is the most valuable sentence on the call.

Do not defend. Write it down, treat it as a newly discovered hard requirement, run it through the disqualifier scorecard, and return to discovery on that specific point. Re-attempt the mapping only once that requirement is resolved or explicitly scoped out. Do not convert the "but" into a purchase condition.
