# Utila Capability Map

Reference for tying a discovered real-world problem to a specific Utila capability, in simple language. Used to write the plain-language translation in the Technical read — never read aloud as a feature list, and never used as a close.

---

## Part 1 — Problem → Plain-language mapping

Find the prospect's stated problem in the left column. The middle column is the translation: one outcome a non-crypto person could repeat. The right column is the proof you use only after they confirm the mapping is accurate.

| If they say… | Plain-language translation | Proof point (after mapping is confirmed) |
|---|---|---|
| "Our private keys sit in a KMS / on a server / in an HSM one team controls" | "no single machine or person can produce a valid signature on its own" | MPC — key shares distributed, complete key never assembled, device- and user-bound shares |
| "One compromised laptop could sign" | "removing single-point-of-compromise from your signing path" | Device-bound key shares, biometrics/passkeys, multi-device approval |
| "The same person can initiate and approve a large transfer" | "enforced separation of duties on every transfer above a threshold" | Policy engine: initiator vs approver separation, admin quorum, approval thresholds |
| "Our limits are global / we don't have limits" | "per-wallet, per-user and per-destination limits enforced before signing" | Policy engine: spending limits, whitelists, RBAC, pre-execution enforcement |
| "We maintain separate key logic for EVM, Solana and Bitcoin" | "one API and one key model across every chain you support" | Chain-specific algorithm abstraction (ECDSA for BTC/EVM, EdDSA for Solana), address generation per chain, shared EVM addresses |
| "Our users have to hold ETH/SOL just to move funds" | "your users never touch a native token to transact" | Gas abstraction: automated gas allocation, dedicated funding source, sponsored transactions, per-wallet gas attribution |
| "Someone manually tops up gas" | "gas inventory managed automatically across every wallet you provision" | Automated funding, gas optimization, spend attribution |
| "We can't reconcile on-chain movement to our ledger" | "every on-chain movement attributable to a specific customer automatically" | Unique deposit addresses, wallet/address attribution, webhook events, exportable finance-ready histories |
| "We poll the API constantly" | "event-driven — you get told, you don't ask" | Signed webhooks (x-utila-signature, RSA-PSS/SHA-512) for wallet, transaction, deposit, AML and policy events |
| "Our risk engine can't gate a transaction" | "your own backend becomes the final signing authority" | Co-Signer webhook mode — your infra returns signTransaction true/false; Utila signs or cancels |
| "We need signing infra inside our own perimeter" | "the signing component runs in your cloud, not ours" | Co-Signer deployable on customer VM/cloud; CLI runs locally, on VM or in cloud |
| "Compliance screening is a manual step" | "AML/KYT screening inline in the transaction path, before signing" | Screening-result webhooks with ALLOW action, Travel Rule support, policy-driven decisions, audit-ready logs |
| "We provision wallets by hand / can't scale wallet creation" | "thousands of wallets provisioned programmatically" | Programmatic creation/archival/listing, filtering, pagination, metadata, vault grouping |
| "Auditors want a trail we can't produce" | "a complete, exportable audit trail of every approval and transaction" | Full audit trails, governance history, transaction state tracking, SOC 2 Type II infrastructure |
| "We run separate wallets for custody, trading, treasury and DeFi" | "one infrastructure layer across custody, transfer, DeFi, staking and settlement" | Smart-contract calls, token approvals, batch transactions, exchange/staking/DeFi connectivity |
| "We have no recovery story if our provider or region goes down" | "a mirrored environment you can operate from" | Business continuity & environment mirroring |
| "Our service-account keys sit in a config file" | "backend credentials backed by your KMS and locked to your IPs" | Service accounts, JWT auth, KMS-backed private keys, exact IPv4/IPv6 allowlisting |
| "We're issuing our own token/asset" | "issuance, custody, transfer and governance in one control plane" | Tokenization engine: issuance, minting, custody, transfer workflows, governance |
| "Bitcoin is a mess for us" | "UTXO-level visibility and control, not just a balance" | UTXO querying: state, available vs frozen, value, tx hash, address, pagination |
| "We find out a tx failed when a customer complains" | "you see state changes as they happen, including stuck and replaced transactions" | Transaction state tracking, signed webhooks, monitoring |
| "Moving to an exchange is a separate ops process" | "venue moves sit on the same approval and signing path as any other transfer" | Exchange connectivity under the same policy/signing control plane |

---

## Part 2 — High-Yield Discovery Chains

Each chain walks one slice of the architecture map. Run them as question + follow-ups. The last step is the real-world problem, not a pitch.

### Chain A — Where keys live / who controls signing
1. "Where does your signing key actually exist right now — physically, on what machine?"
2. "Who can reach that machine?"
3. "If one employee's machine is compromised tonight, can that machine independently produce a valid signature?"
4. "What's the largest transfer that machine could sign without anyone else involved?"
5. "Has that scenario ever come up in a security review?"

**Lands on:** one machine or one person can move funds. Translation: no single machine produces a valid signature.

