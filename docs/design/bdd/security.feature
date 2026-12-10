Feature: Preserve tenant and data policy across clients

  @GUD-01 @GUD-20 @GUD-21
  Scenario: A principal cannot cross tenant scope
    Given a caller has a valid credential for tenant "research"
    And the caller knows a repository identifier in tenant "analytics"
    When the caller attempts to resolve a revision in that repository
    Then gud returns the response prescribed for a hidden resource
    And it reveals no ref, metadata, or content from tenant "analytics"

  @GUD-20
  Scenario Outline: A credential cannot exceed its issued scope
    Given a computation has a <credential> scoped to reading one object at commit A
    When it requests the corresponding object at a different commit
    Then the request is denied
    And a valid read at commit A still succeeds while the credential is current

    Examples:
      | credential     |
      | scoped JWT     |
      | API key        |
      | STS credential |
      | presigned URL  |

  @GUD-21
  Scenario: Roles and resource relations both participate in a decision
    Given a branch requires approval from a member of its owning team
    And a reviewer has the reviewer role but does not belong to that team
    When the reviewer approves the candidate
    Then the approval does not satisfy the owning-team condition
    And a matching approval from a current member satisfies that condition

  @GUD-20 @GUD-21
  Scenario Outline: Current policy applies to historical reads
    Given a user can read a historical commit through <surface>
    And the administrator revokes the user's read access
    When the user requests the pinned data through <surface> using gud-mediated access
    Then the request is denied
    And a cached copy managed by <surface> does not disclose the bytes

    Examples:
      | surface          |
      | the API          |
      | the S3 gateway   |
      | a pinned mount   |
      | a CSI volume     |
      | the catalog      |

  @GUD-21
  Scenario: A restricted column cannot escape through a raw file
    Given a policy allows a principal to query permitted columns of a table
    And the underlying Parquet file also contains a restricted column
    When the principal requests the raw file or a direct transfer credential for it
    Then the raw access is denied
    And a query through an enforcing endpoint returns only permitted columns

  @GUD-22 @GUD-20
  Scenario: Audit records credential actions without retaining secrets
    Given a workload is authorized to issue a scoped transfer credential
    When it issues the credential for an allowed operation
    Then audit records the issuer, operation, data scope, expiry, and outcome
    And the record contains neither the credential value nor protected row values
