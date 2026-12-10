# API and facades · svc-api

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

Worker HTTPS ingress from authenticated CLI/SDK and authorized clients; co-released R2 adapter. S3 SigV4 and Iceberg catalog are gated facades, not established compatibility. Route protected commands and reads through authority; authorize each read, list and scan.

## Ownership, fields and commit boundary

Ephemeral request state only; authority owns pins, policies and refs. Binding: directory for tenant routing, repository authority for commands/pins, scoped adapter for bytes; exact binding names and issuer unknown. Fields include principal, tenant, repo, revision or expected head, operation key/fingerprint and trace ID.

## Failure, retry and operation

Deny unauthorized or expired pins; do not follow current head silently. An issued presigned bearer grant survives until expiry; mediate when revocation or audit needs exceed that window. If a principal is prohibited from any row or column in an object, deny raw-file access, raw caches, leaking previews and direct credentials for that object; use a separately qualified filtering endpoint or defer the operation. Qualified output must exclude every prohibited row and column and is a new governed copy. TTL and ordinary mediation without verified filtering cannot enforce these restrictions. Same command retry passes key/fingerprint to authority; transport error is not commit proof. Healthy serves traced requests; Ready requires identity, authority and required storage.

## Contracts and grants

[int-command](contracts.md#int-command), [int-pin](contracts.md#int-pin), [int-stage](contracts.md#int-stage), [int-delegation](contracts.md#int-delegation). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
