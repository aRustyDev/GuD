> **Captured draft: unverified proposal, not runtime evidence.** See [provenance](provenance.json) and the [seam inventory](../service-seams/production/index.md).

# Target feature inventory

All rows are part of the ideal target. A named integration is a target capability, subject to the documented profile and its conformance checks. Each ID is used by the [BDD scenarios](bdd/index.md) and links to the relevant [specification](spec.md).

<a id="repository-and-versioning"></a>
## Repository and versioning

| ID | Feature | Target capability |
| --- | --- | --- |
| GUD-01 | Repository and tenancy | Create tenant-scoped repositories with stable identities, namespaces, a default branch, and isolation. [Data model](spec.md#model) |
| GUD-02 | Workspaces and staging | Isolate mutable work, stage object and asset changes, resume interrupted uploads, and abort or expire unpublished work. [Workspace and commit](spec.md#commit) |
| GUD-03 | Atomic commits | Freeze an immutable repository manifest and publish a single ref transition with concurrency control, idempotent retries, audit, and event capture. [Workspace and commit](spec.md#commit) |
| GUD-04 | Branches and tags | Create zero-copy branches, protect branch updates and deletes, and protect tag creation and deletion. Tags pin immutable revisions. [References and history](spec.md#refs) |
| GUD-05 | History and rollback | Navigate commit history, resolve revisions and timestamps, restore a retained state, revert a selected change, and support an explicitly protected reset. [References and history](spec.md#refs) |

<a id="diff-and-merge"></a>
## Diff, merge, and collaboration

| ID | Feature | Target capability |
| --- | --- | --- |
| GUD-06 | Data-aware diffs | Compare objects, schemas, partitions, and keys or domain entities where supported. Show completeness and distinguish physical rewrites from confirmed logical changes. [Diff and merge](spec.md#merge) |
| GUD-07 | Merge planning and resolution | Preview three-way merges, classify conflicts, stage explicit resolutions, and publish a reviewed candidate against the expected target head. [Diff and merge](spec.md#merge) |
| GUD-08 | Native pull and merge requests | Connect GitHub, GitLab, and Gitea reviews to exact gud revisions. Support ownership reviews, status checks, revalidation, and reconciliation. [Review and checks](spec.md#review) |
| GUD-09 | Data contracts and validation | Run required pre-publication checks for schema, keys, freshness, quality, or sensitive content. Retain decision evidence and expose check status. [Review and checks](spec.md#review) |

<a id="clients-and-access"></a>
## Clients and access

| ID | Feature | Target capability |
| --- | --- | --- |
| GUD-10 | Local CLI | Distribute `git-gud` for `git gud …` and standalone invocation. Support working copies, status, structured output, and selective offline materialization. [Interfaces](spec.md#interfaces) |
| GUD-11 | Local mount service | Mount immutable revisions or explicit tracking views. Support writable workspace overlays, configurable caching, and documented filesystem semantics. [Interfaces](spec.md#interfaces) |
| GUD-12 | Kubernetes CSI | Mount a pinned revision or isolated workspace in a pod. Specify volume binding, access modes, credential rotation, and node failure behavior. [Interfaces](spec.md#interfaces) |
| GUD-13 | API and SDKs | Publish a versioned HTTP API and OpenAPI contract with typed SDKs, paginated reads, resumable jobs, stable errors, and version discovery. Target Python, Rust, Go, and TypeScript SDKs. [Interfaces](spec.md#interfaces) |
| GUD-14 | S3-compatible gateway | Provide SigV4, branch or revision read views, range reads, listing, and explicit workspace write views with multipart uploads. Publish the supported operation matrix. [Interfaces](spec.md#interfaces) |

<a id="storage-and-integrations"></a>
## Storage and integrations

| ID | Feature | Target capability |
| --- | --- | --- |
| GUD-15 | Storage adapters | Support local files, AWS S3, Cloudflare R2, Google Cloud Storage, and Azure Blob through declared immutable ingest, integrity, read, and deletion capabilities. [Adapter contract](spec.md#adapters) |
| GUD-16 | Lakehouse tables | Use Parquet for managed lakehouse payloads and support Iceberg and Delta Lake with exact version reads, workspace writes, and merge profiles. Expose a gud-aware Iceberg REST catalog and pinned engine reads. [Adapter contract](spec.md#adapters) |
| GUD-17 | Databases, datasets, and models | Register Dolt (SQL, vector, and graph representations as supported by the adapter), LadybugDB, SQLite, LanceDB, Hugging Face Datasets, and MLflow. Declare capabilities per data type and integration. [Adapter contract](spec.md#adapters) |
| GUD-18 | Catalogs and metadata search | Integrate AWS Glue Data Catalog, Unity Catalog, OpenMetadata, and Cloudflare Basin Catalog. Index asset and version metadata with current authorization and a visible index watermark. [Catalogs and search](spec.md#catalogs) |
| GUD-19 | Hooks, events, and orchestration | Support Lua hooks, webhooks, and Dagster, Mage AI, and Airflow integrations. Provide durable change events, resumable delivery, and replay. [Events](spec.md#events) |
| GUD-28 | Data packages and portability | Import, verify, materialize, and export pinned datasets and curated releases. Preserve source identity and integrity metadata and reproduce compatible imports from a portable manifest. [Adapter contract](spec.md#adapters) |

<a id="lifecycle-and-operations"></a>
## Security, lifecycle, and operations

| ID | Feature | Target capability |
| --- | --- | --- |
| GUD-20 | Identity and credentials | Support OAuth 2.0 and OIDC SSO, validated JWTs, workload identities, scoped API keys, STS credentials, and short-lived presigned URLs. [Security](spec.md#security) |
| GUD-21 | Fine-grained authorization | Support RBAC and ReBAC across tenants, repositories, refs, paths, and assets. Enforce row and column restrictions through approved query and export paths. [Security](spec.md#security) |
| GUD-22 | Audit and lineage | Record who changed or accessed protected data as required by policy, what revision was affected, and which code and data inputs produced an output. [Events](spec.md#events) |
| GUD-23 | Retention and garbage collection | Preserve reachable retained revisions, leases, and holds. Support dry-run GC, expiration, and audited erasure rules. [Lifecycle](spec.md#lifecycle) |
| GUD-24 | Backup and restore | Restore a consistent repository checkpoint with refs, policy, audit coverage, and verified bytes. Verify restoration and make any recovery gap visible. [Lifecycle](spec.md#lifecycle) |
| GUD-25 | Transactional mirroring | Replicate complete, verified revisions and ordered ref updates. Support replay, visible lag, fenced failover, and explicit divergence resolution. [Lifecycle](spec.md#lifecycle) |
| GUD-26 | Native and Cloudflare deployment | Run repository control on Cloudflare Workers with native platform storage interfaces, and run a native service outside Cloudflare. Require behavioral conformance across both. [Operating contract](spec.md#operating-contract) |
| GUD-27 | Operability | Provide readiness and liveness, quotas, throttling, trace IDs, metrics, migration and rollback procedures, compatibility profiles, and repair tooling. [Operating contract](spec.md#operating-contract) |
