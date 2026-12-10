Feature: Keep published revisions durable and recoverable

  @GUD-23 @GUD-04
  Scenario: A release tag and a read lease protect content from collection
    Given an object was replaced on "main"
    And its older bytes remain reachable through a release tag and an active read lease
    When the operator runs a garbage collection dry run and an eligible collection
    Then the tag and lease are reported as protection roots
    And the older bytes remain readable through the release tag

  @GUD-23
  Scenario: Collection rechecks protection that became active after planning
    Given a dry run listed an unprotected object as eligible for deletion
    And the object becomes protected by a valid hold before deletion begins
    When the garbage collector runs the plan
    Then the collector skips the object
    And it reports the active hold as the reason

  @GUD-23 @GUD-22
  Scenario: An erasure request conflicting with a legal hold is surfaced
    Given an authorized operator requests erasure of content under a legal hold
    When gud evaluates the request
    Then gud blocks destructive automation for that content
    And records the policy conflict in audit

  @GUD-24
  Scenario: A verified backup restores an isolated consistent revision
    Given a checkpoint includes repository refs, retained manifests, policy, and required data
    When an operator restores the checkpoint into an isolated namespace and verifies it
    Then restored refs resolve to the checkpoint's verified contents and policy
    And the restore reports the checkpoint position and recovery gap
    And the live source heads remain unchanged

  @GUD-24
  Scenario: An incomplete backup cannot serve restored refs
    Given a checkpoint manifest references content with no verified copy
    When the operator attempts to restore it
    Then verification fails with the missing dependency
    And the destination does not expose unverified refs

  @GUD-25
  Scenario: A mirror advances only after all referenced data arrives
    Given a mirror is verified through commit A
    And it receives the event for commit B before one referenced object
    When a consumer resolves the mirrored branch
    Then the mirrored branch still points at A and reports replication lag
    When the remaining object arrives and passes verification
    Then the replica advances in event order to B

  @GUD-25
  Scenario: A mirror with uncertain fencing cannot become a writer
    Given a mirror has verified the latest received revision
    And the operator cannot prove the previous writer is fenced
    When the operator requests automatic promotion
    Then promotion is refused and the mirror remains read-only
    And the reported reason identifies the unresolved writer authority

  @GUD-26
  Scenario Outline: Both API runtimes enforce the same commit contract
    Given a repository is served by the <runtime> deployment
    And two workspaces share the same authorized base and branch generation
    When the first workspace commits and the second retries against the old generation
    Then the first commit remains published
    And the second records the same stale-head outcome as the other deployment profile

    Examples:
      | runtime           |
      | native            |
      | Cloudflare-native |

  @GUD-27
  Scenario: A job worker can be healthy while admission is paused
    Given an integration worker is running and sending heartbeats
    And its required provider credential has expired
    When readiness is evaluated
    Then the affected job type reports not ready with a credential reason
    And the worker waits without acknowledging unprocessed work
    When the provider credential is restored and validated
    Then the worker is ready for that job type and resumes processing

  @GUD-27
  Scenario: A rejected over-quota write has a traceable outcome
    Given a repository has reached its staging quota
    When a caller requests additional staging capacity
    Then gud returns a quota-specific error and a request identifier
    And no ref advances
