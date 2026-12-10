# GUD runtime comparison and qualification plan

**Proposed; no runtime, speed, cost or memory measurements have been made.** Analysis baseline `bf040ccfbedc85a6a4e558e7f63e863568b966ec`. Read with the [Worker specifications](../worker-specs/index.md), [data governance](../data-governance/index.md), [seam inventory](../../service-seams/production/index.md), [contract register](../worker-specs/contracts.md) and [source provenance](../../design/provenance.json). Stage placement in this analysis was provisional at its baseline; see the later [stage reconciliation](../stages/canonical/index.md). No standalone Phase 6 independent review is recorded; hosted qualification and final corpus review remain open.

The proposed deterministic domain core is Rust; **all Wasm is Rust**. Repository authority remains a single writer per repository for every candidate and stage. Candidates are alternatives or diagnostic controls, never simultaneously authoritative writers. No alternate production authority is implied.

## Candidate comparison

| Candidate | Host and scope | Why evaluate; qualification and security boundary |
| --- | --- | --- |
| A | JavaScript Web API host, coarse Rust/Wasm domain calls and one repository SQLite Durable Object transaction. | Proposed baseline: retain provider bindings and transactional control in host while sharing deterministic rules. Measure ABI crossing/copies and cancellation. |
| B | `workers-rs` adapter and required glue with the same Rust core and one repository transaction. | Candidate only if current bindings express the entire transaction, rollback, storage and streaming behavior; otherwise retain A's JavaScript storage adapter. No split authority. |
| C | JavaScript same-semantics benchmark control. | Diagnostic comparison of equivalent behavior and workloads, not an alternate production authority. Match schemas, authorization and failure semantics. |
| D | Native host with same Rust core and separately qualified transactional database, storage and OS/SDK ports. | Qualifies native and OS/SDK-heavy work independently; does not inherit Workers conformance or two-table evidence. |

These are hypotheses, not rankings. Compare cold/warm startup, wall and CPU time, latency distributions, observable memory, threading/concurrency, serialization and crossing costs, data exposure, sandbox and memory-safety properties, binary/transfer size, toolchain and deployment compatibility. No zero-copy assumption: measure actual marshaling, typed-array copies and Wasm pages. Choice is gated by correctness, security, resource headroom, cost, operational fit and preregistered budgets, not performance in isolation.

## Role and provisional stage placement

Active = serving stage behavior; embedded = included in another serving unit; deferred = not yet an independent deployable; native = separate host profile. PoC, Prototype, MVP and Production names describe planning targets, not implemented systems. The same correctness requirements apply to all admitted work.

| Role | PoC | Prototype | MVP | Production target and comparison |
| --- | --- | --- | --- | --- |
| API and facades | Active Worker HTTP, A baseline; S3/Iceberg deferred. | Active co-release; qualify streaming and denial. | Active; S3/Iceberg only after contract conformance. | Split only for measured privilege/load/release benefit. A/B/C compare stream cancellation, auth, pins and first/last byte. |
| Tenant directory | Embedded reservation/reconciliation; placement open. | Embedded or separately qualified. | Active logically independent owner; split conditional. | Compare saga latency/retry and namespace isolation; no cross-DO atomicity. |
| Repository authority | Active one SQLite DO transaction. | Same single writer. | Same single writer. | A/B/C compare exact rollback, current policy, head/generation, receipt, audit, lineage and outbox; D uses equivalent native transaction. |
| Payload/asset adapters | Embedded API R2, two verified objects. | Embedded with multipart and backpressure qualification. | Qualified asset drivers and retained native versions. | Compare streaming, digest and closure with A/B and D; S3/native compatibility is separate. |
| Jobs/hooks | Executor deferred unless required policy admits only a qualified bounded executor; required gate never bypassed. | Bounded executor/evidence conditional. | Active only when scoped sandbox and resource limits pass. | A/B or D for CPU/SDK-heavy jobs; hooks cannot update refs or obtain unqualified secrets/egress. |
| Projection/search/delivery | Atomic authority outbox only; consumer deferred. | Consumer and checkpoint conditional. | Qualified replay, search authorization and delivery. | A/B/D by workload; Queue or K2 optional wakeup/projection, never authority. |
| Lifecycle/recovery | Embedded orphan cleanup with holds/fence. | Isolated restore drill and cleanup qualified. | Active recovery subject to scope, fencing and observed readback. | Qualify GC deletion fence, mirror lag/closure and failover; native alternative if supported. |
| Native clients and hosts | D fixtures and ports deferred, not implied by Worker smoke. | Qualify CLI/SDK and native transaction separately. | Mount/CSI and selected drivers gated independently. | Native OS/SDK workloads and cross-runtime/two-table conformance require their own evidence. |

## Correctness and security vetoes

Before performance acceptance every variant must pass the same fixtures and threat checks. A failure, missing evidence, inaccessible required control or unqualified provider behavior vetoes selection even if faster.

