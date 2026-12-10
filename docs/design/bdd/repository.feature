Feature: Repository history and atomic publication

  @GUD-01 @GUD-04
  Scenario: A new repository starts with an empty revision
    Given an administrator can create repositories in tenant "analytics"
    When the administrator creates the repository "events"
    Then "main" points to an empty root commit
    And the repository has a stable identifier within tenant "analytics"

  @GUD-02 @GUD-03
  Scenario: Readers see a consistent revision during publication
    Given "main" points to commit A with versions of "events" and "daily_totals"
    And one reader has pinned commit A
    And a workspace contains new versions of both tables
    When the workspace is committed to "main" as commit B
    Then the pinned reader still resolves both tables at commit A
    And a reader pinning "main" after publication resolves both tables at commit B
    And one publication event records the transition from A to B

  @GUD-02 @GUD-03
  Scenario: Incomplete staging never becomes visible
    Given a workspace contains an unfinished multipart upload and a staged table update
    When its owner tries to commit the workspace
    Then the commit is rejected because staging is incomplete
    And the branch head is unchanged
    And the upload can be resumed before its workspace lease expires

  @GUD-03
  Scenario: Concurrent publishers compare the expected head
    Given two workspaces are ready to commit against the same branch generation
    When the first commits successfully and the second attempts to commit
    Then the second receives a stale-head conflict
    And the first commit remains the branch head
    And the second workspace retains its staged changes until expiry

  @GUD-03 @GUD-22
  Scenario: A lost response can be retried safely
    Given a commit succeeds but its response is lost
    When the same principal retries the same request with its original idempotency key
    Then gud returns the original commit and operation result
    And history, audit, and the event log each record one successful publication
    And reuse of that key with different input is rejected

  @GUD-04
  Scenario: A branch and a protected tag share a retained revision
    Given commit A is retained
    When an authorized user creates branch "experiment" and protected tag "release-1" at A
    Then both refs resolve to commit A without copying its payloads
    When the user publishes a commit on "experiment"
    Then "release-1" still resolves to commit A
    And an attempt to retarget the tag is rejected
    And a user without the required permission cannot delete the tag

  @GUD-04 @GUD-21
  Scenario: A protected branch rejects direct publication
    Given "main" requires reviewed merges
    And a user may stage changes but may not directly publish to "main"
    When the user tries to commit the staged changes to "main"
    Then gud rejects direct publication
    And the staged data remains available to the user under workspace policy

  @GUD-05
  Scenario: Restore preserves previously published history
    Given commit B followed retained commit A on "main"
    And the current policy allows the approved restore
    When the operator restores the repository content from A
    Then "main" points to a new commit C with the same manifest as A
    And C has parent B
    And B can still be resolved by its commit ID while retained

  @GUD-05 @GUD-22
  Scenario: A protected reset records the ref transition
    Given "main" points to commit B and commit A is retained
    And an operator has approved reset authorization for "main"
    When the operator resets "main" to A using the current head and generation
    Then "main" resolves to A with a new generation
    And audit records B as the previous head and A as the new head
    And a time-travel lookup immediately before the reset resolves to B
