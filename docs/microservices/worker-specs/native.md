# Native clients and host companions · conditional

[Bundle](index.md) · [Flows](flows.html) · [Seam inventory](../../service-seams/production/index.md)

## Entry, caller and bindings

CLI/SDK, mount daemon, CSI controller/node and native service call versioned API or host ports. Local process, filesystem and Kubernetes deployment are not Cloudflare Workers.

## Ownership, fields and commit boundary

Client owns caches and unsubmitted local state; authority remains owner of refs and policy. Native database must provide repository-wide transaction via row locks or serializable retry; native adapters retain or materialize exact asset versions.

## Failure, retry and operation

Every read/list/scan pins and reauthorizes; credential rotation and mount/CSI failure semantics need qualification. Healthy local process progress; Ready needs credentials, API and required dependencies. Cross-runtime, two-table and provider wire conformance are separate gates.

## Contracts and grants

[int-command](contracts.md#int-command), [int-pin](contracts.md#int-pin), [int-stage](contracts.md#int-stage). Every runtime grant is limited to the named operation and resource; exact principal, issuer, policy schema and grant scope are open.

## Operating and lifecycle contract

Healthy and Ready are proposed signals, not observed behavior. Emit trace ID, principal reference, repository ID, operation/job ID, latency, denial and failure reason without secrets or payloads; thresholds and retention are open. On dependency failure reject or pause new protected work, preserve durable progress, and resume only after credentials and dependencies are validated. Operator owns staged-resource cleanup and must inventory before, monitor during and independently read back after execution; see [bootstrap and teardown](index.md#operator-controlled-lifecycle). Credentials, least-privilege scopes, TTLs, rate limits, quotas and maximum payloads remain open. No Support-dependent path is assumed.
