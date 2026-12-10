Feature: Access one versioned repository through compatible clients

  @GUD-10
  Scenario: A selective local checkout identifies missing offline data
    Given a local Git repository is linked to gud commit A
    When a user runs "git gud checkout" to materialize only "training/train.parquet"
    And then takes the machine offline
    Then the local working copy identifies A and the selected path
    And attempting to materialize "training/test.parquet" reports that its bytes are unavailable offline

  @GUD-10 @GUD-03
  Scenario: An offline change is subject to remote publication policy
    Given a user staged local changes while offline at gud commit A
    And the target branch moved to B while the user was offline
    When the user reconnects and tries to publish against A
    Then gud reports a stale-head conflict
    And the local staged changes remain available

  @GUD-11
  Scenario: Flushing a writable mount stages data
    Given a writable local mount is bound to a workspace
    When a user writes a file and the mount reports it staged durably
    Then the file is readable through that workspace
    And the published branch still points at its previous commit

  @GUD-11
  Scenario: An open file on a tracking mount keeps its revision
    Given a tracking mount opened "data.parquet" at commit A
    When the branch advances to commit B with a replacement file
    Then reads through the existing handle return bytes from commit A
    And a new handle can open the file at commit B under the mount's refresh policy

  @GUD-11 @GUD-23
  Scenario: An expired mount pin cannot silently switch an open handle
    Given a tracking mount opened a file at commit A
    And the branch moved to B while the open handle's pin was valid
    When the pin expires and cannot be renewed
    Then reading through the open handle returns a revision access error
    And the handle does not return bytes from B

  @GUD-12
  Scenario: A pod remounts a pinned read-only revision
    Given a CSI volume is bound to commit A and mounted read-only
    And the default branch has advanced to commit B
    When the pod is rescheduled with renewed snapshot read credentials
    Then the remounted volume shows commit A
    And a write to the volume fails

  @GUD-13
  Scenario: An SDK can resolve the outcome of a timed-out request
    Given the API has durably accepted a merge request with an idempotency key
    And the client times out before receiving the operation identifier
    When the SDK resolves the outcome using the original request and key
    Then it receives the existing operation and its current status
    And the request does not start a second merge

  @GUD-14
  Scenario: S3 continuation pages resolve one commit
    Given an S3 client lists the first page of a tracking view at commit A
    And the branch advances to commit B between pages
    When the client continues with the original listing token
    Then the remaining keys come from the commit A view
    And a range read through the pinned commit A view returns the requested bytes from A

  @GUD-14 @GUD-02
  Scenario: S3 multipart completion cannot publish a branch
    Given an S3 client has write credentials for a workspace view
    When the client completes an authorized multipart upload
    Then the verified object appears in the workspace view
    And no published ref advances
    And the same credentials cannot write to the branch read view
