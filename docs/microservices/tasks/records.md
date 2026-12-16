# GUD task records

[Task index](index.md) · [Manifest](manifest.json) · [Canonical stages](../stages/canonical/index.md) · [Contracts](../worker-specs/contracts.md). Proposed future work; evidence and named owners remain open.

## G0-BOOT

**Stage / accountable owner:** poc; svc-api (owner open). **Prerequisites:** none. **Requirements:** GUD-27. **Decisions:** D5. **Contracts:** int-command. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Set up and read back resource/binding and instrumentation configuration; application readiness, throttling, failure/drain and recovery measurements run only after serving roles exist at EXIT or its prerequisites. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory isolated account/state, provisioner, deployer, runtime, caller and verifier grants; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** record inventory and stop on missing self-service scope. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff provisioned state, identities and resource IDs to dependent stage tasks; keep them live until stage EXIT and retirement tasks. Revoke only bootstrap-only credentials after handoff and independent grant readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G0-NATIVE

**Stage / accountable owner:** poc; companion-native (owner open). **Prerequisites:** G0-BOOT. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Run portable deterministic Rust fixtures; attest native serving, distributed CLI, mount and CSI deferred with no deployment/binding. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory portable Rust fixture inputs, toolchain and synthetic outputs; verify native serving, CLI distribution, mounts and CSI are absent, and assign a fixture verifier.

**During:** Run the portable deterministic fixtures and stop on fixture mismatch or unexpected native deployment. Record fixture scope and output; cross-runtime parity is deferred until a native host exists.

**After / keeper and handoff:** Hand off portable Rust fixture results and negative configuration evidence to G0-AUTH and G0-EXIT; native host, distributed CLI, mount and CSI remain absent. Stop only fixture processes and remove eligible fixture files; verify no deployment or binding. No native host is retained.

## G0-AUTH

