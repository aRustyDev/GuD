> **Captured draft: unverified proposal, not runtime evidence.** See [provenance](provenance.json) and the [seam inventory](../service-seams/production/index.md).

# gud behavioral specification

**Status** Proposed target contract

This document defines observable behavior. **MUST**, **SHOULD**, and **MAY** distinguish required behavior, expected defaults, and optional behavior within a declared profile. The [feature inventory](features.md) supplies requirement IDs. The [design decisions](decisions.md) track implementation choices and unresolved profiles.

<a id="model"></a>
## 1. Data model and consistency

| Entity | Required meaning |
| --- | --- |
| Tenant and repository | A tenant is an administrative and security boundary. A repository belongs to one tenant and is the unit of commit, policy, recovery, and ordered ref events. Repository identity survives renaming. |
| Commit | An immutable record with a repository-scoped identity, ordered parents, manifest identity, verified author or service identity, creation metadata, and optional provenance. A commit can be the base of multiple branches. |
| Manifest | A logical map from stable asset identity or normalized repository object path to an immutable descriptor. Descriptors identify object content or a native asset revision plus dependency and integrity information needed to reconstruct it. |
| Branch and tag | A branch is a mutable ref. It has a generation that changes on each update. A tag is a named immutable reference to one commit for its lifetime, with optional release metadata. |
| Workspace | An isolated mutable overlay with a recorded base commit, target branch and generation, authorization, expiry, and staged objects or native changes. |
| Review and candidate | A review identifies source and target, their exact revisions, a proposed result, required policy and check revisions, and evidence of approval. |
| Read pin | A resolved commit and retention lease for a multi-request read. It conveys a consistent view for its lifetime, subject to current authorization. |

A repository MUST initialize with a default branch and an empty root commit. Identities, cursors, and credentials MUST be scoped to the repository or tenant that issued them. Adapters and access surfaces MUST agree on path normalization, encoding, and name conflicts. Case or Unicode conversions MUST reject ambiguous input instead of making an existing entry unreachable.

The ref update is the visibility boundary. A successful update makes the whole manifest visible to authorized gud-aware readers. Read operations involving multiple assets or pages MUST reuse one commit to prevent results from crossing revisions. A tracking view resolves a new head for each documented read operation or session. A client MAY renew an authorized pin. An expired or denied pin MUST fail explicitly if the operation requires it. Native clients that bypass gud observe the semantics of their native service. Atomic updates across repositories and external systems require their own coordination.

<a id="commit"></a>
## 2. Workspace and commit

1. Open a workspace from an authorized commit and capture the target branch identity, head, and generation. Workspace creation does not allocate duplicate data for unchanged entries.
2. Stage creates, replacements, deletes, metadata updates, and asset revision references. A rename changes the logical map as one staged operation where the surface supports it. An upload MUST report complete only after its byte count and integrity information are verified. Multipart uploads MAY be resumed within their workspace and lease.
3. Finalize against a frozen workspace revision. Validate reachability, pinned dependencies, and required commit-time checks. New bytes and native metadata MUST be durable and readable under the target capability profile before publishing a ref to them.
4. In a repository transaction, recheck authorization and policy, compare the expected head and generation, then persist the commit or verify its durable record, update the ref, and record the outcome, audit record, and event. Alternatively, save a private candidate without updating a ref. Protected targets may require the merge flow for publication.
5. Use an idempotency key scoped to the caller, repository, and operation. The same key and canonical request return the stored outcome, subject to current authorization to receive it. Reuse with changed input MUST fail. A stale head or generation MUST return a conflict without advancing the head. Retry deadlines and idempotency retention MUST be discoverable.

Workspaces MUST distinguish open, frozen, committed, aborted, and expired states. A failed precondition preserves staged work until it expires or is explicitly discarded. If the response is lost after publication, retrying the original operation MUST resolve to the same outcome. If a process fails before publication, no branch points to incomplete data. Staged resources abandoned by a failure are subject to lease-aware cleanup.

<a id="refs"></a>
## 3. References, history, and restoration

