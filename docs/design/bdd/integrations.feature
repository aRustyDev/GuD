Feature: Integrate native data systems through declared capabilities

  @GUD-15 @GUD-03
  Scenario: Failed integrity verification prevents publication
    Given an adapter reports completion for bytes with a different digest than requested
    When gud verifies the staged payload
    Then gud reports an integrity failure
    And no branch can publish a manifest that references that staged payload

  @GUD-16
  Scenario Outline: A gud-aware reader selects the pinned table version
    Given two retained gud commits reference distinct <format> versions for "events"
    And the newer commit is the branch head
    When an authorized engine opens the previous gud commit through a compatible profile
    Then it reads the exact <format> version referenced by that commit

    Examples:
      | format     |
      | Iceberg    |
      | Delta Lake |

  @GUD-16 @GUD-03
  Scenario: A pinned Iceberg catalog session survives a branch update
    Given an Iceberg catalog session resolves gud commit A
    When the session reads "events" and a concurrent writer publishes commit B
    And the session then reads "daily_totals"
    Then both table references come from commit A

  @GUD-17
  Scenario Outline: Asset capabilities govern unsupported merge operations
    Given a <source> asset declares exact-version reads and no semantic merge support
    When a user requests a semantic merge of diverging versions of that asset
    Then gud reports a capability conflict for the asset
    And it does not advance the target ref

    Examples:
      | source                |
      | Dolt                  |
      | LadybugDB             |
      | SQLite                |
      | LanceDB               |
      | Hugging Face Datasets |
      | MLflow                |

  @GUD-18 @GUD-21
  Scenario: Search filters an outdated index using current permissions
    Given an asset and its tag are present in the metadata index
    And the caller's access to that asset has since been revoked
    When the caller searches across tags and assets
    Then the asset is absent from results, counts, facets, and suggestions
    And the search response exposes the permitted index watermark

  @GUD-18 @GUD-19
  Scenario Outline: A catalog projection can catch up after an outage
    Given a catalog connector projects metadata to <catalog>
    And gud publishes a commit while <catalog> is unavailable
    When the connector resumes and replays the publication event
    Then the projection identifies the published gud commit once
    And the search and API can report the connector's current projection position

    Examples:
      | catalog                  |
      | AWS Glue Data Catalog    |
      | Unity Catalog            |
      | OpenMetadata             |
      | Cloudflare Basin Catalog |

  @GUD-19 @GUD-09
  Scenario: A required Lua hook obeys its execution budget
    Given a required pre-publication Lua hook exhausts its configured budget
    When an authorized user requests publication
    Then publication is blocked with a hook failure
    And no ref advances

  @GUD-19
  Scenario Outline: Change delivery can resume without republishing data
    Given a committed revision generated durable event E for <consumer>
    And the subscriber's acknowledgement was lost
    When delivery resumes from the last confirmed cursor
    Then the consumer receives event E with its original event ID and repository sequence
    And delivery replay creates no additional repository commit

    Examples:
      | consumer        |
      | a webhook       |
      | Dagster         |
      | Mage AI         |
      | Airflow         |

  @GUD-22
  Scenario: A pipeline output records exact input revisions
    Given a pipeline reads input repositories pinned to commits A and B
    When it publishes output commit C with a verified execution identity
    Then C records A and B, the code revision, and the pipeline run identifier
    And the recorded metadata identifies which identity and claims were verified

  @GUD-28
  Scenario: Import from a mutable source requires a durable copy
    Given an external dataset cannot guarantee reads of an immutable version
    When an authorized user imports it as a retained gud asset
    Then gud materializes and verifies a managed copy before publication
    And an export of the release describes the managed revision and its integrity information

  @GUD-28
  Scenario: A portable import rejects corrupt data before publication
    Given a portable package declares a digest for a required content object
    And the supplied content has a different digest
    When an authorized user imports the package
    Then the import reports which integrity check failed
    And no branch is advanced by the import
