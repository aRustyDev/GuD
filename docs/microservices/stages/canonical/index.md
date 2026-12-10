# GUD canonical stage reconciliation

**Proposed; no stage has been implemented or measured.** [Backward draft](../backward/index.md) · [Backward lifecycle](../backward/lifecycle.md) · [Forward draft](../forward/index.md) · [Worker specifications](../../worker-specs/index.md) · [Contracts](../../worker-specs/contracts.md) · [Governance](../../data-governance/index.md) · [Runtime analysis](../../runtime-analysis/index.md) · [Feature requirements](../../../design/features.md) · [BDD](../../../design/bdd/index.md). These reviewed drafts remain unchanged; this reconciliation is pending independent review.

Analysis input: `8b77e00b6cb4332a485bbae4a52d4cb0b512ac0f`. Both independent drafts used pre-stage baseline `868c658f9a0b05b9a6b51dcf47348fad36a263e7`. The backward re-review passed `784e9258784d52c05b72096677d1b8af271db425` after seven contract dependencies were restored. The forward re-review passed the analysis input after direct delegation was gated. Preserve both historical drafts; cite these verdicts in the canonical reconciliation. Review establishes planning coverage. Implementation, named owners, measured budgets, grants, deployments and recovery evidence remain open.

## Dispositions

- Prototype exercises internal job delegation through the mediated API/adapter. The capability binds attempt, candidate, repository, permitted operation and expiry. It grants no provider credentials or ref authority. Direct caller transfer is a separate opt-in MVP gate for each caller, credential type and adapter. Bind object/action/revision, audit issuance without secrets and exercise expiry and wrong scope. A bearer URL may remain usable after a policy change through expiry. Mediate when immediate revocation or centralized audit is required.
- From PoC onward an expired pin denies access, missing committed bytes raise an incident, and a prohibited column bars raw bytes, cache results and direct grants across all admitted surfaces. A qualified filtering path must enforce restrictions before releasing any output. Record each filtered/exported artifact as a new governed copy.
- Transactional lineage starts with the first applicable command. A manual synthetic PoC records its actual actor and available verified inputs. Leave absent pipeline fields explicitly absent. Prototype introduces executor attestations; admitted pipeline output in MVP includes verified input commits, code revision and run identity in the same transaction. Label external claims separately.
- PoC collects eligible abandoned staging under a lease/hold fence. Prototype exercises full tombstone/hold/pin races and delete-before-ack. MVP operates qualified guarded GC and isolated restore. Production schedules GC only after measuring its operational envelope. Preserve held data and prevent resurrection across physical deletion.
- A read-only mirror is conditional at MVP. Qualification requires two independent stores and verified contiguous closure. If event 42 arrives before its bytes, expose verified position 41 and lag; advance after all dependencies verify. Promotion and failback require separate writer-fence evidence. An uncertain fence pauses writes; verified, currently authorized reads may continue.
- A deferred hook executor never relaxes required policy. Unavailable, stale, unsuccessful or unqualified evidence blocks the affected operation. Likewise, the ordered outbox is atomic from PoC even while external consumers are deferred. Two-object evidence is scoped to the tested mediated HTTP profile. Two-table, S3 wire, native, CLI, CSI and third-party compatibility each need their own qualification.

## Eight-role stage ledger