### Chain B — How transactions are approved
1. "Do you enforce transaction limits today?"
2. "Are they global, per-wallet, per-user, or based on destination?"
3. "What happens when someone exceeds one?"
4. "Does it automatically route into an approval workflow, or does someone Slack someone?"
5. "How many approvals are required?"
6. "Can the person initiating the transaction also approve it?"

**Lands on:** initiator can self-approve, or approval lives in Slack. Translation: separation of duties enforced before signing.

### Chain C — How they handle gas
1. "Do your users have to hold ETH/SOL/BNB just to pay fees?"
2. "Who manages that gas inventory today?"
3. "Is it manually topped up, or automated?"
4. "How many wallets are you funding?"
5. "What does that process look like at 50,000 wallets?"
6. "Can you attribute gas spend back to a specific customer?"

**Lands on:** a person with a spreadsheet is the gas system. Translation: wallets get funded automatically; spend is attributable.

### Chain D — How they reconcile balances
1. "How do you attribute an incoming on-chain deposit to a specific customer?"
2. "Unique address per customer, or a shared address with memos?"
3. "How does that deposit reach your internal ledger — polling, webhook, batch job?"
4. "How long does month-end reconciliation take?"
5. "What's the failure mode when a deposit doesn't match?"
6. "Who owns fixing it?"

**Lands on:** finance cannot close the month from the chain. Translation: every movement maps to a customer automatically.

### Chain E — What chains they support
1. "Which chains do you support today, and which are on the roadmap?"
2. "Do you maintain separate key-management logic for EVM, Solana and UTXO chains?"
3. "Who owns that code?"
4. "What did it cost you to add the last chain — in weeks?"
5. "What happens when a chain you support changes its transaction format?"

**Lands on:** each new chain is a new key-management project. Translation: one key model, one API.

### Chain F — Who controls signing (customer perimeter)
1. "Do you have a risk or fraud engine in the payment path today?"
2. "Can it block a transaction before it's signed, or only flag it after?"
3. "Where does that decision live — your infra or a vendor's?"
4. "Would your security team accept a signing decision made entirely inside a vendor's cloud?"
5. "If the signing component ran inside your own VPC, does that change the review?"

**Lands on:** they cannot put their own risk engine in front of the signature. Translation: their backend is the last yes/no before signing.

### Chain G — How wallets are created
1. "How is a new wallet created today — a person, a ticket, or an API call?"
2. "Who is allowed to trigger that?"
3. "How many wallets do you create in a normal month?"
4. "How are they grouped — per customer, per product, per venue?"
5. "What happens when you need a thousand more next week?"

**Lands on:** wallet creation does not scale with the product. Translation: wallets provisioned programmatically, grouped under vaults.

### Chain H — The transaction path (initiate → approve → sign → chain → monitor)
1. "Walk me through what happens between 'someone wants to move funds' and 'it's on-chain.'"
2. "Where in that path is a human involved?"
3. "Where is the signature produced, and on what device?"
4. "Who broadcasts, and what do you do if it sits unconfirmed?"
5. "How do you find out it confirmed, failed, or got replaced — polling, a webhook, or a customer ticket?"

**Lands on:** the path has a manual gap or a blind spot. Translation: one controlled path from request to confirmation, with state you can see.

### Chain I — How they perform AML/KYT
1. "Where does AML/KYT screening sit relative to signing — before or after?"
2. "Can a screening result actually block a transaction, or only flag it for review?"
3. "Which provider, and is that decision in your path or bolted on after?"
4. "What happens when a result comes back after you already broadcast?"

**Lands on:** they can send funds to a sanctioned destination and find out later. Translation: screen in-path, block before the signature.

### Chain J — How they integrate with exchanges / DeFi
1. "Do custody, exchange, and DeFi sit in the same wallet infrastructure, or separate ones?"
2. "How does a move to an exchange get initiated, approved, and signed today?"
3. "Are token approvals and contract calls under the same policy as a simple transfer?"
4. "If a DeFi interaction goes wrong, who notices, and how?"

**Lands on:** venue moves bypass the controls they think they have. Translation: same policy and signing path across custody, venues, and DeFi.

### Chain K — What's the current architecture / what their scale looks like
1. "If you drew this on a whiteboard, what are the boxes — custody, policy, broadcast, ledger, screening, venues?"
2. "Which of those boxes are in-house, and which are a vendor?"
3. "How many wallets and how many transactions per month today?"
4. "If volume 10x'd tomorrow, which box breaks first?"

**Lands on:** the architecture was built for a smaller operation than the one they are running. Translation: name the box that does not scale; that is the technical risk to de-risk.

---

## Part 3 — Capability Surface (condensed)

Used to answer technical questions accurately once the mapping is confirmed. Still not a pitch.

**Wallet infrastructure.** Programmatic wallet creation/archival/unarchival, listing, filtering, pagination, metadata and display names, external wallet identification, wallet-to-application mapping. Thousands of wallets provisioned programmatically. Wallets grouped under Vaults, can span multiple networks. Address generation, multiple addresses per wallet for UTXO chains, deposit-address generation, address metadata. Balance querying at vault, wallet and address level with asset/network filters.

