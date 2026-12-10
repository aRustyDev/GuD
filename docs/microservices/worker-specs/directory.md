# Tenant directory · svc-directory

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

Tenant administrator calls API; API routes reservation, initialize, activate and rename commands to independent directory owner. Runtime placement and binding are open.

## Ownership, fields and commit boundary

Own namespace reservation, stable repo ID, mapping and saga status. Reserve name and ID, invoke idempotent repository initialization, then activate or reconcile. Rename reserves and activates new mapping before retiring old. No cross-object transaction.

## Failure, retry and operation

Replay by reservation identity, expose partial state and reconcile or compensate after failed initialization; name conflicts and lease expiry deny. Healthy indicates reconciliation progress; Ready requires directory state and initialization path. Compensation, leases, principal and admin recovery remain unqualified.

## Contracts and grants

[int-tenant](contracts.md#int-tenant). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
