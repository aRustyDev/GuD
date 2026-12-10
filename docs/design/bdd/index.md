> **Captured draft: unverified proposal, not runtime evidence.** See [provenance](../provenance.json) and the [seam inventory](../../service-seams/production/index.md).

# Behavior-driven specifications

The feature files use Gherkin to describe the ideal target from a user's or operator's perspective. Tags map scenarios to IDs in the [feature inventory](../features.md). The [behavioral specification](../spec.md) defines the full contract for each feature. These files are design acceptance scenarios for a future step harness.

| Feature file | Coverage |
| --- | --- |
| [Repository and publication](repository.feature) | GUD-01 through GUD-05 |
| [Review and merge](review.feature) | GUD-06 through GUD-09 |
| [Clients and protocols](clients.feature) | GUD-10 through GUD-14 |
| [Data and integrations](integrations.feature) | GUD-15 through GUD-19, GUD-22, GUD-28 |
| [Identity and access](security.feature) | GUD-20 through GUD-22 |
| [Lifecycle and operations](operations.feature) | GUD-23 through GUD-27 |

Run the core repository scenarios against both the native and Cloudflare-native deployments. Use deterministic fault injection for timeouts, lost responses, delivery ordering, and recovery. Run surface and adapter scenarios against each advertised compatibility profile. For scenarios spanning two tables or stores, use an independent reader to observe the published result while the writer is active. [Gherkin reference](https://cucumber.io/docs/gherkin/reference/)