**Stage / accountable owner:** poc; svc-authority (owner open). **Prerequisites:** G0-NATIVE. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [review](../../design/bdd/review.feature) · [security](../../design/bdd/security.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Commit ref, receipt, audit, applicable lineage and outbox atomically; stale generation, lost reply, conflicting fingerprint and rollback leave no partial effect. Lost reply replay with same key/fingerprint returns the same receipt and yields exactly one ordered event. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory heads, generations, receipts, policy, epoch, audit/outbox and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on stale epoch or partial effect; reconcile uncertain response using same key/fingerprint. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff committed authority, receipts and outbox to API/projection; preserve repository data and holds, release only isolated test fixtures with independent readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G0-DIR

**Stage / accountable owner:** poc; svc-directory (owner open). **Prerequisites:** G0-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Initialize one stable repository ID on retry under embedded singleton; reconcile reservation. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory reservation IDs, stable IDs, leases, current mappings; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on conflict/expired lease; reconcile partial reservations before handoff. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff activated mappings and receipts to API; preserve directory state, release only synthetic reservations after lease/hold checks and readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G0-DATA

**Stage / accountable owner:** poc; companion-data (owner open). **Prerequisites:** G0-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Embedded Worker adapter locally stages and independently verifies two objects and immutable closure under leases; API-to-adapter round trip is exercised by G0-API and G0-EXIT. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory object IDs, digest/manifest, upload IDs, leases and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on missing closure or unauthorized write; abort incomplete multipart and reconcile orphans. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified objects and lease scope to API; preserve committed objects/holds, remove eligible failed staging after fenced readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G0-API

**Stage / accountable owner:** poc; svc-api (owner open). **Prerequisites:** G0-DIR, G0-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [security](../../design/bdd/security.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Mediated HTTP reads two pinned objects across head change; deny expired/foreign pins and restricted-row or column raw/cache/preview/direct access; missing bytes are incident. Exercise the actual API → adapter int-stage round trip for both objects before verifying pinned reads. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory caller identity, pin leases, permitted routes, test caches and policy; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on unauthorized/raw restricted access or expired-pin success; reconcile lost replies. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** Hand off actual API-to-adapter staging, pin and denial evidence to G0-EXIT. Remove disposable request data and eligible transient caches only; preserve the synthetic caller identity and required API bindings through G0-EXIT until G1-RET0 retires them with independent readback.

## G0-JOB

**Stage / accountable owner:** poc; svc-jobs (owner open). **Prerequisites:** G0-API. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [review](../../design/bdd/review.feature) · [integrations](../../design/bdd/integrations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Attest executor deferred, no service/binding/privilege; required unavailable evidence blocks publication. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Preflight that no executor deployment, binding, credential or ref privilege exists; inventory the authority policy and synthetic request, and assign a verifier for denial and absence.

**During:** Observe refusal of publication requiring unavailable evidence and verify no ref advance. Fail on unexpected executor provisioning or privilege; record policy, command and authority outcome without creating or cancelling nonexistent attempts.

**After / keeper and handoff:** Hand off required-hook denial and negative executor configuration evidence to G0-EXIT. No executor attempt, service, credential or ref privilege exists to retain or revoke; remove only disposable test request and independently verify absence of executor deployment/binding.

## G0-PROJ

**Stage / accountable owner:** poc; svc-projection (owner open). **Prerequisites:** G0-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Attest external consumer deferred with no service/binding/privilege; verify canonical outbox committed. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Preflight that no external consumer, sink, checkpoint or consumer binding exists; inventory the authority outbox and assign a verifier for absence and canonical event evidence.

**During:** Verify the authority commits its canonical outbox event and that no downstream delivery occurs. Fail on unexpected consumer provisioning or delivery; do not checkpoint, acknowledge or drain a nonexistent consumer.

**After / keeper and handoff:** Hand off authority-owned outbox evidence and negative consumer configuration to G0-EXIT. No consumer, checkpoint, acknowledgement or sink exists to drain or retain; independently verify no external consumer deployment/binding.

## G0-REC

**Stage / accountable owner:** poc; svc-recovery (owner open). **Prerequisites:** G0-API, G0-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Embedded cleanup removes eligible staged data only after lease and hold checks. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory holds, pins, leases, tombstones, checkpoints and writer epoch; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on uncertain fence, new hold or incomplete closure; reconcile delete-before-ack. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified closure/position and eligible cleanup receipt; preserve held data and recovery resources until stage retirement. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G0-EXIT

**Stage / accountable owner:** poc; svc-authority (owner open). **Prerequisites:** G0-API, G0-JOB, G0-PROJ, G0-REC. **Requirements:** GUD-27. **Decisions:** D2 D5. **Contracts:** int-command int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Require stage-specific readiness/liveness, throttling, redacted trace/metric, failure/drain/recovery evidence and separate-observer verifier revocation receipt. Verify actual API-to-adapter staging, same receipt and exactly one event after lost-reply replay. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory stage evidence, live dependencies, receipts and cleanup ledger; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** reject exit on missing scoped result or unresolved obligation. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keep serving dependencies for next stage; handoff evidence and cleanup obligations. Retire eligible temporary resources only through RET tasks; final verifier revocation checked by a separate observer. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-BOOT

**Stage / accountable owner:** prototype; svc-api (owner open). **Prerequisites:** G0-EXIT. **Requirements:** GUD-27. **Decisions:** D5. **Contracts:** int-command. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Set up and read back resource/binding and instrumentation configuration; application readiness, throttling, failure/drain and recovery measurements run only after serving roles exist at EXIT or its prerequisites. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory isolated account/state, provisioner, deployer, runtime, caller and verifier grants; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** record inventory and stop on missing self-service scope. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff provisioned state, identities and resource IDs to dependent stage tasks; keep them live until stage EXIT and retirement tasks. Revoke only bootstrap-only credentials after handoff and independent grant readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-AUTH

**Stage / accountable owner:** prototype; svc-authority (owner open). **Prerequisites:** G1-BOOT. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [review](../../design/bdd/review.feature) · [security](../../design/bdd/security.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Exercise branch/tag protections, history, revert and protected reset distinct from disaster restore, with current candidate evidence. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory heads, generations, receipts, policy, epoch, audit/outbox and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on stale epoch or partial effect; reconcile uncertain response using same key/fingerprint. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff committed authority, receipts and outbox to API/projection; preserve repository data and holds, release only isolated test fixtures with independent readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-DIR

**Stage / accountable owner:** prototype; svc-directory (owner open). **Prerequisites:** G1-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Demonstrate reserve/init/activate, crash retry, expiry and reserve-before-retire rename. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory reservation IDs, stable IDs, leases, current mappings; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on conflict/expired lease; reconcile partial reservations before handoff. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff activated mappings and receipts to API; preserve directory state, release only synthetic reservations after lease/hold checks and readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-DATA

**Stage / accountable owner:** prototype; companion-data (owner open). **Prerequisites:** G1-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Exercise multipart resume/abort, slow reader and incomplete closure. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory object IDs, digest/manifest, upload IDs, leases and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on missing closure or unauthorized write; abort incomplete multipart and reconcile orphans. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified objects and lease scope to API; preserve committed objects/holds, remove eligible failed staging after fenced readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-API

**Stage / accountable owner:** prototype; svc-api (owner open). **Prerequisites:** G1-DIR, G1-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [security](../../design/bdd/security.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Version requests/errors and verify streaming cancellation and current authorization. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory caller identity, pin leases, permitted routes, test caches and policy; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on unauthorized/raw restricted access or expired-pin success; reconcile lost replies. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff API endpoint, pins and evidence to jobs and stage gate; remove only synthetic caller/cache, preserve live bindings until retirement. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-JOB

**Stage / accountable owner:** prototype; svc-jobs (owner open). **Prerequisites:** G1-API. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [review](../../design/bdd/review.feature) · [integrations](../../design/bdd/integrations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Bounded isolated hook uses mediated candidate-scoped delegation without provider credentials or ref privilege; demonstrate timeout, trap, cancellation and stale evidence denial. Demonstrate successful bound evidence and enforce attempt, repository, permitted operation and expiry, including wrong-scope, timeout, trap, cancellation and ABA denial. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory candidate, attempt, scope, credentials, hook policy and external effect; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on timeout, trap, stale/ABA evidence or unauthorized callback; cancel attempt and reconcile effect. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff bound success/failure evidence to authority; retain serving executor where required, revoke only synthetic attempt grants with readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-PROJ

**Stage / accountable owner:** prototype; svc-projection (owner open). **Prerequisites:** G1-API, G1-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Isolated consumer checkpoints, detects duplicate/gap, reconciles ambiguous effects and reauthorizes protected pins. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory outbox high-water, consumer ID, checkpoint, sink and scoped pin; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on gap or ambiguous effect; reconcile and checkpoint before ack. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff checkpoint and replay receipt to recovery; preserve live consumer until replacement catches up, retire only diagnostic sink with readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-REC

**Stage / accountable owner:** prototype; svc-recovery (owner open). **Prerequisites:** G1-PROJ, G1-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Exercise tombstone, new hold/pin, delete-before-ack and isolated restore closure/event position. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory holds, pins, leases, tombstones, checkpoints and writer epoch; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on uncertain fence, new hold or incomplete closure; reconcile delete-before-ack. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified closure/position and eligible cleanup receipt; preserve held data and recovery resources until stage retirement. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-NATIVE

**Stage / accountable owner:** prototype; companion-native (owner open). **Prerequisites:** G1-DATA, G1-API. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Qualify first CLI/SDK path and native transaction and staging fixtures separately. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory native fixture, ports, test process, pin/cache and credential scope; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on parity or isolation failure; reconcile incomplete transfer. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff profile evidence and fixture to integration gates; stop test processes, remove eligible caches and revoke test grants, keep admitted native host. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-ASSURE

**Stage / accountable owner:** prototype; svc-authority (owner open). **Prerequisites:** G1-JOB, G1-REC, G1-NATIVE. **Requirements:** GUD-01–05,09,19,22–25,27. **Decisions:** D2 D4 D7. **Contracts:** int-tenant int-command int-evidence int-event int-gc int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [review](../../design/bdd/review.feature) · [operations](../../design/bdd/operations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Use actual producers and consumers to verify hook denial, saga, duplicate/gap, deletion race and isolated restore across G1 roles. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory integrated producer/consumer fixtures and authority receipts; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on partial effects, ambiguous delivery or failed fence; reconcile recorded attempts. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff acceptance, checkpoints and unresolved holds to RET0; cancel test attempts, retire only synthetic resources after independent readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-RET0

**Stage / accountable owner:** prototype; svc-directory (owner open). **Prerequisites:** G1-ASSURE. **Requirements:** GUD-01,10,27. **Decisions:** D2 D5. **Contracts:** int-tenant int-command. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** After saga and client acceptance retire PoC singleton and synthetic caller identity, expire grants, preserve sanitized evidence and verify eligible data removal. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory PoC singleton, caller identity and replacement saga/client receipts; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** drain old caller and reconcile mappings before revocation. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keeper is Prototype operator; preserve sanitized receipts, revoke singleton/caller and verify eligible data and grant removal independently. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G1-EXIT

**Stage / accountable owner:** prototype; svc-authority (owner open). **Prerequisites:** G1-RET0. **Requirements:** GUD-27. **Decisions:** D2 D5. **Contracts:** int-command int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Require stage-specific readiness/liveness, throttling, redacted trace/metric, failure/drain/recovery evidence and separate-observer verifier revocation receipt. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory stage evidence, live dependencies, receipts and cleanup ledger; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** reject exit on missing scoped result or unresolved obligation. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keep serving dependencies for next stage; handoff evidence and cleanup obligations. Retire eligible temporary resources only through RET tasks; final verifier revocation checked by a separate observer. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-BOOT

**Stage / accountable owner:** mvp; svc-api (owner open). **Prerequisites:** G1-EXIT. **Requirements:** GUD-27. **Decisions:** D5. **Contracts:** int-command. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Set up and read back resource/binding and instrumentation configuration; application readiness, throttling, failure/drain and recovery measurements run only after serving roles exist at EXIT or its prerequisites. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory isolated account/state, provisioner, deployer, runtime, caller and verifier grants; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** record inventory and stop on missing self-service scope. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff provisioned state, identities and resource IDs to dependent stage tasks; keep them live until stage EXIT and retirement tasks. Revoke only bootstrap-only credentials after handoff and independent grant readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-AUTH

**Stage / accountable owner:** mvp; svc-authority (owner open). **Prerequisites:** G2-BOOT. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [review](../../design/bdd/review.feature) · [security](../../design/bdd/security.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Verify reviewed publication, current policy, required checks and applicable attested input commits, code revision and run identity. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory heads, generations, receipts, policy, epoch, audit/outbox and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on stale epoch or partial effect; reconcile uncertain response using same key/fingerprint. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff committed authority, receipts and outbox to API/projection; preserve repository data and holds, release only isolated test fixtures with independent readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-DIR

**Stage / accountable owner:** mvp; svc-directory (owner open). **Prerequisites:** G2-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Demonstrate tenant isolation and scoped repair of incomplete saga. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory reservation IDs, stable IDs, leases, current mappings; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on conflict/expired lease; reconcile partial reservations before handoff. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff activated mappings and receipts to API; preserve directory state, release only synthetic reservations after lease/hold checks and readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-DATA

**Stage / accountable owner:** mvp; companion-data (owner open). **Prerequisites:** G2-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Qualify selected native/provider versions or materialization; import registers candidate, export reads existing authorized pin and writes no candidate/ref. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory object IDs, digest/manifest, upload IDs, leases and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on missing closure or unauthorized write; abort incomplete multipart and reconcile orphans. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified objects and lease scope to API; preserve committed objects/holds, remove eligible failed staging after fenced readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-API

**Stage / accountable owner:** mvp; svc-api (owner open). **Prerequisites:** G2-DIR, G2-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [security](../../design/bdd/security.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Qualify selected SDK/HTTP; direct grants, filtering, S3 and Iceberg have separate gates. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory caller identity, pin leases, permitted routes, test caches and policy; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on unauthorized/raw restricted access or expired-pin success; reconcile lost replies. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff API endpoint, pins and evidence to jobs and stage gate; remove only synthetic caller/cache, preserve live bindings until retirement. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-JOB

**Stage / accountable owner:** mvp; svc-jobs (owner open). **Prerequisites:** G2-API, G2-DATA. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [review](../../design/bdd/review.feature) · [integrations](../../design/bdd/integrations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Qualify selected diff, merge, forge and import/export jobs; re-fetch source and bind exact candidate/base/generation/policy. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory candidate, attempt, scope, credentials, hook policy and external effect; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on timeout, trap, stale/ABA evidence or unauthorized callback; cancel attempt and reconcile effect. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff bound success/failure evidence to authority; retain serving executor where required, revoke only synthetic attempt grants with readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-PROJ

**Stage / accountable owner:** mvp; svc-projection (owner open). **Prerequisites:** G2-API, G2-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Prove durable replay, current authorization for results/counts/facets/previews, and sink outcome/checkpoint before acknowledgement. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory outbox high-water, consumer ID, checkpoint, sink and scoped pin; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on gap or ambiguous effect; reconcile and checkpoint before ack. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff checkpoint and replay receipt to recovery; preserve live consumer until replacement catches up, retire only diagnostic sink with readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-REC

**Stage / accountable owner:** mvp; svc-recovery (owner open). **Prerequisites:** G2-PROJ, G2-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Operate qualified guarded GC and isolated restore; read-only mirror has separate gate. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory holds, pins, leases, tombstones, checkpoints and writer epoch; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on uncertain fence, new hold or incomplete closure; reconcile delete-before-ack. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified closure/position and eligible cleanup receipt; preserve held data and recovery resources until stage retirement. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-NATIVE

**Stage / accountable owner:** mvp; companion-native (owner open). **Prerequisites:** G2-API, G2-DATA. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Qualify selected native service/client profiles; mount and CSI remain separate gates. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory native fixture, ports, test process, pin/cache and credential scope; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on parity or isolation failure; reconcile incomplete transfer. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff profile evidence and fixture to integration gates; stop test processes, remove eligible caches and revoke test grants, keep admitted native host. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-CORE

**Stage / accountable owner:** mvp; svc-authority (owner open). **Prerequisites:** G2-JOB, G2-REC, G2-NATIVE. **Requirements:** GUD-02–09,15–25,28. **Decisions:** D1 D2 D3 D4 D6 D7. **Contracts:** int-command int-stage int-pin int-evidence int-event int-gc int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [review](../../design/bdd/review.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Use actual G2 callers/jobs to verify reviewed publication, restricted access, immutable pins, import/export, replay and isolated restore. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory reviewed actual callers, jobs, pins and isolated restore fixtures; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on stale evidence, authorization failure, gap or partial commit and reconcile receipts. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff exact-profile receipts and eligible copies to optional gates and RET1; keep core serving resources live. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-GRANT

**Stage / accountable owner:** mvp; svc-api (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-20–21. **Decisions:** D6. **Contracts:** int-delegation int-pin. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [security](../../design/bdd/security.feature) · [clients](../../design/bdd/clients.feature).

**Acceptance and evidence:** Qualify each caller/credential/adapter scope, object/action/revision, expiry, issuance audit and wrong-scope denial; direct raw grants forbidden for restricted rows or columns. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Test policy change while already-issued bearer remains usable until expiry; require mediation where immediate revocation or centralized read audit is required. Before direct issuance, exercise current int-pin authorization and deny an original object when any row or any column is restricted, including the row-only fixture. Separately qualify and authorize a filtered copy as its own resource and revision before any grant; deny a grant without that authorization. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory specific caller, credential type, adapter, object/action/revision and issuer; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** track issued bearer expiry; stop on wrong-scope success or leaked secret. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** retain issued bearer test record through expiry, revoke test issuer as supported, independently test scope/expiry and hand off profile evidence. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-FILTER

**Stage / accountable owner:** mvp; svc-api (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-20–21,28. **Decisions:** D6. **Contracts:** int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [security](../../design/bdd/security.feature) · [integrations](../../design/bdd/integrations.feature).

**Acceptance and evidence:** Demonstrate qualified filtering before release and register output as governed copy; raw/direct access stays denied. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Row-only fixture: all columns allowed but one row prohibited; verify denial of raw objects, raw caches, leaking previews and direct grants, and prove every admitted filtered output excludes that row and is registered as a governed copy. Record exact fixture, principal, policy, revision, output and verifier. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory restricted policy, filtering endpoint and classified output fixture; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on raw/cache/preview/direct access or prohibited row or column in output. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff filter evidence and classified copies; retire eligible outputs and credentials with independent readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-S3

**Stage / accountable owner:** mvp; svc-api (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Qualify only declared SigV4 operation subset with allowed/denied and pin behavior. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory declared SigV4 subset, credentials, scoped bucket and pin; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on out-of-scope operation, denied-column leak or incomplete upload. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff operation matrix; abort test multipart, expire grants and independently read back test objects. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-ICE

**Stage / accountable owner:** mvp; svc-api (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-16,20–21. **Decisions:** D1 D3 D6. **Contracts:** int-pin int-stage. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [integrations](../../design/bdd/integrations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Qualify only declared catalog and engine operations with pinned visibility. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory catalog profile, engine, retained versions and pinned fixture; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on unpinned read or incomplete native version. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff qualified operation matrix; retire catalog test artifacts subject to retention and readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-MOUNT

**Stage / accountable owner:** mvp; companion-native (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-11,20–21. **Decisions:** D6. **Contracts:** int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Qualify selected mount platform, pinned cache behavior, revocation and recovery. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory platform, mount process, cache, pin and identity; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on stale authorization or prohibited raw cache. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff platform evidence; unmount, wipe eligible test caches and revoke credentials with independent readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-CSI

**Stage / accountable owner:** mvp; companion-native (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-12,20–21. **Decisions:** D6. **Contracts:** int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Qualify selected CSI platform, credential rotation, pin/cache and node recovery independently. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory cluster/node plugin, volume, pin and identity; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on node or credential failure that violates isolation. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff per-platform evidence; detach volumes, clear eligible caches and revoke bindings independently. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-MIRROR

**Stage / accountable owner:** mvp; svc-recovery (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-24–25. **Decisions:** D7. **Contracts:** int-event int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [integrations](../../design/bdd/integrations.feature).

**Acceptance and evidence:** Use two independent stores; event before bytes serves prior verified authorized position with lag until contiguous closure; read-only mirror grants no writer authority. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory two independent stores, source position and scoped read-only mirror; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop advancement on gap or missing bytes; preserve prior verified position. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified closure/lag evidence; retire synthetic replica only after hold and independent existence check; no writer grant. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-RET1

**Stage / accountable owner:** mvp; svc-projection (owner open). **Prerequisites:** G2-CORE. **Requirements:** GUD-19,23–25,27. **Decisions:** D2 D7. **Contracts:** int-event int-gc int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [integrations](../../design/bdd/integrations.feature).

**Acceptance and evidence:** After replacement checkpoint replay and settlement, retire Prototype executor, relay/polling, issuer/grants, isolated restore namespace and eligible copies; retain holds. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory prototype diagnostic executor, relay, issuer and restore namespace plus replacement checkpoint; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** drain relay, settle effects and verify durable replay before retirement. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keeper is MVP operator; preserve held data and receipts; retire diagnostic resources and independently read back grants/copies. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G2-EXIT

**Stage / accountable owner:** mvp; svc-authority (owner open). **Prerequisites:** G2-RET1, G2-GRANT, G2-FILTER, G2-S3, G2-ICE, G2-MOUNT, G2-CSI, G2-MIRROR. **Requirements:** GUD-27. **Decisions:** D2 D5. **Contracts:** int-command int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Require stage-specific readiness/liveness, throttling, redacted trace/metric, failure/drain/recovery evidence and separate-observer verifier revocation receipt. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory stage evidence, live dependencies, receipts and cleanup ledger; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** reject exit on missing scoped result or unresolved obligation. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keep serving dependencies for next stage; handoff evidence and cleanup obligations. Retire eligible temporary resources only through RET tasks; final verifier revocation checked by a separate observer. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-BOOT

**Stage / accountable owner:** production; svc-api (owner open). **Prerequisites:** G2-EXIT. **Requirements:** GUD-27. **Decisions:** D5. **Contracts:** int-command. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Set up and read back resource/binding and instrumentation configuration; application readiness, throttling, failure/drain and recovery measurements run only after serving roles exist at EXIT or its prerequisites. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory isolated account/state, provisioner, deployer, runtime, caller and verifier grants; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** record inventory and stop on missing self-service scope. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff provisioned state, identities and resource IDs to dependent stage tasks; keep them live until stage EXIT and retirement tasks. Revoke only bootstrap-only credentials after handoff and independent grant readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-AUTH

**Stage / accountable owner:** production; svc-authority (owner open). **Prerequisites:** G3-BOOT. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [review](../../design/bdd/review.feature) · [security](../../design/bdd/security.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Rehearse compatible migration of refs, generations, receipts, policy, pins, holds and sequence with one fenced writer. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory heads, generations, receipts, policy, epoch, audit/outbox and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on stale epoch or partial effect; reconcile uncertain response using same key/fingerprint. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff committed authority, receipts and outbox to API/projection; preserve repository data and holds, release only isolated test fixtures with independent readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-DIR

**Stage / accountable owner:** production; svc-directory (owner open). **Prerequisites:** G3-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Verify capacity, isolation and recovery before changing placement. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory reservation IDs, stable IDs, leases, current mappings; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on conflict/expired lease; reconcile partial reservations before handoff. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff activated mappings and receipts to API; preserve directory state, release only synthetic reservations after lease/hold checks and readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-DATA

**Stage / accountable owner:** production; companion-data (owner open). **Prerequisites:** G3-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [repository](../../design/bdd/repository.feature) · [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Qualify adapter-local integrity, immutable closure, retention, cancellation and provider/engine-specific prerequisites. Integrated independent-reader two-table evidence belongs to G3-ENGINE after API and native hosts exist. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory object IDs, digest/manifest, upload IDs, leases and holds; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on missing closure or unauthorized write; abort incomplete multipart and reconcile orphans. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified objects and lease scope to API; preserve committed objects/holds, remove eligible failed staging after fenced readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-API

**Stage / accountable owner:** production; svc-api (owner open). **Prerequisites:** G3-DIR, G3-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [security](../../design/bdd/security.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Verify admitted profiles and version skew; placement changes require evidence and preserve authority. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory caller identity, pin leases, permitted routes, test caches and policy; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on unauthorized/raw restricted access or expired-pin success; reconcile lost replies. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff API endpoint, pins and evidence to jobs and stage gate; remove only synthetic caller/cache, preserve live bindings until retirement. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-JOB

**Stage / accountable owner:** production; svc-jobs (owner open). **Prerequisites:** G3-API, G3-DATA. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [review](../../design/bdd/review.feature) · [integrations](../../design/bdd/integrations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Qualify each admitted job under load, outage, retry and replay. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory candidate, attempt, scope, credentials, hook policy and external effect; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on timeout, trap, stale/ABA evidence or unauthorized callback; cancel attempt and reconcile effect. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff bound success/failure evidence to authority; retain serving executor where required, revoke only synthetic attempt grants with readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-PROJ

**Stage / accountable owner:** production; svc-projection (owner open). **Prerequisites:** G3-API, G3-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Exercise retention-loss recovery and rebuild per admitted sink; optional transport never owns sequence. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory outbox high-water, consumer ID, checkpoint, sink and scoped pin; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on gap or ambiguous effect; reconcile and checkpoint before ack. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff checkpoint and replay receipt to recovery; preserve live consumer until replacement catches up, retire only diagnostic sink with readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-REC

**Stage / accountable owner:** production; svc-recovery (owner open). **Prerequisites:** G3-PROJ, G3-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Measure GC/recovery limits and test writer fence, new epoch and reverse handoff; uncertain fence pauses writes. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory holds, pins, leases, tombstones, checkpoints and writer epoch; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on uncertain fence, new hold or incomplete closure; reconcile delete-before-ack. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff verified closure/position and eligible cleanup receipt; preserve held data and recovery resources until stage retirement. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-NATIVE

**Stage / accountable owner:** production; companion-native (owner open). **Prerequisites:** G3-API, G3-DATA. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [clients](../../design/bdd/clients.feature) · [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Prove native–Workers parity per admitted profile; runtime compares paired workloads. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory native fixture, ports, test process, pin/cache and credential scope; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on parity or isolation failure; reconcile incomplete transfer. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff profile evidence and fixture to integration gates; stop test processes, remove eligible caches and revoke test grants, keep admitted native host. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-ENGINE

**Stage / accountable owner:** production; companion-data (owner open). **Prerequisites:** G3-DATA, G3-API, G3-NATIVE. **Requirements:** GUD-16,26–27. **Decisions:** D1 D3 D5. **Contracts:** int-stage int-pin. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [integrations](../../design/bdd/integrations.feature) · [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** Demonstrate independent-reader two-table evidence and provider/engine-specific behavior for each admitted table profile. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory admitted engine/provider, two independent readers and two-table fixtures; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on mixed visibility, corruption or missing profile. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff environment-bound two-table evidence; remove eligible test data subject to retention and readback. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-RUNTIME

**Stage / accountable owner:** production; companion-native (owner open). **Prerequisites:** G3-JOB, G3-PROJ, G3-REC, G3-NATIVE. **Requirements:** GUD-26–27. **Decisions:** D5. **Contracts:** int-command int-stage int-pin. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Run version-pinned paired tests of admitted roles with correctness/security vetoes, preregistered budgets and scoped measurements; all Wasm Rust. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory version-pinned A/B/C/D artifacts, budgets and synthetic namespaces; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** stop on correctness/security veto, budget or scoped grant failure. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** handoff paired results with evidence scope; fence/drain, retire synthetic resources, revoke and independently read back. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-CUT

**Stage / accountable owner:** production; svc-recovery (owner open). **Prerequisites:** G3-ENGINE, G3-RUNTIME. **Requirements:** GUD-24–25,27. **Decisions:** D2 D7. **Contracts:** int-event int-recovery. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature).

**Acceptance and evidence:** Exercise isolated two-store closure, metadata, receipts/audit/event high-water and old-writer fence before new epoch; verify reverse handoff after admissions. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory two stores, old/new writer epochs and verified checkpoint; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** pause writes on uncertain fence; reconcile acknowledged receipts before handoff. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keeper is rollout/recovery owner; preserve old serving environment and reverse-handoff resources until rollback obligations close. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-RET2

**Stage / accountable owner:** production; svc-recovery (owner open). **Prerequisites:** G3-CUT. **Requirements:** GUD-24–27. **Decisions:** D2 D7. **Contracts:** int-recovery int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature).

**Acceptance and evidence:** After verified cutover and reverse-handoff obligations, retire temporary adapters, migration routes and old-writer credentials; preserve held and external copies. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory cutover/reverse-handoff evidence, migration routes and old credentials; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** do not retire old writer while rollback or hold obligation remains. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keeper is Production recovery owner; revoke eligible old credentials and routing, verify existence and access separately, then separate observer verifies verifier revocation. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

## G3-EXIT

**Stage / accountable owner:** production; svc-authority (owner open). **Prerequisites:** G3-RET2. **Requirements:** GUD-27. **Decisions:** D2 D5. **Contracts:** int-command int-event. [Feature inventory](../../design/features.md) · [Decisions](../../design/decisions.md) · BDD: [operations](../../design/bdd/operations.feature) · [repository](../../design/bdd/repository.feature) · [security](../../design/bdd/security.feature).

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Require stage-specific readiness/liveness, throttling, redacted trace/metric, failure/drain/recovery evidence and separate-observer verifier revocation receipt. Evidence must identify artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory stage evidence, live dependencies, receipts and cleanup ledger; assign keeper, test resources, holds, scoped grants and rollback/readback owner.

**During:** reject exit on missing scoped result or unresolved obligation. Track created IDs, attempts, copies and exact revision/environment; pause on lost authorization or fence.

**After / keeper and handoff:** keep serving dependencies for next stage; handoff evidence and cleanup obligations. Retire eligible temporary resources only through RET tasks; final verifier revocation checked by a separate observer. Independently verify relevant existence, grants and access separately; record unobservable provider retention.

<!-- OBS-v1 -->
## Worker observability acceptance

For each applicable task, add the matching role check after working behavior and before refinement. Include independent evidence of success, fault, recovery, signal safety and cleanup. A failed observation holds the affected path. See [gud OBS-v1](../observability.md#task-observe).