| Role and requirements | PoC | Prototype | MVP | Production |
|---|---|---|---|---|
| API/facades, GUD-10–14/20–21 | Authenticated mediated HTTP co-released with R2 adapter; pin two objects through concurrent head advance. | Version HTTP, stable errors, streaming cancellation, current authorization. | Selected HTTP/SDK; S3/Iceberg and direct grants individually gated. | Expand or split only on measured load, privilege or release evidence. |
| Directory, GUD-01 | Embedded logical owner, temporary singleton provisioning, repeatable stable-ID init. | Reserve→init→activate; crash/replay, expiry and reserve-before-retire rename. | Tenant scope and repair runbook. | Verify isolation, recovery and capacity before changing placement. |
| Repository authority, GUD-02–05/09/19/22 | Single repo SQLite DO checks head/generation, policy/evidence and epoch; commits ref, receipt, audit, applicable lineage and outbox together. Stale writer, lost reply, changed fingerprint and rollback tests. | Same transaction covers branch/tag protection, history, restore/revert/protected reset and evidence ABA. | Reviewed merge and attested pipeline lineage. | Migrate receipts, refs, policy, pins, holds and sequence with one fenced writer. |
| Payload/asset adapters, GUD-02/14–17/28 | Stage two private objects under leases; independently verify length, digest and manifest closure. | Multipart resume/abort, slow consumer and interrupted transfer; native retention fixtures separate. | Selected exact-version drivers; mutable import materializes before candidate registration; export reads an authorized existing pin without candidate/ref write. | Qualify each provider/engine and actual multi-table visibility. |
| <a id="stage-jobs-hooks"></a>Jobs/hooks, GUD-06–09/19/28 | Independent executor deferred; required unavailable evidence denies. | Bounded isolated executor, restricted internal grant, pass/deny/timeout/trap/ABA and cancellation. | Qualified diff/merge, forge, import/export; re-fetch forge source and bind candidate/base/gen/current policy. | Qualify each workload and connector under overload, outage and replay. |
| Projection/search, GUD-18–19/22 | Authority owns ordered outbox; consumer deferred. | Isolated consumer with checkpoint, duplicate/gap/ambiguous external effect and protected pin tests. | Durable replay and search; reauthorize counts, facets, previews and results. Persist sink outcome/checkpoint before ack; deduplicate or reconcile crash-after-effect. | Rebuild from canonical source after retention loss. Optional Queue, Workflow or K2 never owns refs or sequence. |
| <a id="stage-recovery"></a>Recovery, GUD-23–25 | Eligible staging cleanup under fence. | Isolated restore verifies closure and high-water; deletion reconciliation and new hold/lease/pin races. | Operated guarded GC/restore; read-only mirror separately qualified. | Measure recovery objectives, enforce old-writer fence, exercise divergence/failover/failback. |
| Native clients/hosts, GUD-10–13/15–17/26–27 | Synthetic mediated caller and portable deterministic Rust fixtures. | First client/CLI and separate native transaction/storage fixtures. | Admit only qualified platforms/ports; mount and CSI have individual gates. | Prove native–Workers conformance and client/provider wire behavior for each supported profile. |

Baseline runtime candidate is a JS Web API host with coarse Rust/Wasm domain calls and a complete host-side transaction. All Wasm is Rust. Admit workers-rs only after complete transaction, rollback and streaming proof; the JS same-semantics control is diagnostic. Native transactions have separate conformance tests. An alternative D1 database needs proof a failed CAS aborts every consequential write. None of these candidates introduces a second serving writer.

## Seven previously reviewed dependencies

| First exercise | Producer and contract | Required evidence |
|---|---|---|
| PoC | API → adapter, int-stage | A/B staged and independently verified; incomplete closure stays unpublished. |
| PoC | Adapter → fenced cleanup, int-gc | Eligible orphan only; holds and leases survive cleanup. |
| Prototype | Authority ↔ isolated recovery, int-recovery | Closure, refs, receipts, audit/event position, compatible policy/schema and credential state. |
| Prototype | API/adapter → bounded executor, int-delegation | Mediated scope/expiry, no ref privilege; unavailable required executor blocks. |
| Prototype | Projection → authority/adapter, int-pin | Current authorization at exact protected revision; expiry denies. |
| Prototype | Recovery ← ordered authority log, int-event | Checkpoint and sequence agree; detect gap before advancing. |
| Prototype | Native fixture → adapter, int-stage | Scoped writes and independent native verification; fixture qualifies only tested port. |

## Handoffs, rollback and temporary work

1. PoC API/adapter/authority supply versioned int-command/int-stage/int-pin fixtures, fingerprint receipt, canonical event schema and atomicity assertions to Prototype directory, client, job and consumer owners. Replace singleton and one-off caller after saga and client acceptance. Preserve sanitized evidence; revoke stage grants and independently verify removal.
2. Prototype directory, job, relay, lifecycle and native owners supply int-tenant/int-evidence/int-event/int-gc/int-recovery, internal delegation, protected-pin and native records to MVP owners. Replace diagnostic executor/relay only after replacement replays the checkpoint and reconciles ambiguous effects. Retire issuer, restore namespace and eligible copies after readback.
3. MVP feature/recovery owners supply rollout with per-profile authorization, integrity and failure receipts plus verified checkpoint covering bytes, manifests, refs/generations, pins/holds, policy, receipts, audit/lineage/event high-water, schema and credential revocation state. Bind acceptance to exact revision/configuration/environment. Issue new credentials. Retire temporary adapters, sinks, sandbox grants and copies after adoption; keep held and externally retained copies on the ledger.
4. For Production cutover, fence/drain old writer before new epoch. Before candidate admissions rollback requires verified compatible old state and fencing. Following new admissions, reverse verified closure, receipts and replay position through a fenced handoff. Blind routing rollback can abandon acknowledged commits. Retire migration routing or old writer only after rollback obligations and independent readback. Each handoff needs a producer, consumer, acceptance receipt, open owner, replacement criterion and retirement proof.

