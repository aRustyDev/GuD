# Lifecycle, GC and recovery · svc-recovery, conditional

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

Authorized operator schedules scoped GC, checkpoint, restore or mirror jobs; authority owns fencing decisions. Recovery credentials are distinct from normal writers; exact bindings are open.

## Ownership, fields and commit boundary

Authority serializes GC eligibility/tombstone against pins, leases and holds. GC cannot resurrect keys across deletion; reconcile delete-before-ack. Restore into isolation and verify content closure, policies, receipts, audit/event position, schema and credentials. For ordinary mirror advancement, retain the prior verified serving revision and report lag while an event precedes its bytes; verify the complete closure, then advance events in order before serving the new revision. Fence or partition old writer before allocating new epoch.

## Failure, retry and operation

Uncertain fence pauses writes while verified authorized reads remain possible. Missing content or divergence alerts and blocks exposure. Healthy checkpoint/lag/heartbeat observable; Ready requires verified closure and fence for writes. Retention, RPO/RTO, deletion receipt and native fence remain open.

## Contracts and grants

[int-gc](contracts.md#int-gc), [int-recovery](contracts.md#int-recovery), [int-event](contracts.md#int-event). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
