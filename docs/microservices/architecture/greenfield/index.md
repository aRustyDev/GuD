> **Captured draft: unverified proposal, not runtime evidence.** See [provenance](../../../design/provenance.json) and the [seam inventory](../../../service-seams/production/index.md).

> **Phase 3 reconciliation:** This captured draft is historical. The [revised seam inventory](../../../service-seams/production/index.md) and [comparison ledger](../../../service-seams/production/comparison-ledger.md) take precedence; the tenant saga, GC fence, atomic receipt/outbox and recovery gates remain proposals.

# gud target architecture

<a id="app-gud"></a>

**Mode** Greenfield · **Status** Proposed · **Scope** Native and Cloudflare-native deployments

The [PRD](../../../design/prd.md), [feature inventory](../../../design/features.md), and [behavioral specification](../../../design/spec.md) define the intended product. At the initial repository revision, the [README](../../../../README.md) describes the project and there is no runtime evidence. Component placement, scale, and deployment-specific conformance are design hypotheses.

## Requirements and assumptions

| Requirement | Architectural implication |
| --- | --- |
| <a id="req-atomic-publication"></a> Repository-scoped publication | One authority serializes ref updates. Immutable data is prepared before the transaction. Readers resolve the whole repository at one revision. [Workspace and commit](../../../design/spec.md#commit) |
| <a id="req-shared-policy"></a> Uniform controls | All protected operations reach the same policy and ref enforcement. Delegation is scoped to an authorized operation and pinned version. [Security](../../../design/spec.md#security) |
| <a id="req-adapter-isolation"></a> Heterogeneous assets | Asset adapters guarantee only declared capabilities. Native revisions are durable and retained before they can be included in publication. [Adapter contract](../../../design/spec.md#adapters) |
| <a id="req-recovery"></a> Recoverable versions | A backup or mirror serves a position only after it has a verified closure of all referenced data. Writer authority is fenced during promotion. [Lifecycle](../../../design/spec.md#lifecycle) |
| <a id="req-portable-runtime"></a> Portable behavior | The API can run in Workers and as a native service. Shared behavior is verified by the same conformance suite. [Operating contract](../../../design/spec.md#operating-contract) |

The repository is the transaction and policy boundary. Assets must be pinned and retained by gud or under a verifiable agreement with the provider. Throughput is expected to scale across repositories. Contention on a single repository or branch must be benchmarked before selecting a production metadata topology. [Design decisions](../../../design/decisions.md)

## Responsibilities and state ownership

These names describe logical responsibilities. They can share a release or runtime while preserving the authority boundaries in the table.

| Component | Responsibility and owned state | Deployment boundary |
| --- | --- | --- |
| <a id="svc-control-api"></a> API and catalog facade | Authenticate requests, resolve authorized pins, expose the HTTP API and Iceberg REST catalog, and route mutations to the authority. Request state is ephemeral. | Cloudflare Worker or native API service. The Iceberg facade can share this deployment. |
| <a id="svc-version-authority"></a> Versioning engine and repository authority | Own repository metadata, refs and generations, commit registration, workspaces, review records and policy, operation outcomes, authoritative audit and event ordering, and writer epoch. Apply the portable deterministic rules and the atomic transition. | Repository-scoped Durable Object proposed for Cloudflare. Native service backed by a transactional metadata database. |
| <a id="svc-storage-adapters"></a> Storage and asset adapters | Manage immutable content in backing storage and prepare exact native versions, with integrity and dependency information. Provider writes are scoped to staging, retention, or authorized cleanup. | Shared driver contracts. Runs in the API host or in a job runtime according to workload and SDK needs. |
| <a id="svc-s3-gateway"></a> S3-compatible gateway | Authenticate SigV4 clients, map requests to authorized read pins or workspaces, and stream or delegate I/O. Owns protocol translation. The authority owns publication. | Worker or native gateway. May share the API release. |
| <a id="svc-client-hosts"></a> CLI, local mount, and CSI | `git-gud` manages local working copies and calls the API. The mount service manages file handles and overlays. The CSI controller and node plugin bind volumes using scoped credentials. Clients own local caches and unsubmitted work. | Native CLI and desktop or node processes. CSI controller and node components deploy to Kubernetes. |
| <a id="svc-jobs"></a> Job and integration workers | Own job attempts, progress, and produced evidence. Compute diffs, merge plans, validation, imports, exports, and run forge and catalog projections. A job proposes results to the authority for current authorization and publication. | Cloudflare or native workers with workload-appropriate CPU, memory, and credentials. |
| <a id="svc-event-delivery"></a> Event delivery and search | Read the authoritative event log. Own webhook delivery offsets and search indexes. Reauthorize search responses and support rebuild and replay from durable sources. | Cloudflare or native background workers with appropriate queues and an index service. |
| <a id="svc-recovery"></a> Lifecycle and recovery jobs | Plan garbage collection and run verified, lease-aware cleanup. Write backup checkpoints and advance verified mirror replicas. Ref and writer epoch changes still pass through the relevant authority. | Deployment or region-scoped job executors. Recovery credentials are separate from normal data-write credentials. |

## Proposed component relationships

```mermaid
flowchart LR
    CLI[CLI, local mount, CSI] -->|HTTPS| API[API and Iceberg REST]
    Clients[S3 clients] -->|SigV4| S3[S3 gateway]
    API -->|Authorized commands| Authority[Repository authority]
    S3 -->|Pins and staging| Authority
    S3 -->|Stream or delegate| Data[Immutable object storage]
    Authority -->|Refs, policy, audit, event log| Metadata[(Transactional metadata)]
    Authority -->|Durable work| Jobs[Jobs and integration workers]
    Jobs -->|Prepare and verify| Data
    Jobs -->|Pin and validate| Native[Native asset systems]
    Jobs -->|Review and catalog projections| External[Forges, catalogs, orchestrators]
    Jobs -->|Evidence and results| Authority
    Metadata -->|Ordered event replay| Delivery[Search, delivery, and recovery jobs]
    Delivery -->|Verified revisions| Mirror[Backup or mirror destination]
```

## Primary operations and failures

<a id="op-publish"></a>
### Stage and publish a change

The API opens an authorized workspace with a read pin and expected target head. Storage drivers accept staged bytes or isolated native writes and verify their immutable references. Jobs compute a frozen candidate and return evidence. When policy permits, the authority atomically checks the head and generation and writes the ref, audit, operation outcome, and ordered event. The event dispatcher reads that record after publication. A lost response can be reconciled by idempotency key. A failed preparation leaves only staged resources eligible for later cleanup. Concurrent publication returns a stale-head outcome and preserves workspace state until expiry. [Commit specification](../../../design/spec.md#commit)

<a id="op-read"></a>
### Resolve and read a consistent view

A client asks the API, catalog, or gateway to resolve an authorized ref. The authority returns a pin tied to a canonical position. Each lookup uses the same manifest and confirms authorization. Services either stream bytes or grant scoped, time-limited transfer credentials. A failed authoritative lookup blocks new protected access. Previously issued direct credentials expire according to the profile. A committed pin whose data is missing is a durability incident and must not silently fall back to a different version. [Read consistency](../../../design/spec.md#model), [Security](../../../design/spec.md#security)

<a id="op-review"></a>
### Review with an external forge

The integration worker links the forge change to a gud review and obtains authenticated evidence of current external state. Check workers record results against the exact candidate. The authority uses those results and current policy to decide publication. Duplicate notifications reconcile to the same requested operation. Forge outages pause the affected checks and reconciliation. They do not change already published refs. [Review specification](../../../design/spec.md#review)

<a id="op-recover"></a>
### Restore or promote a mirror

Recovery jobs transfer immutable content and verify a checkpoint before exposing it on the destination. The destination advances through ordered repository events. Operators can observe the last verified sequence and any missing data. Only a fenced handoff can grant a new writer epoch. If a partition prevents the previous writer from being fenced, the destination can continue serving verified reads and must refuse automatic writer promotion. [Recovery specification](../../../design/spec.md#lifecycle)

<a id="deployment"></a>
## Deployment and trust boundaries

- **Cloudflare-native.** A Worker serves control and catalog APIs. A repository-scoped, SQLite-backed Durable Object is the proposed transaction authority, with immutable blobs and manifests stored in R2. The endpoint can delegate authorized bulk transfers. Queue-driven jobs use runtimes sized for the workload. Validate repository contention and operation budgets before settling deployment limits. [Workers Rust support](https://developers.cloudflare.com/workers/languages/rust/), [Durable Objects storage](https://developers.cloudflare.com/durable-objects/best-practices/access-durable-objects-storage/), [R2 conditional operations](https://developers.cloudflare.com/r2/api/s3/conditional-operations/)
- **Native.** The same versioning rules run in the native API process. A transactional metadata database and configured object store provide the equivalent correctness guarantees. Workers for background jobs can run beside the API or as separate processes. The local filesystem driver supports development and single-host deployment profiles.
- **Client and integration boundaries.** Native clients, CSI processes, and integrations authenticate over versioned interfaces. Forge and orchestration inputs are untrusted events until verified. Only repository authorities can update refs. Upload credentials authorize staging or tightly scoped transfer.
- **Release and rollback.** Version API, manifest, job, and event contracts. Upgrade readers before enabling writers of required new metadata. Preserve replay compatibility during rolling upgrades. An incompatible irreversible data migration requires a verified checkpoint, a reader/writer upgrade gate, and a documented recovery path.

## Operating criteria

| Component | Healthy | Ready |
| --- | --- | --- |
| API or gateway | Process can handle and trace requests. Sustained dependency or latency errors alert operators. | Admit protected reads and writes only when auth, authority, and the required storage path can validate the request. Admission may differ by operation. |
| Repository authority | Transaction progress and event sequencing are measurable. A stalled transaction path alerts operators. | Admit writes only with consistent metadata, compatible schema, and a valid writer epoch. |
| Jobs, delivery, and search | Heartbeats, queue age, retries, and progress are visible. Failed jobs and expired leases are recoverable. | Poll only for compatible work with required credentials and reachable dependencies. Resume after recovery. Search checks current authorization before returning results. |
| Recovery | Last verified backup or mirror sequence and lag are observable. Missing content or divergence alerts operators. | Publish destination refs only after verification. Admit destination writes only with proven fencing. |

The design still needs engine integration tests, repository contention and job sizing data, key-management decisions, compatibility profiles, and recovery exercises. [Open decisions](../../../design/decisions.md#open-decisions)

## Phase 4 specifications

See the [Worker and companion specification bundle](../../worker-specs/index.md) for proposed contracts and flows.