## Self-service lifecycle by stage

Every stage preflights operator, tier/quota, isolated account or enforceable namespace, separate IaC backend/state, scoped privileges and dependency order. Use a separate account where product-level privileges would cross stages; otherwise hold that capability. Record initial inventory, secret references, holds, rollback owner and verifier. Provision identity, private storage, authority and Worker/bindings before application callers and optional dependencies. Document supported self-service manual steps and actors.

PoC smokes two-object publication, lost reply, denial and abandoned upload. Prototype adds saga faults, hook failure, duplicate/gap, fenced cleanup and isolated restore negatives. MVP adds reviewed publish, filtered-data denial, verified import/export, replay, restore and any admitted mirror. Production restores candidate in isolation and tests compatibility, old-writer rejection, reverse handoff and workload gates before routing. Each stage closes admission, fences/drains, reconciles receipts/jobs/outbox/external effects, aborts multipart and preserves holds. Revoke and retire eligible grants, bindings, resources and copies; reconcile IaC including state history. An independent verifier checks control-plane presence, data existence and access denial separately. A separate observer verifies final verifier revocation. Unobservable retention remains recorded. Narrow, replace or hold any capability requiring Support, quota exception, private enablement or provider-only recovery/disposal.

Project evidence at the input revision: docs/microservices/stages/backward/{index,lifecycle}.md, docs/microservices/stages/forward/index.md, docs/microservices/worker-specs/{index,contracts}.md, docs/microservices/data-governance/{data-flows,permissions,copy-retention,bootstrap}.md, docs/microservices/runtime-analysis/index.md and docs/design/{features,decisions}.md with their BDD scenarios.

## Feature and decision coverage

| Requirements | Stage track and qualification |
| --- | --- |
| GUD-01 | Directory stable-ID initialization in PoC, saga and rename in Prototype, isolation and recovery before Production. |
| GUD-02–05 | PoC workspace and atomic publish; Prototype refs/history and protected reset; later reviewed profiles and migration. Revert is a new commit; disaster restore is distinct. |
| GUD-06–09 | Required evidence always gates publication; bounded checks in Prototype, reviewed diff/merge and forge profiles in MVP, connector qualification in Production. |
| GUD-10–14 | Mediated HTTP PoC, first client and streaming in Prototype, qualified SDK/S3/Iceberg and direct delegation separately gated from MVP. Mount/CSI independently qualified. |
| GUD-15–17,28 | PoC verified objects, Prototype multipart/native fixtures, MVP retained/materialized import and pinned export, Production per-engine and two-table qualification. |
| GUD-18–19,22 | PoC atomic outbox and applicable lineage; Prototype bounded hooks and isolated projection; MVP replay/search and attested pipeline lineage; Production retention-loss recovery. |
| GUD-20–21 | Current authorization and restricted-column denial from PoC; mediated Prototype job scope; direct grant profiles and qualified filtering separately gated in MVP. |
| GUD-23 | PoC fenced staging cleanup; Prototype tombstone/hold/pin races; MVP guarded GC; Production scheduling only within measured envelope. |
| GUD-24–25 | Prototype isolated restore; MVP optional read-only mirror; failover/failback separately require writer-fence evidence. |
| GUD-26–27 | Portable Rust fixtures first, native ports and clients qualified separately; no Worker smoke proves native or wire compatibility. |

[D1–D7](../../../design/decisions.md) remain provisional: commit identity and native retention; single authority transaction; declared adapter capabilities; forge evidence; portable Rust; pinned authorization; and single-writer verified mirror. Each carries the evidence and gates above; no stage silently accepts an unresolved decision. All Wasm is Rust, no Support-dependent path is assumed, and stage operators own bootstrap, rollback and independent readback.

## Task conversion

The proposed [task graph](../../tasks/index.md) converts these stages into individually gated records; the independent Phase 10 task-set design review passed at `f2bf18a44122a214bc7c8b7503436f9bf16057a1` (phase-10-review-04).

## Phased roadmap

The proposed [delivery roadmap](../../roadmap/index.md) derives milestones from the reviewed task graph.
