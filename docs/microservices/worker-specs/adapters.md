# Payload and asset adapters · embedded API / conditional jobs

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

Worker API or authorized jobs invoke private adapter port; first profile uses private R2, native profile uses local/S3 compatible adapters where separately qualified.

## Ownership, fields and commit boundary

Write only scoped staging and immutable bytes. Record upload ID, lease, object identity, length, digest and manifest closure; independently verify after immutable create or multipart completion. Native asset versions must be retained or materialized before publication. ETag alone is insufficient.

## Failure, retry and operation

A failed or incomplete upload remains unpublished; reconcile abandoned staging after lease/fence checks. Missing committed content is an incident. Healthy transfer and integrity checks progress; Ready requires scoped credential and store access. No cross-store transaction is claimed.

## Contracts and grants

[int-stage](contracts.md#int-stage), [int-pin](contracts.md#int-pin), [int-gc](contracts.md#int-gc). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
