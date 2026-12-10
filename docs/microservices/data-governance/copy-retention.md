# Copy, retention and residency register

[Index](index.md) · [Flows](data-flows.md). Custodians, durations and actions are proposed; holds override deletion. Source revocation cannot recall recipient copies. Verify provider-side deletion separately from empty local logs.

| Copy and custodian | Deletion trigger and hold | Recovery, independent readback and uncertainty |
| --- | --- | --- |
| Client cache, mount/CSI overlay / client or node operator | Session or workspace retirement; preserve holds. | Wipe and verify reachable hosts; offline copies remain uncertain. Restricted-column principals cannot cache raw object. |
| Workspace, staging and multipart / authority and adapter | Expired lease, aborted work or failed candidate after hold/fence checks. | Abort uploads and reconcile orphan bytes; list and readback where supported; physical disposal unverified. |
| Immutable manifests and bytes / authority and store custodian | Fenced GC after references, pins, leases, retention and holds clear. | Verify digest/closure for recovery; tombstones prevent resurrection; reconcile delete-before-ack. |
| Native sources and materializations / external source owner and adapter | Contractual retention until pin expires; external holds apply. | Verify source retention or materialize; external deletion and recovery are outside gud control. |
| Directory, policy, receipts, audit, lineage / respective authority | Policy-governed retirement, minimization and hold. | Restore consistent checkpoint/position; audit is distinct from diagnostic logs. Retention and erasure semantics open. |
| Hook/check evidence and forge records / executor, authority and forge | Evidence policy and external retention; preserve holds. | Re-fetch against candidate/generation/policy; external deletion and trust remain open. |
| Outbox, optional transport, dead letters, checkpoints / authority and consumer | Replay window and consumer completion; preserve held and lagging data. | Detect gaps and retention loss; rebuild or escalate. Broker retention and acknowledgement unknown. |
| Search index, delivery and recipient / projection and recipient | Rebuild or recipient retention policy. | Reauthorize results and aggregates; external delivery cannot be recalled. |
| Filtered outputs and exports / executor and recipient | Expiry or recipient agreement. | Classified copies; record custody and deletion evidence where available; recipient controls external copies. |
| Backup, mirrors and PITR / recovery operator and provider | Backup lifecycle after holds. | Isolated closure verification and fencing; provider recovery/deletion guarantee unqualified. |
| Secrets, credentials, signed URLs / issuer and custodian | Expiry, rotation, revocation and teardown. | Independently test denial and separate existence readback; signed bearer URL may remain valid until expiry. |
| IaC state/history, CI artifacts and fixtures / operator and CI custodian | Stage retirement and retention policy; preserve required evidence. | Secure and reconcile state and version history; verify deletion; secret material may persist in historical copies. |
| Logs, traces and provider telemetry / app and provider | Redaction and diagnostic retention, separate from audit. | Test redaction; provider location, retention and disposal are unqualified. [Workers Logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/). |

Storage, execution, telemetry, egress and third-party custody each require separate residency evidence. [R2 hints](https://developers.cloudflare.com/r2/reference/data-location/) are best effort; [DO jurisdiction](https://developers.cloudflare.com/durable-objects/reference/data-location/) is limited to DO execution and storage, and DO identifiers may be logged elsewhere. Sources viewed 2026-12-09.
