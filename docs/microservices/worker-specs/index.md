# GUD Worker and companion specifications

**Proposed; no implementation or provider qualification is implied.** Phase 4 is based on accepted seam revision `188f78e0953e921878da32518c1ad6232757acea`; [seam inventory](../../service-seams/production/index.md), [comparison ledger](../../service-seams/production/comparison-ledger.md), [captured draft provenance](../../design/provenance.json), and [BDD scenarios](../../design/bdd/index.md) retain source scope. Phase 4 independent design review passed at `6f978c5ce3b9530123d6e893546df2d2014683c7` (phase-04-review-02), and the subsequent seam summary passed at `9788b71a267aee908d92e067bf62c5f7a3acabb3` (phase-04-review-03). All schemas, TTLs, limits, principal names, exact transports and error encodings are open decisions. No cross-project contract has been identified; ownership remains open.

[Contract register](contracts.md) · [Architecture and workflows](flows.html) · [API](api.md) · [Directory](directory.md) · [Authority](authority.md) · [Adapters](adapters.md) · [Jobs](jobs.md) · [Projection](projection.md) · [Recovery](recovery.md) · [Native companions](native.md)

## Proposed deployment and qualification

One initial Worker co-releases API and R2 adapter, with a repository-scoped SQLite Durable Object authority. Directory is a logically independent owner; placement and deployability are open. HTTP is first-slice; S3/SigV4 and Iceberg facades are gated. Jobs, projections and recovery are conditional, and neither Queue, Workflow nor K2 is authoritative or required in the first slice. Native profiles use equivalent transactional and storage ports. Rust is the proposed portable domain engine and all Wasm is Rust; implementation and conformance are unproven.

First slice: one tenant, repository and workspace, stage and independently verify two objects, atomically publish one head, and read a pin across a concurrent head update. Exercise stale competing writers, lost reply same key and fingerprint, changed-payload key conflict, precommit failure, policy denial/revocation and abandoned staging cleanup. This does not prove two-table, S3, cross-runtime or native conformance.

## Requirements coverage

| Requirements | Spec and contracts | Scenario and qualification |
| --- | --- | --- |
| GUD-01 | [Directory](directory.md), [int-tenant](contracts.md#int-tenant) | [Repository scenarios](../../design/bdd/repository.feature); partial reservation, rename race and reconciliation. |
| GUD-02, 14 | [API](api.md), [adapters](adapters.md), [int-stage](contracts.md#int-stage) | [Repository](../../design/bdd/repository.feature), [clients](../../design/bdd/clients.feature); resume/multipart, integrity and cleanup. |
| GUD-03–05 | [Authority](authority.md), [int-command](contracts.md#int-command) | [Repository](../../design/bdd/repository.feature); atomic receipt/ref/outbox and revert/reset distinction. |
| GUD-06–09 | [Jobs](jobs.md), [int-evidence](contracts.md#int-evidence) | [Review](../../design/bdd/review.feature); candidate/base/policy/ABA race and forge outage. |
| GUD-10–13 | [Native companions](native.md), [API](api.md), [int-pin](contracts.md#int-pin) | [Clients](../../design/bdd/clients.feature); pin expiry, auth and exact reads. |
| GUD-15–17, 28 | [Adapters](adapters.md), [jobs](jobs.md), [int-stage](contracts.md#int-stage) | [Integrations](../../design/bdd/integrations.feature); retained native versions, closure, import candidate registration and export from an existing authorized pin without candidate mutation. |
| GUD-18–19, 22 | [Projection](projection.md), [jobs](jobs.md), [authority](authority.md), [int-event](contracts.md#int-event), [int-evidence](contracts.md#int-evidence) | [Integrations](../../design/bdd/integrations.feature), [operations](../../design/bdd/operations.feature); bounded precommit hook gating, authoritative lineage, gap, duplicate, authorization and replay. |
| GUD-20–21 | [API](api.md), [int-delegation](contracts.md#int-delegation) | [Security](../../design/bdd/security.feature); policy revocation, bearer expiry and denial of raw/cache/preview/direct access when any row or column is restricted; qualified filtering excludes prohibited content or defers. |
| GUD-23 | [Recovery](recovery.md), [int-gc](contracts.md#int-gc) | [Operations](../../design/bdd/operations.feature); tombstone fence and delete-before-ack. |
| GUD-24–25 | [Recovery](recovery.md), [int-recovery](contracts.md#int-recovery) | [Operations](../../design/bdd/operations.feature); verified restore, position, writer fencing and lagged mirror advancement after complete ordered closure. |
| GUD-26–27 | [Native companions](native.md), [authority](authority.md) | [Operations](../../design/bdd/operations.feature); separate native/Workers conformance, readiness and telemetry. |

## Operator-controlled lifecycle

For every future stage the operator owns separate account/tier assumptions, identity and IaC state. **Before:** verify documented self-service account access, control-plane scopes, resource availability, quotas, secret references, cleanup inventory and rollback plan. **During:** provision dependencies then scoped runtime bindings through supported IaC/API or documented manual self-service steps; read back grants, execute a synthetic smoke, record resource identities and pause if prerequisites fail. **After:** restore or rollback when appropriate, retire synthetic resources, revoke credentials, reconcile state and use an independent second observer to read back deletion. Empty local logs are not proof of provider-side disposal. Provider capabilities, permissions, limits and exact Terraform coverage remain unqualified. No Support ticket, quota exception, private preview, provider-only recovery or deletion is assumed; block or narrow the affected capability and continue an independently usable slice.

## Phase 5 data governance

See the [data-governance bundle](../data-governance/index.md) for synthetic flows, copy retention, permissions and stage lifecycle. It is proposed and awaits independent review.

## Phase 6 runtime analysis

See the [runtime comparison and qualification plan](../runtime-analysis/index.md); all performance results are hypotheses pending experiments and final corpus review.

## Reconciled stages

See the [canonical stage reconciliation](../stages/canonical/index.md) for the proposed role, feature and handoff ledger; the independently reviewed forward and backward drafts remain preserved.

## Phased roadmap

The proposed [delivery roadmap](../roadmap/index.md) derives milestones from the reviewed task graph.

<!-- OBS-v1 -->
## Worker observability acceptance

Each active role inherits the stage-specific signal contract and operation proof. Embedded work uses the serving host. Preserve explicitly disabled roles and document their activation gate. See [gud OBS-v1](../observability.md#task-observe).
