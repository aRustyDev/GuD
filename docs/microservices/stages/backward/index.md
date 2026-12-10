# GUD backward stage analysis

**Independent backward draft; proposed and unreviewed.** Baseline `868c658f9a0b05b9a6b51dcf47348fad36a263e7`. Work backward from production to MVP, Prototype and PoC. This draft is preserved for Phase 9 reconciliation and is excluded from Phase 8 forward inputs. No stage has been implemented, tested or deployed. Inputs: [seam inventory](../../../service-seams/production/index.md), [Worker specs](../../worker-specs/index.md), [contracts](../../worker-specs/contracts.md), [data governance](../../data-governance/index.md), [runtime analysis](../../runtime-analysis/index.md), [draft decisions D1–D7](../../../design/decisions.md), [features](../../../design/features.md), [BDD](../../../design/bdd/index.md). Issue IDs and assignment owners remain open.

[Stage bootstrap and transitions](lifecycle.md). Every proposed Wasm component uses Rust. Every stage preserves one repository writer, immutable revision pins and current authorization. Denied columns prohibit raw object/cache/direct credentials; qualified filtering or deferral is required. Import verifies or materializes sources; export reads an authorized pin without candidate/ref changes. Required policy checks are never bypassed: deny operations requiring a deferred executor. Queue, Workflow and K2 are optional, not authoritative. Two verified objects do not prove two-table, native, S3 or CSI compatibility.

## Backward obligations by role

Each cell names serving unit and stage gate; evidence is future, not measured. All role owners are unassigned. Retirement and handoff apply only after the next stage proves the named evidence; see [lifecycle](lifecycle.md).

| Role / requirements and contracts | Production target → evidence / gate | MVP prerequisite → evidence / gate | Prototype prerequisite → evidence / gate | PoC serving slice → evidence / gate |
| --- | --- | --- | --- | --- |
| API / GUD-10–14,20–21; int-command, int-pin, int-delegation | Qualified HTTP and selected S3/Iceberg protocols, authorization and stream/expiry/revocation tests; independently qualify every client. | Worker serves selected reviewed profiles; trace denial, pins and policy changes. | Worker exercises streaming, multipart and denial; exact protocol scope provisional. | One Worker serves HTTP only; verify pin across concurrent update and deny prohibited columns. Other facades deferred. |
| Directory / GUD-01; int-tenant | Stable directory owner and reconciliation, tested concurrent rename and lease expiry. | Directory serves selected tenant/repository operations with repair runbook. | Test reservation → stable-ID initialization → activation, rename and interrupted reconciliation. | Embedded or independent logical directory, placement open; one synthetic tenant, idempotent initialization and scope check. |
| Authority / GUD-02–05,09,19,22; int-command, int-evidence, int-event | One repository writer; atomic refs/generation, policy, receipt, audit, verified lineage and outbox; test races, lost replies and rollback. | Selected reviewed publication with exact candidate and required evidence, idempotent retries. | Test stale generation, changed payload, revocation, bounded check and transaction failure. | One SQLite DO; two-object publish commits ref, receipt, audit, applicable lineage and outbox together. Admit only satisfiable policies. |
| Adapters / GUD-02,14–17,28; int-stage, int-pin | Qualified immutable backend and native retention; separate two-table and provider compatibility tests. | Selected drivers, portable import/export and verified closure. | Stream/multipart, digest/closure, abort and native fixtures independently. | Private R2 adapter embedded in Worker; stage, independently digest-verify two synthetic objects; abandoned staging cleanup. |
| Jobs/hooks / GUD-06–09,19,28; int-evidence, int-stage | Bounded, isolated hooks and exact candidate/base/generation/policy evidence; forge re-fetch; native job profiles separately qualified. | Scoped jobs produce reviewed evidence and portable import/export. | Bounded executor/checks, timeout, stale/ABA evidence and cancellation tests. | Independent jobs deferred; if required hook cannot be satisfied deny affected publication. No hook gets ref authority. |
| Projection / GUD-18–19,22; int-event | Checkpointed replay, duplicate/gap and ambiguous effects, current authorization for all search results and aggregates. | Durable consumer with replayable checkpoints; prove interruption and high-water replay. | Test outbox interruption, replay, duplicate and gap with isolated consumer. | Authority outbox only; external consumers deferred. |
| Recovery / GUD-23–25; int-gc, int-recovery | Holds, deletion fence, isolated verified recovery, mirror lag/ordered closure and old-writer fencing. | Guarded GC and isolated restore with distinct scoped grants. | Bounded restore and closure/failure tests; deletion-before-ack reconciliation. | Scoped orphan cleanup only, preserving leases and holds; full recovery and mirror deferred. |
| Native hosts / GUD-10–13,15–17,26–27; int-command, int-pin | Each CLI/SDK/mount/CSI, database and driver counterpart qualified against same contract; native two-table proof separate. | Selected reviewed native profiles only; explicit compatibility limits. | Native fixtures, transactional port and retention tested independently. | Portable deterministic Rust fixtures; native serving and OS-dependent clients deferred. |

