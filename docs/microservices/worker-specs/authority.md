# Repository authority · svc-authority

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

API and scoped internal callbacks address one repository authority; first profile uses SQLite Durable Object; native equivalent uses a transactional database.

## Ownership, fields and commit boundary

Own frozen candidate, workspace, policy/evidence, head/generation, writer epoch, immutable commit registration, receipt, audit and ordered outbox. Each applicable output commit authoritatively records input commit IDs, code revision and pipeline run identity in the same publication transaction; provenance validity and optionality by operation remain to be specified. One transaction compares expected head/generation, current policy and evidence, key/fingerprint and epoch; atomically commits ref, receipt, audit and outbox. D1 alternative only if a failed zero-row CAS aborts all effects.

## Failure, retry and operation

Same key/fingerprint replays receipt; changed body conflicts; stale head, revoked policy, missing evidence or stale epoch reject without effects. Revert creates a new commit, protected reset is a different mutation, disaster restore is isolated recovery. Healthy transaction/sequence progress; Ready requires compatible schema and valid epoch.

## Contracts and grants

[int-command](contracts.md#int-command), [int-evidence](contracts.md#int-evidence), [int-event](contracts.md#int-event), [int-recovery](contracts.md#int-recovery). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
