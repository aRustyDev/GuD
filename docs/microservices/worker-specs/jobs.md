# Jobs and integrations · svc-jobs, conditional

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

API or authorized event requests diff, merge, check, forge, import or export work. Runtime/bindings and job transport are open; Queue/Workflow are optional and not authority.

## Ownership, fields and commit boundary

Own attempt/progress and evidence only. Scoped callback supplies exact candidate, base, generation, current policy version, job ID and source position. Re-fetch authoritative forge/check state; authority reauthorizes and detects ABA before publication.

## Failure, retry and operation

Retry with distinct job attempt identity and idempotent effect; external outage pauses dependent publication; stale evidence rejected. Healthy heartbeat continues while polling is paused; Ready requires scoped credentials and dependencies. Termination/compensation and limits remain open.

## Contracts and grants

[int-evidence](contracts.md#int-evidence), [int-stage](contracts.md#int-stage), [int-delegation](contracts.md#int-delegation). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
