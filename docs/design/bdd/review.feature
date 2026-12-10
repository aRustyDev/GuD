Feature: Review and merge a precise data change

  @GUD-06 @GUD-16
  Scenario: A physical rewrite can be distinguished from a logical change
    Given a table adapter supports exact logical comparison
    And compaction replaced Parquet files without changing rows or schema
    When a reviewer compares the old and new gud commits
    Then the diff identifies the replaced files
    And reports verified logical equivalence for the table

  @GUD-06 @GUD-07
  Scenario: A deletion conflicts with a change to the same object
    Given the source deletes "config/data.json" from the common ancestor
    And the target changes that object from the common ancestor
    When a reviewer previews the merge
    Then the plan reports a delete-versus-edit conflict for "config/data.json"
    And the target head stays unchanged
    When an authorized resolver supplies a replacement
    Then gud produces a new candidate with its own identity for review

  @GUD-07 @GUD-16
  Scenario: A keyed merge rejects ambiguous row identity
    Given a merge strategy requires the unique key "customer_id"
    And the source has two rows with the same customer ID
    When gud prepares a merge candidate
    Then the result identifies the key constraint failure
    And the candidate is ineligible for publication

  @GUD-07 @GUD-08 @GUD-09
  Scenario: Moving the target invalidates previous check evidence
    Given a protected review is approved and its required checks passed for candidate C
    And candidate C was prepared against target head T
    When the target advances to another head before publication
    Then gud rejects publication of candidate C against T
    And the review identifies that the candidate and applicable checks must be refreshed

  @GUD-07 @GUD-09
  Scenario: Resetting the target to its old commit does not restore an old approval
    Given candidate C passed required checks against target commit A and generation 4
    And the target advanced to B and was then reset to A at generation 6
    When a reviewer requests publication using the original approval and checks
    Then gud rejects the candidate because the target generation changed
    And the target still points to A at generation 6

  @GUD-08
  Scenario Outline: A forge merge is reconciled with gud publication
    Given a verified <forge> review change identifies candidate C
    And candidate C meets the repository's publication policy
    When gud receives the merge notification twice
    Then exactly one publication advances the repository head to a commit produced from C
    And the linked review shows "published" with the resulting gud commit

    Examples:
      | forge  |
      | GitHub |
      | GitLab |
      | Gitea  |

  @GUD-08 @GUD-09
  Scenario: A completed forge merge can be blocked in gud
    Given a forge reports its review change merged
    And the required gud freshness check has expired
    When the integration attempts to publish the data candidate
    Then the forge state remains merged
    And the gud publication state is blocked with the stale-check reason
    And the gud branch head remains unchanged

  @GUD-09
  Scenario: An unavailable required check prevents publication
    Given a protected branch requires a sensitive-content check
    And the required check times out
    When a reviewer tries to publish the candidate
    Then publication is blocked with the pending or failed check status
    And no check logs reveal restricted row values
