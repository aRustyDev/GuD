# Projection, search and delivery · svc-projection, conditional

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

Relay consumes authority outbox; search clients and webhook targets are downstream. Broker and binding are open; Queue is an optional wakeup only.

## Ownership, fields and commit boundary

Authority owns canonical sequence/event; consumer owns derived index, delivery state and checkpoint. Lineage search and graph views are derived projections; authoritative input commit IDs, code revision and pipeline run belong to the output commit recorded by the repository authority. Deduplicate event IDs and reconcile ambiguous external effects; detect gap and retention loss and rebuild or escalate. Reauthorize search results, counts, facets and snippets.

## Failure, retry and operation

Acknowledge only after successful derived write; retry duplicate or unavailable target safely. Healthy heartbeat continues while idle or paused; Ready polls only with credentials and targets reachable. Event retention, acknowledgement principal and external idempotency are unqualified.

## Contracts and grants

[int-event](contracts.md#int-event), [int-pin](contracts.md#int-pin). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
