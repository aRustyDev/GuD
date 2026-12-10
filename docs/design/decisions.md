> **Captured draft: unverified proposal, not runtime evidence.** See [provenance](provenance.json) and the [seam inventory](../service-seams/production/index.md).

# Proposed design decisions

These choices define the ideal target for review. The [behavioral specification](spec.md) carries their observable implications. The [architecture](../microservices/architecture/greenfield/index.md) shows the proposed placement.

<a id="dec-repository-commit"></a>
## D1. Give the repository a single commit identity

A gud commit pins an object manifest and exact versions of registered assets. This gives consumers a consistent revision across tables, files, and releases. Object-only versioning leaves semantic table operations to other systems. A table-only catalog limits what can be published with the tables. The repository model requires explicit native-version retention and reader pinning. Revisit the model if the primary workload requires transactions spanning independently owned repositories. [Consistency contract](spec.md#model)

<a id="dec-authoritative-publication"></a>
## D2. Move refs through one repository authority

Freeze and verify immutable candidate data first. In one metadata transaction, compare the expected refs, advance the target, and persist the audit, idempotency outcome, and event. This leaves room for retries across object storage and background jobs while keeping one publication boundary. Native catalogs and storage adapters can prepare versions or receive projections through their own protocols. Revisit the backing metadata design when large-repository or hot-ref measurements exceed the deployment targets. [Commit contract](spec.md#commit)

<a id="dec-capabilities"></a>
## D3. Declare capabilities per adapter and asset type

Treat storage drivers, asset adapters, metadata catalogs, and delivery integrations as distinct contracts. Support Iceberg and Delta as managed Parquet table profiles and pin native revisions for other assets. Capabilities distinguish exact reads, managed writes, logical diff, semantic merge, and finer-grained policy enforcement. A uniform lowest-common-denominator interface would hide differences that determine safety. Require conformance evidence before expanding any profile. [Adapter contract](spec.md#adapters)

<a id="dec-forge"></a>
## D4. Use forge PRs as the review surface

Use a small review manifest to identify the immutable gud candidate. Forge-specific integrations provide approvals, comments, and checks. The gud authority verifies those results and current policy when publishing. A forge merge and a gud publication can complete at different times, so both states are visible and reconcilable. A native review client may use the same gud review record. Revisit the integration mechanism when a forge offers stronger guarantees for correlating external publications. [Review contract](spec.md#review)

<a id="dec-runtime"></a>
## D5. Share the domain engine across native and Workers runtimes

Use portable Rust domain rules as the proposed common implementation, with a Wasm Workers adapter and native host adapters. Keep CLI, filesystem mounts, CSI, and heavyweight processing in suitable host processes. The Cloudflare-native profile can use Workers for the API, a repository authority backed by Durable Objects, and R2 for immutable data. A native profile can use a transactional metadata database and pluggable object storage. Parallel implementations would increase the risk of semantic drift. Revisit Rust/Wasm placement if dependency or runtime benchmarks fail, preserving the same protocol and conformance contract. [Proposed deployment](../microservices/architecture/greenfield/index.md#deployment), [Workers Rust support](https://developers.cloudflare.com/workers/languages/rust/)

<a id="dec-data-access"></a>
## D6. Pin reads and stage writes across access surfaces

Use explicit read pins for reproducibility. Use workspace isolation for mount, CSI, S3, and query-engine writes. Only gud publication moves refs. This keeps protection rules enforceable and lets compatible clients stage work without accidentally publishing it. Define mount behavior and S3 compatibility per profile. Grant direct storage access only where its scope and revocation window meet policy. Revisit mediation for clients that require immediate revocation or centralized read auditing. [Client interfaces](spec.md#interfaces), [Security contract](spec.md#security)

<a id="dec-mirror"></a>
## D7. Replicate verified revisions with one active writer

Mirrors apply ordered events after verifying payloads and metadata. Promotion requires a fenced handoff of writer authority. The tradeoff is an explicit recovery point during regional failures and a publication pause when fencing is uncertain. Active-active requires a separate conflict and authority model. Revisit it only with a requirement for concurrent independent publishers. [Mirror contract](spec.md#lifecycle)

<a id="open-decisions"></a>
## Open decisions and validation evidence

| Decision | Evidence needed |
| --- | --- |
| Commit and manifest encoding, hashing, and schema evolution | Cross-runtime fixtures, large-manifest benchmarks, migration, and interoperability checks. Decide whether content digests are exposed as public commit IDs. |
| API and client compatibility | An OpenAPI definition and error map, command grammar, S3 operation matrix, mount filesystem semantics, and compatibility tests with actual clients. |
| Native engine and catalog write paths | Prove isolated writes, pinned multi-table reads, dependency retention, and recovery against selected Iceberg and Delta engines. Verify Basin Catalog, Glue, and Unity capabilities before selecting integration modes. |
| Database and dataset connector guarantees | Prove snapshot consistency, version survival, semantic diff and merge scope, and export fidelity for each published profile. |
| Cloudflare metadata and job placement | Measure repository authority contention, safe manifest size, cold-start behavior, and worker resource use. Validate metadata transaction recovery and file transfer paths on both deployments. |
| Identity and policy model | Choose policy grammar, RBAC and ReBAC evaluation, identity propagation and revocation windows, key management, and cross-surface audit behavior. |
| Durability and scale targets | Set workload classes, service-level targets, recovery point and recovery time by tier, mirror fencing mechanism, and explicit operator acceptance for restore drills. |
| Retention and erasure | Prove holds, erasure coordination, audit minimization, native snapshot retention, and behavior when a source or destination controls an external copy. |
| Compatibility and trust for third-party integrations | Confirm provider permissions, Git forge plan features, signing and rotation, data-contract execution isolation, and event replay under rate or credential limits. |