**MPC key management.** Private key never exists as a complete secret. Shares distributed across parties and devices; device-bound and user-bound; shares cannot be extracted and reused elsewhere. Distributed signing across multiple environments. End-to-end encrypted key-share propagation, device registration, device-specific key material, mobile and API-based signing. Self-custody posture — the customer controls the underlying keys; Utila holds no complete private key. Signing authenticated via biometrics, passkeys, device-bound auth and MFA, with multiple approved signing devices.

**Vault architecture.** Hierarchy of vault → wallet → address → asset. Vault-level wallet/transaction management, balances, webhooks, settings, governance, policies, users/admins, service accounts and operational controls. Governance applies to the organizational environment rather than per isolated wallet.

**Transaction engine.** Create, construct, sign, broadcast. State tracking, approval workflows, cancellation, policy evaluation, signing delegation, monitoring, webhooks, automated signing, batch transactions, contract interactions, token approvals, standard transfers, single-use wallets.

**Smart contract & DeFi.** Contract calls, token approvals, DeFi transactions, batch execution. Connectivity to DeFi protocols, yield, liquid staking, institutional vaults. One infrastructure across custody → transfer → DeFi → staking → settlement.

**Policy engine / governance.** Transaction approval rules, user permissions, RBAC, spending and transaction limits, address whitelisting, approval thresholds, admin quorum, multi-admin approval, separation of duties, initiator/approver separation, pre-execution enforcement, wallet/user/account/environment-level controls, automated approval logic.

**Quorum.** Distinct from MPC: MPC answers *how is the key protected*, quorum answers *who may authorize*. Multi-admin governance, quorum approvals, multiple approval levels, separation of initiation from signing, multiple authorized devices and channels. Transactions can be initiated via Console/API and signed/published through another approved device or API.

**Co-Signer.** Automatic mode: signs transactions designated to its authenticated service account. Webhook mode: the transaction is posted to your webhook and your infrastructure returns `signTransaction: true|false`; Utila signs or cancels accordingly. Deployable on customer VM, customer cloud, or locally. Enables: payment request → customer backend → risk engine → Co-Signer webhook → approve/reject → MPC signing → chain.

**API & service accounts.** REST API covering wallets, addresses, balances, transactions, monitoring, webhooks, automated signing and governance. Service-account authentication with JWT. SDK/examples in Python, TypeScript and CLI. Service-account private keys can be KMS-backed rather than plaintext files. IP allowlisting supports exact IPv4 and IPv6 restrictions.

**Webhooks.** Events include wallet created, wallet address created, transaction created, transaction state changed, deposits, AML screening results and policy events. HTTPS, signed payloads, signature verification via `x-utila-signature`, RSA-PSS/SHA-512.

**Multi-chain.** 60+/100+ chain connectivity across EVM and non-EVM. One API; chain-specific key algorithms abstracted (BTC ECDSA, EVM ECDSA, Solana EdDSA) with the right MPC key selected automatically at address generation. Chain-specific address generation and transaction handling. EVM-family addresses generated in the same wallet can be shared across chains. UTXO support with UTXO-level querying: transaction hash, address, state, available vs frozen, value, creation time, pagination, ordering.

**Gas abstraction.** Automated gas allocation, dedicated gas funding source, gas optimization, sponsored/gasless transactions, per-wallet gas spend attribution, batch transfers, native-token management. Wallets automatically funded with the native token required to transact.

**Payments & reconciliation.** Stablecoin deposit addresses, automated sweeping, deposit detection, payment routing, transaction automation, high-volume processing. Accept → hold → manage → move funds globally. Reconciliation via unique deposit addresses, wallet/address attribution, transaction histories, webhook events, exportable finance-ready data.

**Compliance.** AML screening, KYT/transaction screening, Travel Rule support, compliance-provider integrations, screening-result webhooks (including an ALLOW action), policy-based transaction decisions, audit-ready logs. Enables: initiation → AML/KYT → allow/block → policy engine → approval → MPC signing → chain.

**Connectivity.** Exchanges, liquidity providers, banking, DeFi, staking, yield, compliance providers, security providers, recovery infrastructure. Utila acts as the control layer across external venues.

**Tokenization.** Asset issuance, minting, custody, transfer workflows, governance and operational controls: issue → mint → custody → transfer → policy → approve → sign → settle.

**Business continuity.** Environment mirroring, operational continuity, backup/recovery, redundant operational environments, institutional disaster recovery.

**CLI.** Vault management, device management, key management, key-share operations, transaction signing, Co-Signer, authentication, configuration. Runs locally, on a VM or on cloud infrastructure — enterprise automation does not depend on the web console. Key-share/operational state can be stored on local filesystem, Google Cloud Storage or Amazon S3, with an encryption-provider architecture protecting that state.

**Auditability.** Transaction history, audit trails, governance history, compliance logs, approval workflows, user permissions, transaction state tracking, policy-controlled execution, exportable reporting.

**Security posture summary.** MPC with no complete key held by Utila, device- and user-bound key shares, biometrics, passkeys, MFA, admin quorum, address whitelisting, RBAC, separation of duties, policy enforcement, end-to-end encrypted key-share propagation, IP allowlisting, signed webhooks, KMS-compatible auth infrastructure, SOC 2 Type II infrastructure.