- **Create a branch.** Point it at an authorized retained commit and create a new ref identity. Copying underlying data is unnecessary for unchanged entries.
- **Create or delete a tag.** Bind a new tag identity to one retained commit. In-place retargeting is forbidden. Deletion and reuse of a name require their applicable permissions and policies, and a reused name gets a new identity. Protected tags can prohibit deletion or require approvals.
- **Protect refs.** Apply policy to creates, updates, deletes, and resets by ref type and name, regardless of entry point. Default-branch deletion requires an authorized reassignment first. A read pin retains its selected commit across subsequent ref moves or deletion.
- **Resolve and inspect history.** Support commit IDs, branch and tag identities or names, parent navigation, and branch state as of a time within available history. Time resolution uses ordered ref updates and their committed timestamps. Distinguish an unknown revision from a known revision whose content has expired when the caller may learn that information.
- **Restore.** Create a new commit whose resulting manifest matches a retained revision, preserving branch history and applying current publication policy. **Revert** applies the inverse of a specified change to the current head and can produce conflicts. Reverting a merge requires selecting the parent used to compute the inverse.
- **Reset.** Move a branch to a selected commit under explicit reset permissions, policy, and expected-head checks. Record the previous and new heads in audit and emit a reset event. A reset changes ref history while preserving any remaining retention roots.

<a id="merge"></a>
## 4. Diff and merge

Diffs MUST identify compared commits and report additions, edits, and deletions. Path or asset moves MUST be reported as moves only when identity proves them. Where the adapter supports it, include schema and partition changes, key-level changes, or domain entity changes. Approximation, sampling, policy redaction, and unsupported comparisons MUST be visible in the result. A changed file set can be reported as logically equivalent only when the adapter verifies that claim. Large comparisons SHOULD be resumable jobs with paginated, access-filtered results.

Merge planning MUST record source, expected target, merge base, strategy, strategy version, and a stable identity for the candidate result. A three-way merge compares each side with an agreed common ancestor. Unrelated histories or ambiguous bases that the strategy cannot resolve MUST produce an explicit outcome. Raw object merge can accept disjoint changes and identical content and MUST flag conflicting edits and delete-vs-edit. Table merge MAY combine compatible appends. A keyed merge MUST validate key uniqueness, compare changes by stable key, and enforce relevant schema and data constraints before proposing a result.

