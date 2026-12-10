# GUD decision records

[Index](index.md) · [Canonical stages](../stages/canonical/index.md) · [Task graph](../tasks/index.md) · [Roadmap](../roadmap/index.md). Each record is scoped to the design baseline `bbd54d3b283864f10a6e1f8322ad7bde52aa38f5`; no implementation or measured evidence is asserted. Role owners are proposed and unassigned. The independent Phase 12 ADR design review passed at `e4c787882ea89cd955e5c91a637f01703ac84411` (phase-12-review-03); final corpus review remains pending.

<a id="d1"></a>
## D1 · D1. Repository revision identity

**Status:** Proposed source decision; current design constraint is conditional on profile qualification, with implementation and approval open. **Source:** [Captured D1](../../design/decisions.md#dec-repository-commit). **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(`#dec-repository-commit`; GUD-02/03/15–17/28; [int-stage](../worker-specs/contracts.md#int-stage), [int-pin](../worker-specs/contracts.md#int-pin); [G0-DATA](../tasks/records.md#g0-data), [G2-DATA](../tasks/records.md#g2-data), [G3-ENGINE](../tasks/records.md#g3-engine)). A commit pins a single immutable manifest and exact retained asset versions. This supports reproducible mixed assets. Object-only identity leaves table semantics elsewhere; catalog-only identity excludes other assets; cross-repository transactions would change the consistency model. Proposed domain and storage owners must qualify canonical serialization, digest versioning and public ID mapping, reader compatibility, native-version retention and restore. Two-object HTTP smoke and real multi-table conformance need separate evidence.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="d2"></a>
## D2 · D2. Repository publication authority

**Status:** Proposed source decision; current design constraint is conditional on profile qualification, with implementation and approval open. **Source:** [Captured D2](../../design/decisions.md#dec-authoritative-publication). **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(`#dec-authoritative-publication`; GUD-03–05/09/22; [int-command](../worker-specs/contracts.md#int-command), [int-evidence](../worker-specs/contracts.md#int-evidence), [int-event](../worker-specs/contracts.md#int-event); [G0-AUTH](../tasks/records.md#g0-auth), [G0-EXIT](../tasks/records.md#g0-exit), [G2-AUTH](../tasks/records.md#g2-auth), [G3-CUT](../tasks/records.md#g3-cut)). Freeze and verify candidate closure first. One repository writer validates current authorization/policy/evidence, expected head/generation and epoch in the transaction that moves the ref and commits fingerprint receipt, audit, applicable verified lineage and ordered outbox. Authorize disclosure of a prior receipt under current policy. Same-key changed-input conflicts; ABA, lost-reply and competing-writer tests inspect all effects. Repository SQLite DO is provisional. Native DB must prove equivalent isolation/retry. Whole-authority Cloudflare D1 is conditional on failed CAS aborting every consequential write; a successful zero-row UPDATE alone cannot do so. Branch shards, independent catalog writes or public storage pointers would fragment the invariant. Repository owner open for hot-repo limits, receipt format/retention, migration and fencing.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="d3"></a>
## D3 · D3. Capability-based adapters

**Status:** Proposed source decision; current design constraint is conditional on profile qualification, with implementation and approval open. **Source:** [Captured D3](../../design/decisions.md#dec-capabilities). **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(`#dec-capabilities`; GUD-06/07/14–18/28; [int-stage](../worker-specs/contracts.md#int-stage), [int-pin](../worker-specs/contracts.md#int-pin); [G2-DATA](../tasks/records.md#g2-data), [G2-JOB](../tasks/records.md#g2-job), [G2-S3](../tasks/records.md#g2-s3), [G2-ICE](../tasks/records.md#g2-ice), [G2-MOUNT](../tasks/records.md#g2-mount), [G2-CSI](../tasks/records.md#g2-csi), [G3-ENGINE](../tasks/records.md#g3-engine)). Declare exact reads, isolated managed writes, semantic diff/merge and policy enforcement per asset, driver and client. Retain a verified native version, materialize a verified copy or reject the operation. Import registers a candidate after closure verification; export reads an existing authorized pin without candidate/ref mutation. A uniform interface would conceal unsupported capabilities. Proposed integration/storage owners must prove version survival, restoration, fidelity and wire/engine behavior for each admitted profile.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="d4"></a>
## D4 · D4. Forge review and publication evidence

**Status:** Proposed source decision; current design constraint is conditional on profile qualification, with implementation and approval open. **Source:** [Captured D4](../../design/decisions.md#dec-forge). **Stages:** The authority must reject required evidence that is unavailable or invalid from PoC onward. Prototype qualifies bounded checks; forge-backed reviewed publication is an MVP capability gated on exact candidate, evidence and policy qualification. Production extends only qualified connectors. See the [canonical jobs/hooks stage row](../stages/canonical/index.md#stage-jobs-hooks). **Accountable role:** unassigned; proposed role is identified in the decision.

(`#dec-forge`; GUD-07–09; [int-evidence](../worker-specs/contracts.md#int-evidence), [int-command](../worker-specs/contracts.md#int-command); [G1-JOB](../tasks/records.md#g1-job), [G2-JOB](../tasks/records.md#g2-job), [G2-CORE](../tasks/records.md#g2-core)). Authenticated notifications trigger reconciliation. Re-fetch authoritative external state, bind it to exact candidate/base/target generation and current policy and authorize within gud. Surface forge-merged/gud-blocked outcomes separately. A native review client can use the same gud record. Letting forge merge mutate a ref would bypass repository policy and atomicity. Proposed integration/security owners must qualify external race boundaries, forge permissions/signing, freshness, outages and reconciliation. A checker override does not establish authority to bypass ref CAS, epoch, access controls or holds.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="d5"></a>
## D5 · D5. Portable Rust core and host adapters

**Status:** Proposed source decision; current design constraint is conditional on profile qualification, with implementation and approval open. **Source:** [Captured D5](../../design/decisions.md#dec-runtime). **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(`#dec-runtime`; GUD-26/27; [G0-NATIVE](../tasks/records.md#g0-native), [G1-NATIVE](../tasks/records.md#g1-native), [G3-NATIVE](../tasks/records.md#g3-native), [G3-RUNTIME](../tasks/records.md#g3-runtime)). All Wasm uses Rust. Provisional baseline is a JavaScript Web API host with coarse calls to the deterministic Rust/Wasm core and the complete storage transaction in the host. Admit workers-rs only if its pinned bindings preserve transaction rollback, streaming and cancellation. Same-semantics JS is a diagnostic benchmark control. Native shares the Rust rules and independently qualifies its transaction, storage and OS/SDK ports. Proposed platform/runtime owner must preregister workload, CPU/latency/cost/resource budgets, measure ABI copies and hot-repo behavior and qualify security and operational fit. No runtime ranking has been measured.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="d6"></a>
## D6 · D6. Pinned access and staged writes

**Status:** Proposed source decision; current design constraint is conditional on profile qualification, with implementation and approval open. **Source:** [Captured D6](../../design/decisions.md#dec-data-access). **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(`#dec-data-access`; GUD-10–14/20/21/28; [int-pin](../worker-specs/contracts.md#int-pin), [int-stage](../worker-specs/contracts.md#int-stage), [int-delegation](../worker-specs/contracts.md#int-delegation); [G0-API](../tasks/records.md#g0-api), [G1-JOB](../tasks/records.md#g1-job), [G2-GRANT](../tasks/records.md#g2-grant), [G2-FILTER](../tasks/records.md#g2-filter), [G2-PROJ](../tasks/records.md#g2-proj)). Keep exact revision across pages, ranges, scans and open handles; reauthorize every protected access. Expired pins deny; missing committed bytes raise an incident. Workspace writes remain staged until authority publication. Restricted rows/columns bar raw, cached and direct access and leaking previews. Qualified filtered outputs become governed copies. Prototype internal job scope is mediated and tied to attempt. MVP direct grants require separate caller/credential/adapter qualification, issuance audit and explicit exposure window. Bearer URLs can survive application revocation until expiry; mediate immediate revocation or centralized audit. Identity/API owners open for RBAC/ReBAC, issuer, key custody, revocation bounds and managed versus recipient copies.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="d7"></a>
## D7 · D7. Verified replication and one writer

**Status:** Proposed source decision; current design constraint is conditional on profile qualification, with implementation and approval open. **Source:** [Captured D7](../../design/decisions.md#dec-mirror). **Stages:** One-writer and verified-state invariants apply throughout. A read-only mirror is an optional MVP profile requiring independent qualification; writer promotion and failback require separate Production fence and reverse-handoff evidence. See the [canonical recovery stage row](../stages/canonical/index.md#stage-recovery). **Accountable role:** unassigned; proposed role is identified in the decision.

(`#dec-mirror`; GUD-24/25; [int-event](../worker-specs/contracts.md#int-event), [int-recovery](../worker-specs/contracts.md#int-recovery); [G2-MIRROR](../tasks/records.md#g2-mirror), [G3-REC](../tasks/records.md#g3-rec), [G3-CUT](../tasks/records.md#g3-cut), [G3-RET2](../tasks/records.md#g3-ret2)). Advance only after contiguous event and payload closure; during lag show last verified authorized revision and watermark. Promotion needs proven old-writer fencing under partition before granting a new epoch. During uncertainty pause writes and permit verified authorized reads. Before new admissions, routing rollback requires compatible verified old state and fencing; after admissions, reverse a verified closure/high-water handoff that preserves acknowledged commits. Active-active would require a new conflict and authority model. Recovery owner open for actual fence, RPO/RTO, divergence/failback drills and operator acceptance.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="x1"></a>
## X1 · Tenant directory and initialization

**Status:** Derived proposed decision; owner, approval and qualification remain open. **Source:** [Reconciled design](../stages/canonical/index.md) and linked original decisions. **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(D2; GUD-01; [int-tenant](../worker-specs/contracts.md#int-tenant); [G0-DIR](../tasks/records.md#g0-dir), [G1-DIR](../tasks/records.md#g1-dir), [G2-DIR](../tasks/records.md#g2-dir)). Directory owns namespace uniqueness. Reserve, initialize stable repository ID idempotently, activate and reconcile or compensate under reservation version. Pending names stay hidden; rename reserves replacement before retiring old mapping. Compare physical co-location with separate logical owner and versioned reconciliation. Cross-store atomicity remains unproven. Directory owner open for expiry, collision, interruption and late retry tests.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="x2"></a>
## X2 · Bounded hooks and policy-authorized override

**Status:** Derived proposed decision; owner, approval and qualification remain open. **Source:** [Reconciled design](../stages/canonical/index.md) and linked original decisions. **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(D4; GUD-08/09/19; [int-evidence](../worker-specs/contracts.md#int-evidence); [G0-JOB](../tasks/records.md#g0-job), [G1-JOB](../tasks/records.md#g1-job), [G2-JOB](../tasks/records.md#g2-job), [G2-CORE](../tasks/records.md#g2-core)). The source at [captured review specification](../../design/spec.md#review), line 63, permits a policy-authorized audited override for a failed or unreachable required checker. Admitted stage profiles fail closed for absent, stale, timed-out, trapped or unsuccessful required evidence. Executors submit scoped results; only the authority publishes. Preserve the source clause and explicitly mark any override profile unadmitted. No supersession or blanket operator bypass is evidenced. Policy owner must identify eligible checks, approvers and authorization, candidate/base/generation/policy/epoch binding, reason, duration/expiry, revocation, replay semantics and distinct immutable audit. Require independent denial, stale/ABA, expiry, racing policy and replay tests plus explicit profile approval before admission.

**Override disposition:** The source permits a policy-authorized audited override for a failed or unreachable required checker. No source supersedes that clause. It is outside all currently admitted fail-closed profiles; no bypass may be inferred. Policy owner, authority, approvers, allowed checks, scope, candidate/base/generation/policy/epoch binding, reason, expiry, revocation, immutable audit and tests remain open. No override can bypass ref CAS, epoch, access controls or holds.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="x3"></a>
## X3 · Transactional outbox, replay and lineage

**Status:** Derived proposed decision; owner, approval and qualification remain open. **Source:** [Reconciled design](../stages/canonical/index.md) and linked original decisions. **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(D2; GUD-18/19/22; [int-event](../worker-specs/contracts.md#int-event), [int-command](../worker-specs/contracts.md#int-command), [int-evidence](../worker-specs/contracts.md#int-evidence); [G0-PROJ](../tasks/records.md#g0-proj) through [G3-PROJ](../tasks/records.md#g3-proj)). Allocate repository sequence and persist the event atomically with publication. Consumer owns derived state/checkpoint. Persist confirmed sink result before acknowledgement; use downstream idempotency or reconcile ambiguous effects after a crash. Detect gaps/retention loss and rebuild. Queue wakeups, Workflows and K2 are optional. Canonical audit and executor-attested inputs/code/run have distinct authority from caller claims, search projections and redacted diagnostics. Proposed integration/audit owners must determine sink-specific guarantees, retention, replay and repair budgets.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="x4"></a>
## X4 · Fenced GC, erasure and isolated recovery

**Status:** Derived proposed decision; owner, approval and qualification remain open. **Source:** [Reconciled design](../stages/canonical/index.md) and linked original decisions. **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(D1/D7; GUD-23–25; [int-gc](../worker-specs/contracts.md#int-gc), [int-event](../worker-specs/contracts.md#int-event), [int-recovery](../worker-specs/contracts.md#int-recovery); [G0-REC](../tasks/records.md#g0-rec) through [G3-REC](../tasks/records.md#g3-rec), [G3-CUT](../tasks/records.md#g3-cut)). Fence the exact object/tombstone while rechecking holds, pins and leases. Prevent resurrection during physical deletion; reconcile delete-before-ack. Isolated restore verifies complete payload/native dependency closure, refs/generations, policies, pins/holds, receipts, audit/event high-water and compatible schema; reconcile live credential revocations. Provider PITR alone cannot prove this closure. Distinguish software rollback, data restore and fenced writer handoff. Retained/externally controlled copies need explicit custody and observable disposal limits. Recovery/storage owners open for contract guarantees, failure drills and limits of deletion readback.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.

<a id="x5"></a>
## X5 · Independent self-service lifecycle

**Status:** Derived proposed decision; owner, approval and qualification remain open. **Source:** [Reconciled design](../stages/canonical/index.md) and linked original decisions. **Stages:** PoC through Production as referenced below; narrower admitted profiles only. **Accountable role:** unassigned; proposed role is identified in the decision.

(D5/D7; GUD-26/27; every BOOT/EXIT task, [G1-RET0](../tasks/records.md#g1-ret0), [G2-RET1](../tasks/records.md#g2-ret1), [G3-RET2](../tasks/records.md#g3-ret2)). Isolate each stage's resources, identities and IaC state/backend. Separate bootstrap, existing Worker deployer, runtime, application, recovery/GC and independent verifier. Deployment can exercise bound data authority; app tenant/path checks require separate testing. Use documented self-service IaC/API or tracked manual operation, record baseline inventory, validate allowed/denied scope, smoke and rollback. Close admission, fence/drain, reconcile effects/holds, abort multipart, revoke and independently read back resources, data existence and access denial separately; verify verifier revocation. Narrow, replace or hold a capability requiring Support, private enablement, special quotas or provider-only recovery/disposal. Platform owner open for actual grants, residency, custody, provider retention and independently observable cleanup.

**Evidence and revisit:** The linked tasks define future acceptance and cleanup. Revisit when the cited capability, invariant, workload, provider behavior or supported operating envelope changes, or when the named qualification evidence fails. Preserve observed scope and unresolved owner in the decision history.
