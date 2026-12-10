> **Captured draft: unverified proposal, not runtime evidence.** See [provenance](provenance.json) and the [seam inventory](../service-seams/production/index.md).

# gud target design

**Status** Proposed · **Scope** Ideal product target

gud applies version control to repositories of data. A commit identifies a consistent set of objects, tables, and other registered assets. Teams stage changes on a branch, inspect the proposed result, publish it through policy, and give downstream consumers an immutable revision to read.

| Document | Contents |
| --- | --- |
| [Product requirements](prd.md) | Users, workflows, product goals, and success criteria |
| [Feature inventory](features.md) | Target capabilities, integration roles, and coverage by feature ID |
| [Behavioral specification](spec.md) | Data model, operation semantics, transaction boundaries, compatibility, and failure behavior |
| [Architecture](../microservices/architecture/greenfield/index.md) | Component responsibilities, state ownership, deployment, and recovery paths |
| [Behavior-driven specifications](bdd/index.md) | Gherkin acceptance scenarios for the target behaviors |
| [Design decisions](decisions.md) | Proposed choices, alternatives, and implementation questions |

The PRD defines the outcome. The behavioral specification defines the proposed contract. The feature inventory links each target capability to that contract and to acceptance scenarios. Architecture and design decisions describe how to achieve it. The Gherkin specifies observable outcomes for a future test harness.

The defining transaction is atomic publication within one gud repository. Cross-system updates, asynchronous mirrors, and export jobs have their own completion states. Adapter capabilities determine which native reads, writes, diffs, and merges a given asset supports.
