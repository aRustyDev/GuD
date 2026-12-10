> **Captured draft: unverified proposal, not runtime evidence.** See [provenance](provenance.json) and the [seam inventory](../service-seams/production/index.md).

# Product requirements for gud

**Status** Proposed · **Product horizon** Ideal target

## Problem

Data changes spread across tables, files, and model artifacts. Teams can struggle to answer which versions went into a pipeline run, review the effect of a change across multiple assets, and recover a known-good state without coordinating several services. A training run, dashboard refresh, or incident investigation needs a stable revision it can open again.

## Users

| User | Job to be done |
| --- | --- |
| Data engineer | Stage ingestion or backfill results in isolation, validate them, and publish related outputs together. |
| ML engineer or researcher | Reproduce a training run using exact inputs, compare dataset versions, and share tagged releases. |
| Reviewer or data owner | Inspect semantic changes, enforce contracts, and approve only the candidate that was checked. |
| Data consumer | Open a branch or pinned revision through a familiar engine, SDK, S3 client, or mounted volume. |
| Platform or governance operator | Enforce access and retention across clients, investigate changes, and recover or mirror repository state. |

## Product goals

- Make a data change reviewable. A reviewer can inspect changed assets, schema and partition changes, policy results, and row-level changes where an adapter can compute them. [Diff and merge features](features.md#diff-and-merge)
- Make publication atomic at repository scope. Related updates become visible together to consumers that pin a gud revision. [Repository features](features.md#repository-and-versioning)
- Make releases reproducible. A commit or protected tag resolves to exact retained versions with provenance and declared backend guarantees. [Lifecycle features](features.md#lifecycle-and-operations)
- Fit existing workflows. People use `git gud` and native forge review. Pipelines and consumers use SDKs, catalogs, query engines, S3, mounts, or CSI according to the guarantees of each surface. [Client features](features.md#clients-and-access)
- Make deployment and data ownership portable. A Cloudflare-native deployment supports the same repository behavior as the native service. Raw object stores, data engines, and catalog integrations have explicit contracts. [Integration features](features.md#storage-and-integrations)

## End-to-end workflows

1. **Publish a backfill.** A data engineer branches from `main`, opens a workspace, writes revised events and aggregates, and commits both. The reviewer sees affected partitions and contract results in a forge PR. A successful publication advances `main` once. A downstream job pins that revision and reads the new events and aggregates together.
2. **Release a training dataset.** A researcher assembles pinned lakehouse tables and model artifacts, records pipeline lineage, and creates a protected release tag. A colleague opens the same release through a compatible client, with access limited to assets they are entitled to read.
3. **Recover from a bad publication.** An operator identifies the last good revision through history and audit, previews the rollback, and publishes a new restore commit. If the primary deployment is unavailable, the operator restores a consistent backup or promotes a verified mirror after fencing the previous primary.
4. **Adopt existing data.** A team imports a table snapshot or an immutable inventory of files. It can copy mutable sources into managed storage, inspect what guarantees each adapter supports, and switch consumers to pinned revisions as their tools become ready.

## Product boundaries

- gud manages version identities, access, review, and publication. Query engines perform general-purpose SQL and orchestration systems execute DAGs.
- Repository scope is the transaction boundary. Applications that release several repositories coordinate their publish steps and receive per-repository results.
- gud provides typed adapter capabilities. A backend that can pin and read revisions can participate in a repository even when it cannot compute a semantic diff or merge those revisions.
- Raw Parquet and object clients receive whole files. Row and column policies are enforced through approved query endpoints or through filtered materializations.

## Success criteria

| Outcome | How to establish it |
| --- | --- |
| Consistent publication | Under concurrent reads and a retried write, a two-table publication yields one visible head transition and each pinned reader sees a complete revision. |
| Effective review | A moved target head, changed policy, or changed candidate prevents old checks from authorizing publication. A reviewer can identify what must be rerun. |
| Reproducibility | A protected release resolves to the same retained content across authorized clients and can be reconstructed from a verified backup. |
| Policy parity | The same principal is denied access to the same restricted data across the direct and indirect access paths that expose it. |
| Portability | The same repository conformance scenarios pass on the native and Cloudflare-native deployments. Each published adapter profile has a compatibility suite. |
| Recoverability | Operators can prove a restored or mirrored head is complete, report any recovery gap, and exercise the documented failover process. |

Quantitative scale, latency, recovery, and cost targets depend on deployment profiles and representative workloads. [Proposed operating targets](spec.md#operating-contract), [Open design questions](decisions.md#open-decisions)

## Product references

- lakeFS provides an object-storage reference for zero-copy branches, commits, protected merges, and rollback. Nessie and Bauplan provide Iceberg references for catalog-level history and publishing related table changes together. [lakeFS versioning](https://docs.lakefs.io/guides/version-data/), [Nessie transactions](https://projectnessie.org/guides/transactions/), [Bauplan Git for Data](https://docs.bauplanlabs.com/concepts/git-for-data)
- DVC and Oxen provide references for local data workflows and repository collaboration. Oxen and Dolt illustrate how tabular diffs and merge conflicts can be expressed in terms of the underlying records. [DVC user guide](https://doc.dvc.org/user-guide), [Oxen dataset diffs](https://docs.oxen.ai/concepts/diffs), [Dolt conflicts](https://www.dolthub.com/docs/concepts/dolt/git/conflicts/)