Unsupported semantics, ambiguous keys, incompatible schemas, and conflicting edits MUST require an explicit resolution or reject the operation. A resolution MAY choose an input version or supply a verified replacement according to policy. Resolution produces a new candidate. Publish MUST compare the expected target head and, when policy binds to the source branch tip, the expected source head. Publication uses the commit transaction in [section 2](#commit). Repository policies control fast-forward and merge-commit strategies.

<a id="review"></a>
## 5. Review, contracts, and checks

Protected publication MUST verify approval and checks for the exact source revision, target identity and generation, candidate identity, and policy and check definitions. For required checks, pending, failed, expired, or mismatched evidence blocks publication. Any change affecting those inputs requires applicable checks and approvals to be evaluated again before the ref can advance. Check results MUST retain the tested revision and a reference to evidence. Logs and previews MUST respect data authorization and redact restricted content.

The target forge workflow uses a manifest change in GitHub, GitLab, or Gitea to identify a gud review and exact revisions. The forge integration authenticates delivery and confirms current forge state through its API before recording review evidence. Duplicate or out-of-order deliveries MUST be safe. A forge merge or approval can trigger gud publication, which applies current gud policy and expected-head checks. Forge and gud state MUST be reconciled and displayed separately as pending, published, or blocked with a reason. The integration MUST verify each provider's available review and required-check features when configured. [GitHub status checks](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/troubleshooting-required-status-checks), [GitLab external status checks](https://docs.gitlab.com/user/project/merge_requests/status_checks/), [Gitea branch protection](https://docs.gitea.com/usage/access-control/protected-branches/)

Targets include compatible schema evolution, uniqueness and key constraints, freshness, quality thresholds, and sensitive-content checks. Each required check MUST have an explicit timeout and retry policy. A failed or unreachable required checker blocks publication until it succeeds for the current candidate or an authorized, audited override allowed by policy is applied.

<a id="interfaces"></a>
## 6. Client and protocol interfaces

| Surface | Contract |
| --- | --- |
| CLI | `git-gud` MUST support the Git extension entry point `git gud` and standalone use. Core operations include repo setup, clone or link, status, stage, commit, log, show, diff, branch, tag, checkout, fetch, push, pull, merge, and restore. Automation receives documented machine output and exit codes. Checkouts MAY materialize selected paths or assets with exact-version metadata. Missing offline content MUST be reported as unavailable. Offline work may be staged locally and MUST pass server policy and head checks before publishing remotely. |
| Local mount service | Read-only mounts can pin a revision or explicitly track a ref. Writable mounts stage in one workspace. File close and `fsync` report their declared local or remote staging durability. They do not publish a repository commit. Open handles keep their selected revision while its pin and access are valid. If the pin cannot be renewed, reads through that handle fail explicitly. The compatibility profile MUST define cached and offline reads, rename, locking, links, and unsupported behaviors. |
| CSI | Read-only volumes default to a pinned revision. Writable volumes bind to a declared workspace and supported access mode. The driver MUST enforce scope at publish time and after credential rotation or a node remount. Node restart MAY recover staged data according to declared durability. The CSI contract MUST document attributes, node and controller responsibilities, and behavior on credential expiry and workspace loss. [CSI specification](https://github.com/container-storage-interface/spec/blob/master/spec.md) |
| HTTP API and SDKs | Expose versioned OpenAPI operations for repository and ref management, staging and uploads, commit, diff and merge jobs, review, pinned reads, search, lifecycle commands, and events. Mutations MUST declare idempotency and expected-head requirements. Responses include stable error codes and request IDs. Pagination tokens bind to the original query and its consistency boundary. Async jobs expose status, cancellation where safe, and the terminal outcome. SDKs MUST preserve these semantics, with target bindings for Python, Rust, Go, and TypeScript. |
| S3 gateway | Expose documented virtual bucket or key mappings for repository and revision reads and explicit workspace writes. Support the declared SigV4, `ListObjectsV2`, `HeadObject`, `GetObject`, range reads, `PutObject`, `DeleteObject`, and multipart subset. Listing continuations MUST pin the same revision for object listings. An S3 workspace write cannot advance a branch. An unsupported operation MUST return a compatible error without mutation. Data access still follows gud authorization. |

The API MUST distinguish invalid input, authentication failure, authorization failure, hidden or missing resources, expired revisions, stale expected heads, idempotency mismatch, unsupported capabilities, and transient dependency failure. Information about hidden resources follows the authorization policy. An operation that times out after possible acceptance MUST provide a way to resolve the outcome by idempotency key or durable operation identifier.

<a id="adapters"></a>
## 7. Storage, asset adapters, and portability

Storage adapters MUST declare supported capabilities for immutable ingest, integrity validation, ranged reads, multipart transfers, credential delegation, conditional operations, and deletion. The core MUST use a storage implementation that satisfies the advertised repository profile, using immutable addresses and verification when available. An object ETag is a storage validator. A content digest with a declared algorithm is the integrity proof. Deduplication MUST respect tenant and encryption boundaries, and storage or deduplication responses MUST avoid revealing another tenant's content.

An asset adapter declares exact-revision reads and dependency retention, and optionally workspace writes, logical diff, merge, export, and row or column enforcement. To claim managed write support, it MUST be able to stage an isolated native version, verify its immutable reference, and make that reference available through gud publication. To claim semantic merge support, it MUST define conflict rules and verify the resulting version. If the source cannot pin or retain a version, import MUST materialize a verified copy or reject the request. Capability discovery MUST tell clients what each registered asset can do.

| Integration | Target role and supported semantics |
| --- | --- |
| Local filesystem, AWS S3, Cloudflare R2, Google Cloud Storage, Azure Blob | Payload drivers. Expose storage-specific limitations through profiles. The local driver uses managed paths under an explicit storage root. |
| Apache Iceberg | Managed Parquet tables with an exact metadata and snapshot reference and a gud-aware REST catalog. Catalog writes participate in a workspace. A read session pins the gud revision before resolving tables. Validate engine support for the catalog operations used. [Iceberg REST protocol](https://iceberg.apache.org/docs/latest/rest-protocol/) |
| Delta Lake | Managed Parquet tables identified by a log version and its dependency closure. Clients capable of exact-version reads get a pinned view. Workspace isolation, log retention, and divergence handling are part of the managed write profile. [Delta time travel](https://docs.delta.io/delta-batch/) |
| Dolt | Pin native database commits and support the declared SQL diff and merge profile. Treat vector or graph data as typed representations only where the adapter can demonstrate exact-version and conflict behavior. [Dolt conflict model](https://www.dolthub.com/docs/concepts/dolt/git/conflicts/) |
| LadybugDB and SQLite | Pin consistent immutable database exports or snapshots. Expose entity or row-level diffs and optional merge only with proven identity and conflict rules. |
| LanceDB | Pin Lance table revisions and expose table and vector data capabilities according to the connector profile. Validate workspace writes and retention against the underlying Lance implementation. [Lance tags and branches](https://lance.org/guide/tags_and_branches/) |
| Hugging Face Datasets and MLflow | Pin Hub dataset revisions and MLflow run or model artifacts with integrity and retention guarantees. A mutable model alias or dataset branch must be resolved to a fixed version at import. Materialize assets when the external service cannot honor gud retention. [Hub repositories](https://huggingface.co/docs/hub/en/repositories), [MLflow Model Registry](https://mlflow.org/docs/latest/ml/model-registry) |

Managed lakehouse payloads use Parquet. Opaque artifacts and native database formats retain their original representation where required. A portable export MUST list normalized asset identities, exact revisions, integrity information, and dependencies. An authorized importer can reconstruct the selected data or receive a capability or integrity error before publication. Exported copies are governed by the destination after delivery.

<a id="catalogs"></a>
## 8. Catalogs and metadata search

Integrate with AWS Glue Data Catalog, Unity Catalog, OpenMetadata, and Cloudflare Basin Catalog through versioned connectors. Each connector MUST declare whether it discovers or imports assets, publishes derived metadata, or provides native table access. Any external catalog used as an ingest source MUST pin or materialize the source revisions under the adapter contract. Publishing derived metadata is asynchronous, with visible status and reconciliation. An external catalog MUST NOT become an independent writer of the same gud ref.

Search authorized repositories, assets, schemas, tags, provenance, and user metadata. Search MUST apply current access policy to results, counts, facets, previews, and suggestions. Search SHOULD expose an index watermark per scope and clarify whether a query is restricted to a branch, a commit, or available history. If indexing lags, pinned catalog reads remain authoritative.

<a id="events"></a>
## 9. Hooks, events, audit, and lineage

Pre-publication Lua hooks and external check steps act on immutable candidates. The hook runtime MUST bound time, memory, and permissions. External calls, credential grants, and failure policy are explicit. Post-publication delivery MUST use durable events with at-least-once delivery and stable event IDs, repository sequence, replay cursors, retry policy, and a failed-delivery recovery path. Support signed webhooks and event or check integrations for Dagster, Mage AI, and Airflow. Consumers MUST be able to deduplicate and detect ordering gaps. Post-publication delivery failures leave the committed revision available and expose a delivery error.

Record authoritative ref, policy, permission, credential, backup, failover, and purge changes in an append-only audit stream with principal, action, target, timestamp, request or event ID, and outcome. Configured read-audit policy covers protected access, including use of delegated access where the deployed surface can observe it. Provenance MUST distinguish verified execution identity from user-supplied metadata and SHOULD record input revisions, output revisions, code revision, run ID, and source. Audit and lineage must avoid storing secrets or protected row values. [OpenLineage object model](https://github.com/OpenLineage/OpenLineage/blob/main/website/docs/spec/object-model.md)

<a id="security"></a>
## 10. Identity and authorization

Support OAuth 2.0 and OIDC SSO, JWT validation against configured issuers and audiences, workload identities, revocable scoped API keys, STS-style temporary credentials, and short-lived presigned URLs. Credential issuance MUST check authorization, and delegated credentials MUST be limited to the approved operation, revision or workspace, data scope, and expiry. Revocation and policy change MUST take effect immediately for gud-mediated requests. The delegation profile MUST document the bounded exposure window for already-issued URLs or offline credentials and provide an enforced path for workloads requiring immediate revocation. [Cloudflare R2 presigned URLs](https://developers.cloudflare.com/r2/api/s3/presigned-urls/)

RBAC and ReBAC rules combine tenant isolation, roles, resource relations, action, and context. Policy MUST cover repositories, refs, objects or paths, and assets across API, CLI, S3, mounts, CSI, catalog, search, and jobs. Historical reads use current policy. A job MUST repeat authorization before delivering artifacts or performing a deferred protected side effect. Resolve row and column restrictions through an approved enforcing query endpoint or a filtered export. Affected principals MUST be denied raw files, cached bytes, and previews that would expose restricted rows or columns. Cache isolation MUST track revision and appropriate security scope. Encryption, key ownership, and credential rotation are deployment capabilities with documented boundaries.

<a id="lifecycle"></a>
## 11. Lifecycle, backup, and mirroring

- **Retention and GC.** Protect active branch heads, tags, retained history, legal holds, read and write leases, and any declared recovery or replication holds. Record the policy and reachability epoch for each GC plan. Revalidate current protection before deletion and prevent concurrent reference creation to an object being removed. Dry runs report candidates and causes. A retained revision MUST keep its entire readable dependency closure, including native metadata. Coordinate automatic maintenance of Iceberg and Delta data with gud's retention policy. [Basin Catalog table maintenance](https://developers.cloudflare.com/basin-catalog/table-maintenance/), [Delta VACUUM](https://docs.delta.io/delta-utility/)
- **Purge.** An authorized erasure workflow identifies affected revisions, derivative artifacts within supported scope, and external copies. Conflicts with holds MUST block destructive automation and be visible to operators. Where purge is permitted, suppress access to affected historical content, complete eligible physical deletion, and report coverage and unresolved copies. Audit evidence survives under its own policy.
- **Backup and restore.** A checkpoint identifies an ordered repository position and all data, refs, policy, audit coverage, and key dependencies needed to restore it. Verify completeness and digests before serving the restored heads. Restore into an isolated namespace first. Report the latest recoverable point and any policy, key, or data gap. Operators can test recovery without changing the live branch heads.
- **Mirroring.** Replicate payloads, metadata, dependencies, and ordered ref events through a resumable stream. A destination applies a ref update only after it verifies that revision is complete and that the expected mirror position matches. Publish the last verified position and lag. Async mirrors may be behind the source. Failover requires fencing the previous writer before granting a new epoch. A divergent or uncertain source MUST halt unsafe automatic publication and require explicit reconciliation.

<a id="operating-contract"></a>
## 12. Operating contract

The supported native and Cloudflare-native deployments MUST pass the same repository conformance suite. Each advertised adapter and client profile MUST publish compatibility, supported limits, and validation results. Provide quota and throttling behavior, per-repository metrics, trace correlation, health and admission checks, migration and version rollback policies, and operator-controlled repair. Report commit latency, conflict rate, indexing and mirror lag, queued work, and retained storage without including private data in telemetry.

Before release, define and measure latency and throughput against named manifest sizes, transfer rates, and concurrency profiles. Define recovery point and time objectives per deployment and mirror profile and exercise restore, forced dependency failure, and writer fencing. Exact production thresholds, wire schemas, and supported engine version ranges are design validation work tracked in [open decisions](decisions.md#open-decisions).