- Repository transaction: head/generation/policy/epoch checks and atomic commit of ref, same-fingerprint receipt, audit, verified applicable lineage and outbox; stale competing writer, policy revocation, lost response, changed-body conflict and rollback leave no partial effects. Repository-wide ownership cannot be sharded without equivalent policy, retention and ordered sequence proof.
- Security and data: reauthorize each pin/read/list/scan; deny raw objects, caches and direct credentials when a column is prohibited; filtered outputs are classified copies. Validate expiry and scope, secret redaction and no unauthorized egress; signed bearer URL expiry is not immediate revocation.
- Required hooks and review: bounded executor, no ref privilege, current candidate/base/generation/policy evidence, forge re-fetch, timeout/trap/ABA denial. Import verifies retained/materialized closure before candidate registration; export reads existing authorized pin with no candidate/ref write.
- Events and lifecycle: duplicate/gap and ambiguous delivery with checkpoint-before-ack, GC holds/tombstone/fence and delete-before-ack reconciliation, isolated restore and old-writer fencing; mirror keeps prior verified revision and reports lag until ordered closure. Missing bytes is an incident.
- Audit Rust unsafe/FFI, Wasm imports and dependency/glue pins, bounded ABI framing, integer length/overflow, UTF-8 validation, traps and cancellation; test typed-array views across Wasm memory growth. Do not leak credentials or protected bytes through traces, ABI buffers, errors or unqualified hooks.

If candidate B cannot express the complete atomic transaction, rollback and supported APIs, retain A's JavaScript storage adapter with the pure Rust core. If any candidate is inconclusive, keep the simpler supported host and name the owner and missing evidence.

## Paired experiment design

Before execution, register operator-approved correctness, latency, cost and resource-headroom budgets, supported limits, selection rules, workload versions, cleanup owners and confidence/stop criteria. Pin source and artifact hashes, crates/dependencies, compiler and glue, Wrangler/workerd/Node, native OS/CPU, compatibility flags, schema and seeded fixtures, account tier, region, network, caches, storage configuration and concurrency. Record any drift or unsupported feature. Use equivalent isolated namespaces and stores; randomize paired runs, never run competing candidate authorities on one repository.

Separate scopes and do not mix their results:

1. Pure deterministic kernel: identical small, typical and maximum supported manifests and policy inputs, seeded versions and correctness oracle.
2. ABI-only: same inputs and outputs across host/Wasm, boundary round trips, copied bytes, allocation and memory-growth/trap cases.
3. Local Worker plus equivalent store: authority transactions, streaming/backpressure, cancellation, slow clients, hot/distributed repositories and failure injection. Local results do not establish hosted behavior.
4. Hosted external end-to-end: request through verified receipt and read, concurrent readers/writers, competing updates, denials, aborts, retries and overload. Measure externally, including first and last byte; use documented platform metrics for CPU and platform observations.
5. Native kernel and end-to-end: same core and fixtures, separately qualified transactional and object-store ports; OS/SDK and CSI behavior remains its own scope.

Record offered load and successful completions, p50/p95/p99 with sample count and uncertainty, errors, timeout/overload rate, CPU and wall time, observed startup, first/last byte, operations/billing inputs, calls/copies, artifacts and transfer sizes. Separate JavaScript retained heap, Wasm page growth, native RSS and hosted allocation profiles. First observed request is a cold-start proxy, not proof of a cold instance; upload/startup timing measures deployment initialization. Worker clock behavior around CPU work makes external timing and platform metrics necessary. Correlate identical inputs and completed outcomes, not merely requests sent. Do not claim improvement without paired evidence.

## Self-service experiment lifecycle

Before each stage, operator verifies tier, documented capabilities, quotas, isolated account/namespace and IaC state, identity, scoped grants, synthetic fixtures, expected costs, holds and cleanup/readback ownership. During execution provision dependencies and bindings in order, exercise allowed/denied and correctness cases before performance, monitor budgets and pause on loss of required capability. Afterward close admission, fence and drain, reconcile jobs/outbox and receipts, abort multipart uploads, remove eligible staged objects subject to holds, revoke credentials and retire resources. An independent verifier reads back control-plane grants and data existence separately, then an independent observer verifies verifier revocation. Empty local logs or access denial alone do not prove provider disposal. No Support, special quota, private enablement or provider-only recovery is assumed; narrow the affected envelope or select a qualified native path.

Provider references for future verification: [Rust on Workers](https://developers.cloudflare.com/workers/languages/rust/), [Workers limits](https://developers.cloudflare.com/workers/platform/limits/), [security model](https://developers.cloudflare.com/workers/reference/security-model/), [metrics](https://developers.cloudflare.com/workers/observability/metrics-and-analytics/), [memory profiling](https://developers.cloudflare.com/workers/observability/dev-tools/memory-usage/). Exact versions, account limits, measurements and supportability remain unverified.