## Contract dependencies and first applicable stage

These dependencies supplement the role matrix and use the canonical [contract register](../../worker-specs/contracts.md). All stage claims are proposed and require evidence.

| Role and contract | First applicable stage and serving actor | Gate, failure and later extension |
| --- | --- | --- |
| API · [int-stage](../../worker-specs/contracts.md#int-stage) | PoC Worker API invokes its embedded adapter to stage two synthetic objects under a scoped lease. | Verify both digests and closure before authority publication; failed transfers stay unpublished. Prototype qualifies multipart and streaming. |
| Authority · [int-recovery](../../worker-specs/contracts.md#int-recovery) | Prototype isolated restore exercise; PoC full restore and promotion are deferred. | Verify closure, receipt/audit position, policy and credentials before exposure; production promotion also requires old-writer fencing and new epoch. |
| Adapters · [int-gc](../../worker-specs/contracts.md#int-gc) | PoC embedded adapter and scoped cleanup remove eligible abandoned staged objects under authority lease/hold/fence rules. | Abort unfinished multipart where applicable, prevent resurrection and reconcile delete-before-ack; full GC qualification is deferred to later stages. |
| Jobs/hooks · [int-delegation](../../worker-specs/contracts.md#int-delegation) | Prototype bounded job/check executor receives only qualified scoped delegation; independent jobs are deferred in PoC. | Limit candidate/resource/action and expiry, deny ref authority, reject unqualified secrets/egress; required but unavailable hook blocks publication. |
| Projection · [int-pin](../../worker-specs/contracts.md#int-pin) | Prototype isolated projection test when reading protected revisions; PoC external consumers are deferred. | Resolve immutable authorized pin and reauthorize each protected read and search result; expired pins deny, gaps and replay remain separately tested. |
| Recovery · [int-event](../../worker-specs/contracts.md#int-event) | Prototype isolated restore validates authority event position and replay; PoC recovery consumer is deferred. | Compare checkpoint/receipt against ordered event position, detect gaps; MVP consumer proves high-water replay and production mirror waits for closure. |
| Native hosts · [int-stage](../../worker-specs/contracts.md#int-stage) | Prototype native adapter fixtures exercise scoped staged writes and independent verification; PoC native serving is deferred. | Native retention/materialization and transaction behavior need independent evidence; no Worker two-object result establishes native compatibility. |

## Production gates worked backwards

Production cannot inherit compatibility from a narrower stage. Its acceptance requires reviewed protocol matrices, exact data and permissions, policy/lineage evidence, private access and independent recovery/cleanup readback. Mirror serves the last verified authorized revision and reports lag until contiguous event closure is verified. Writer promotion requires a proven old-writer fence and new epoch; uncertainty pauses writes. Operator budgets, regional controls, permissions, quotas, RPO/RTO and provider capabilities remain unqualified. Self-service operation is required; a Support-dependent capability is narrowed, replaced or held while independent work proceeds.

MVP must establish durable replay and guarded publication before claiming this target. Prototype must first establish failure behavior and evidence for bounded jobs, multipart, checkpoint replay and restore. PoC establishes only a narrow, observable one-tenant HTTP path. No stage claims live evidence from fixtures, or tests for a deferred caller.

## Decisions carried through stages

| Decision | Backward obligation and open gate |
| --- | --- |
| D1 single commit identity | Across stages pin exact manifest and native asset versions; materialization/retention and multi-table conformance require separate evidence. |
| D2 repository authority | Keep single transaction for current head, generation, policy/evidence, epoch, receipt, audit, lineage and outbox; native/D1 alternatives require equivalent rollback/CAS proof. |
| D3 adapter capabilities | Publish only qualified capabilities and exact profile; do not imply provider wire compatibility. |
| D4 forge review | Forge is evidence source, not ref authority; re-fetch and bind candidate/base/generation/policy, reconcile async outcomes. PoC denies any operation whose required review cannot be satisfied. |
| D5 portable Rust | Shared deterministic rules and Rust Wasm; host ports and native behavior are separately qualified, and unrepresentable DO transactions remain in a suitable host adapter. |
| D6 pinned access | Reauthorize each protected read/list/scan, expiry denies, restricted-column raw/cached/direct access denied. Import and export have distinct write authority. |
| D7 mirror writer | Serve prior verified state through lag, validate ordered closure and fence before promotion. No active-active assumption. |

Owner for each decision, exact policy/schema, budgets and stage entry criteria remain open. No decision or stage gate is treated as accepted implementation evidence.
