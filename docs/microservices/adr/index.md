# GUD architecture decision records

**Proposed design; implementation, named approval and runtime evidence remain open.** Baseline `bbd54d3b283864f10a6e1f8322ad7bde52aa38f5`. Source D1–D7 remain unchanged, captured proposals with [provenance](../../design/provenance.json); no actual supersession is recorded. The reviewed [stage reconciliation](../stages/canonical/index.md), [task manifest](../tasks/manifest.json) and [roadmap](../roadmap/index.md) establish planning scope, not execution or measured results. The independent Phase 12 ADR design review passed at `e4c787882ea89cd955e5c91a637f01703ac84411` (phase-12-review-03); final corpus review remains pending. All Wasm is Rust; no Support-dependent path is assumed.

[Original decisions](../../design/decisions.md) · [Requirements](../../design/features.md) · [Specification](../../design/spec.md) · [BDD](../../design/bdd/index.md) · [Contracts](../worker-specs/contracts.md) · [Governance](../data-governance/index.md) · [Runtime analysis](../runtime-analysis/index.md) · [Task records](../tasks/records.md)

| ID | Decision | Status and source |
| --- | --- | --- |
| [D1](records.md#d1) | D1. Repository revision identity | Captured proposed [source](../../design/decisions.md#dec-repository-commit); admitted scope conditional on qualification. |
| [D2](records.md#d2) | D2. Repository publication authority | Captured proposed [source](../../design/decisions.md#dec-authoritative-publication); admitted scope conditional on qualification. |
| [D3](records.md#d3) | D3. Capability-based adapters | Captured proposed [source](../../design/decisions.md#dec-capabilities); admitted scope conditional on qualification. |
| [D4](records.md#d4) | D4. Forge review and publication evidence | Captured proposed [source](../../design/decisions.md#dec-forge); admitted scope conditional on qualification. |
| [D5](records.md#d5) | D5. Portable Rust core and host adapters | Captured proposed [source](../../design/decisions.md#dec-runtime); admitted scope conditional on qualification. |
| [D6](records.md#d6) | D6. Pinned access and staged writes | Captured proposed [source](../../design/decisions.md#dec-data-access); admitted scope conditional on qualification. |
| [D7](records.md#d7) | D7. Verified replication and one writer | Captured proposed [source](../../design/decisions.md#dec-mirror); admitted scope conditional on qualification. |
| [X1](records.md#x1) | Tenant directory and initialization | Derived proposed constraint; owner and qualification open. |
| [X2](records.md#x2) | Bounded hooks and policy-authorized override | Derived proposed constraint; owner and qualification open. |
| [X3](records.md#x3) | Transactional outbox, replay and lineage | Derived proposed constraint; owner and qualification open. |
| [X4](records.md#x4) | Fenced GC, erasure and isolated recovery | Derived proposed constraint; owner and qualification open. |
| [X5](records.md#x5) | Independent self-service lifecycle | Derived proposed constraint; owner and qualification open. |

D1–D7 remain provisional or conditional, with no unrecorded supersession. The source-permitted audited checker override remains an open policy decision, outside admitted fail-closed profiles; see [X2](records.md#x2). Each task and stage is planned future work.

<!-- OBS-v1 -->
## Worker observability acceptance

OBS-v1 is the portfolio development requirement. Retain stronger service-specific restrictions. Any prohibited signal needs a reviewed alternative with an owner, test receipt and review trigger. Existing proposed sink and release decisions keep their status. See [gud OBS-v1](../observability.md#dec-obs-v1).
