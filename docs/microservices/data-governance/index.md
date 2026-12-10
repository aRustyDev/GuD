# GUD data governance

**Proposed; no hosted operation or qualification performed.** Analysis baseline `6f978c5ce3b9530123d6e893546df2d2014683c7`; [Worker specifications](../worker-specs/index.md), [contracts](../worker-specs/contracts.md), [requirements](../../design/features.md), [BDD](../../design/bdd/index.md), [draft provenance](../../design/provenance.json). The Phase 4 seam-index summary was author-confirmed, checkpointed at `9788b71a267aee908d92e067bf62c5f7a3acabb3`, and independently reviewed with a pass. Phase 5 analysis remains based on the previously accepted `6f978c5ce3b9530123d6e893546df2d2014683c7`; no standalone Phase 5 independent review is recorded; final corpus review remains pending.

[Data flows](data-flows.md) · [Copy and retention](copy-retention.md) · [Permissions](permissions.md) · [Bootstrap and cleanup](bootstrap.md)

Synthetic fixture: tenant T, repository R, workspace W, two non-sensitive objects A and B identified by independent digests, immutable manifest M1, candidate C1, head generation G1, policy P1 and writer epoch E1. Tenant/repository, command key plus fingerprint, job attempt, upload, lease, event plus sequence, checkpoint and epoch have distinct ownership and replay/expiry semantics. Schema and TTL are open. Production payloads, credentials, audit, identity and lineage may be sensitive. Claims are not authoritative execution lineage: a qualified executor attests inputs, code, run and output; the authority validates and commits applicable lineage. Attestation schema and trust remain open.

Assess storage, execution, telemetry, egress and third-party custody separately. [R2 location hints](https://developers.cloudflare.com/r2/reference/data-location/) are best effort; [DO jurisdictions](https://developers.cloudflare.com/durable-objects/reference/data-location/) do not prove Worker or telemetry residency. Sources viewed 2026-12-09; account-specific configuration remains unverified.

The [runtime comparison](../runtime-analysis/index.md) carries these governance controls into proposed experiments.
