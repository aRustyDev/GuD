# GUD task records

[Task index](index.md) · [Canonical stages](../stages/canonical/index.md) · [Contracts](../worker-specs/contracts.md). Proposed future work; no result, owner or qualification is asserted.

## G0-BOOT

**Stage / owner:** poc; svc-api (accountable owner open). **Prerequisites:** none. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-BOOT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-BOOT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-NATIVE

**Stage / owner:** poc; companion-native (accountable owner open). **Prerequisites:** G0-BOOT. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage.

**Acceptance and evidence:** Run portable deterministic Rust fixtures; attest native serving, distributed CLI, mount and CSI deferred with no deployment/binding. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-NATIVE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-NATIVE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches and credentials, preserve sanitized fixture and revoke test configuration. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-AUTH

**Stage / owner:** poc; svc-authority (accountable owner open). **Prerequisites:** G0-NATIVE. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery.

**Acceptance and evidence:** Commit ref, receipt, audit, applicable lineage and outbox atomically; stale generation, lost reply, conflicting fingerprint and rollback leave no partial effect. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-AUTH resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-AUTH created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile partial authority changes and preserve receipts, audit, outbox and holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-DIR

**Stage / owner:** poc; svc-directory (accountable owner open). **Prerequisites:** G0-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant.

**Acceptance and evidence:** Initialize one stable repository ID on retry under embedded singleton; reconcile reservation. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-DIR resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-DIR created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile reservations and mappings; retain audit and stable-ID receipts. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-DATA

**Stage / owner:** poc; companion-data (accountable owner open). **Prerequisites:** G0-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc.

**Acceptance and evidence:** Embedded Worker adapter verifies two staged objects and immutable closure independently under leases. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-DATA resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-DATA created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Track upload IDs, abort multipart and reconcile fenced eligible orphans while preserving holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-API

**Stage / owner:** poc; svc-api (accountable owner open). **Prerequisites:** G0-DIR, G0-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation.

**Acceptance and evidence:** Mediated HTTP reads two pinned objects across head change; deny expired/foreign pins and restricted-column raw/cache/direct access; missing bytes are incident. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-API resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-API created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches, credentials and configuration; independently check revocation. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-JOB

**Stage / owner:** poc; svc-jobs (accountable owner open). **Prerequisites:** G0-API. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation.

**Acceptance and evidence:** Attest executor deferred, no service/binding/privilege; required unavailable evidence blocks publication. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-JOB resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-JOB created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Cancel attempts and settle or reconcile external effects before revoking grants. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-PROJ

**Stage / owner:** poc; svc-projection (accountable owner open). **Prerequisites:** G0-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin.

**Acceptance and evidence:** Attest external consumer deferred with no service/binding/privilege; verify canonical outbox committed. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-PROJ resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-PROJ created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Record high-water and drain or demonstrate replay; reconcile ambiguous effects and retire test sink. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-REC

**Stage / owner:** poc; svc-recovery (accountable owner open). **Prerequisites:** G0-API, G0-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event.

**Acceptance and evidence:** Embedded cleanup removes eligible staged data only after lease and hold checks. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-REC resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-REC created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Preserve holds and verified checkpoints, reconcile delete receipts and independently verify eligible removal. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G0-EXIT

**Stage / owner:** poc; svc-authority (accountable owner open). **Prerequisites:** G0-API, G0-JOB, G0-PROJ, G0-REC. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G0-EXIT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G0-EXIT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-BOOT

**Stage / owner:** prototype; svc-api (accountable owner open). **Prerequisites:** G0-EXIT. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-BOOT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-BOOT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-AUTH

**Stage / owner:** prototype; svc-authority (accountable owner open). **Prerequisites:** G1-BOOT. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery.

**Acceptance and evidence:** Exercise branch/tag protections, history, revert and protected reset distinct from disaster restore, with current candidate evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-AUTH resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-AUTH created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile partial authority changes and preserve receipts, audit, outbox and holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-DIR

**Stage / owner:** prototype; svc-directory (accountable owner open). **Prerequisites:** G1-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant.

**Acceptance and evidence:** Demonstrate reserve/init/activate, crash retry, expiry and reserve-before-retire rename. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-DIR resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-DIR created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile reservations and mappings; retain audit and stable-ID receipts. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-DATA

**Stage / owner:** prototype; companion-data (accountable owner open). **Prerequisites:** G1-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc.

**Acceptance and evidence:** Exercise multipart resume/abort, slow reader and incomplete closure. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-DATA resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-DATA created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Track upload IDs, abort multipart and reconcile fenced eligible orphans while preserving holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-API

**Stage / owner:** prototype; svc-api (accountable owner open). **Prerequisites:** G1-DIR, G1-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation.

**Acceptance and evidence:** Version requests/errors and verify streaming cancellation and current authorization. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-API resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-API created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches, credentials and configuration; independently check revocation. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-JOB

**Stage / owner:** prototype; svc-jobs (accountable owner open). **Prerequisites:** G1-API. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation.

**Acceptance and evidence:** Bounded isolated hook uses mediated candidate-scoped delegation without provider credentials or ref privilege; demonstrate timeout, trap, cancellation and stale evidence denial. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-JOB resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-JOB created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Cancel attempts and settle or reconcile external effects before revoking grants. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-PROJ

**Stage / owner:** prototype; svc-projection (accountable owner open). **Prerequisites:** G1-API, G1-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin.

**Acceptance and evidence:** Isolated consumer checkpoints, detects duplicate/gap, reconciles ambiguous effects and reauthorizes protected pins. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-PROJ resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-PROJ created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Record high-water and drain or demonstrate replay; reconcile ambiguous effects and retire test sink. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-REC

**Stage / owner:** prototype; svc-recovery (accountable owner open). **Prerequisites:** G1-PROJ, G1-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event.

**Acceptance and evidence:** Exercise tombstone, new hold/pin, delete-before-ack and isolated restore closure/event position. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-REC resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-REC created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Preserve holds and verified checkpoints, reconcile delete receipts and independently verify eligible removal. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-NATIVE

**Stage / owner:** prototype; companion-native (accountable owner open). **Prerequisites:** G1-DATA, G1-API. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage.

**Acceptance and evidence:** Qualify first CLI/SDK path and native transaction and staging fixtures separately. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-NATIVE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-NATIVE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches and credentials, preserve sanitized fixture and revoke test configuration. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-ASSURE

**Stage / owner:** prototype; svc-authority (accountable owner open). **Prerequisites:** G1-JOB, G1-REC, G1-NATIVE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Use actual producers and consumers to verify hook denial, saga, duplicate/gap, deletion race and isolated restore across G1 roles. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-ASSURE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-ASSURE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-RET0

**Stage / owner:** prototype; svc-directory (accountable owner open). **Prerequisites:** G1-ASSURE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** After saga and client acceptance retire PoC singleton and synthetic caller identity, expire grants, preserve sanitized evidence and verify eligible data removal. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-RET0 resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-RET0 created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G1-EXIT

**Stage / owner:** prototype; svc-authority (accountable owner open). **Prerequisites:** G1-RET0. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G1-EXIT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G1-EXIT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-BOOT

**Stage / owner:** mvp; svc-api (accountable owner open). **Prerequisites:** G1-EXIT. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-BOOT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-BOOT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-AUTH

**Stage / owner:** mvp; svc-authority (accountable owner open). **Prerequisites:** G2-BOOT. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery.

**Acceptance and evidence:** Verify reviewed publication, current policy, required checks and applicable attested input commits, code revision and run identity. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-AUTH resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-AUTH created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile partial authority changes and preserve receipts, audit, outbox and holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-DIR

**Stage / owner:** mvp; svc-directory (accountable owner open). **Prerequisites:** G2-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant.

**Acceptance and evidence:** Demonstrate tenant isolation and scoped repair of incomplete saga. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-DIR resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-DIR created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile reservations and mappings; retain audit and stable-ID receipts. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-DATA

**Stage / owner:** mvp; companion-data (accountable owner open). **Prerequisites:** G2-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc.

**Acceptance and evidence:** Qualify selected native/provider versions or materialization; import registers candidate, export reads existing authorized pin and writes no candidate/ref. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-DATA resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-DATA created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Track upload IDs, abort multipart and reconcile fenced eligible orphans while preserving holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-API

**Stage / owner:** mvp; svc-api (accountable owner open). **Prerequisites:** G2-DIR, G2-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation.

**Acceptance and evidence:** Qualify selected SDK/HTTP; direct grants, filtering, S3 and Iceberg have separate gates. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-API resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-API created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches, credentials and configuration; independently check revocation. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-JOB

**Stage / owner:** mvp; svc-jobs (accountable owner open). **Prerequisites:** G2-API, G2-DATA. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation.

**Acceptance and evidence:** Qualify selected diff, merge, forge and import/export jobs; re-fetch source and bind exact candidate/base/generation/policy. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-JOB resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-JOB created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Cancel attempts and settle or reconcile external effects before revoking grants. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-PROJ

**Stage / owner:** mvp; svc-projection (accountable owner open). **Prerequisites:** G2-API, G2-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin.

**Acceptance and evidence:** Prove durable replay, current authorization for results/counts/facets/previews, and sink outcome/checkpoint before acknowledgement. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-PROJ resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-PROJ created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Record high-water and drain or demonstrate replay; reconcile ambiguous effects and retire test sink. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-REC

**Stage / owner:** mvp; svc-recovery (accountable owner open). **Prerequisites:** G2-PROJ, G2-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event.

**Acceptance and evidence:** Operate qualified guarded GC and isolated restore; read-only mirror has separate gate. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-REC resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-REC created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Preserve holds and verified checkpoints, reconcile delete receipts and independently verify eligible removal. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-NATIVE

**Stage / owner:** mvp; companion-native (accountable owner open). **Prerequisites:** G2-API, G2-DATA. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage.

**Acceptance and evidence:** Qualify selected native service/client profiles; mount and CSI remain separate gates. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-NATIVE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-NATIVE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches and credentials, preserve sanitized fixture and revoke test configuration. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-CORE

**Stage / owner:** mvp; svc-authority (accountable owner open). **Prerequisites:** G2-JOB, G2-REC, G2-NATIVE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Use actual G2 callers/jobs to verify reviewed publication, restricted access, immutable pins, import/export, replay and isolated restore. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-CORE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-CORE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-GRANT

**Stage / owner:** mvp; svc-api (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Qualify each caller/credential/adapter scope, object/action/revision, expiry, issuance audit and wrong-scope denial; direct raw grants forbidden for restricted columns. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-GRANT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-GRANT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-FILTER

**Stage / owner:** mvp; svc-api (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Demonstrate qualified filtering before release and register output as governed copy; raw/direct access stays denied. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-FILTER resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-FILTER created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-S3

**Stage / owner:** mvp; svc-api (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Qualify only declared SigV4 operation subset with allowed/denied and pin behavior. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-S3 resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-S3 created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-ICE

**Stage / owner:** mvp; svc-api (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Qualify only declared catalog and engine operations with pinned visibility. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-ICE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-ICE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-MOUNT

**Stage / owner:** mvp; companion-native (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Qualify selected mount platform, pinned cache behavior, revocation and recovery. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-MOUNT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-MOUNT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-CSI

**Stage / owner:** mvp; companion-native (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Qualify selected CSI platform, credential rotation, pin/cache and node recovery independently. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-CSI resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-CSI created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-MIRROR

**Stage / owner:** mvp; svc-recovery (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Use two independent stores; event before bytes serves prior verified authorized position with lag until contiguous closure; read-only mirror grants no writer authority. Alternatively record explicit deferral with negative configuration evidence: no deployment, binding, privilege or advertised capability, plus owner and reopening evidence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-MIRROR resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-MIRROR created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-RET1

**Stage / owner:** mvp; svc-projection (accountable owner open). **Prerequisites:** G2-CORE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** After replacement checkpoint replay and settlement, retire Prototype executor, relay/polling, issuer/grants, isolated restore namespace and eligible copies; retain holds. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-RET1 resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-RET1 created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G2-EXIT

**Stage / owner:** mvp; svc-authority (accountable owner open). **Prerequisites:** G2-RET1, G2-GRANT, G2-FILTER, G2-S3, G2-ICE, G2-MOUNT, G2-CSI, G2-MIRROR. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G2-EXIT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G2-EXIT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-BOOT

**Stage / owner:** production; svc-api (accountable owner open). **Prerequisites:** G2-EXIT. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify account/tier, isolated state, documented self-service grants and separate actors; provision identity, private storage, authority, Worker/bindings and only stage-specific dependencies in order. Record inventory and readback. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-BOOT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-BOOT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-AUTH

**Stage / owner:** production; svc-authority (accountable owner open). **Prerequisites:** G3-BOOT. **Requirements:** GUD-02–05,09,19,22. **Decisions:** D1 D2. **Contracts:** int-command int-evidence int-event int-recovery.

**Acceptance and evidence:** Rehearse compatible migration of refs, generations, receipts, policy, pins, holds and sequence with one fenced writer. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-AUTH resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-AUTH created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile partial authority changes and preserve receipts, audit, outbox and holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-DIR

**Stage / owner:** production; svc-directory (accountable owner open). **Prerequisites:** G3-AUTH. **Requirements:** GUD-01. **Decisions:** D1 D2. **Contracts:** int-tenant.

**Acceptance and evidence:** Verify capacity, isolation and recovery before changing placement. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-DIR resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-DIR created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile reservations and mappings; retain audit and stable-ID receipts. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-DATA

**Stage / owner:** production; companion-data (accountable owner open). **Prerequisites:** G3-AUTH. **Requirements:** GUD-02,14–17,28. **Decisions:** D1 D3. **Contracts:** int-stage int-pin int-gc.

**Acceptance and evidence:** Prove independent-reader two-table behavior for each admitted profile and provider/engine-specific storage. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-DATA resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-DATA created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Track upload IDs, abort multipart and reconcile fenced eligible orphans while preserving holds. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-API

**Stage / owner:** production; svc-api (accountable owner open). **Prerequisites:** G3-DIR, G3-DATA. **Requirements:** GUD-10–14,20–21. **Decisions:** D6. **Contracts:** int-command int-stage int-pin int-delegation.

**Acceptance and evidence:** Verify admitted profiles and version skew; placement changes require evidence and preserve authority. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-API resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-API created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches, credentials and configuration; independently check revocation. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-JOB

**Stage / owner:** production; svc-jobs (accountable owner open). **Prerequisites:** G3-API, G3-DATA. **Requirements:** GUD-06–09,19,28. **Decisions:** D4. **Contracts:** int-evidence int-stage int-delegation.

**Acceptance and evidence:** Qualify each admitted job under load, outage, retry and replay. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-JOB resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-JOB created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Cancel attempts and settle or reconcile external effects before revoking grants. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-PROJ

**Stage / owner:** production; svc-projection (accountable owner open). **Prerequisites:** G3-API, G3-AUTH. **Requirements:** GUD-18–19,22. **Decisions:** D2. **Contracts:** int-event int-pin.

**Acceptance and evidence:** Exercise retention-loss recovery and rebuild per admitted sink; optional transport never owns sequence. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-PROJ resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-PROJ created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Record high-water and drain or demonstrate replay; reconcile ambiguous effects and retire test sink. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-REC

**Stage / owner:** production; svc-recovery (accountable owner open). **Prerequisites:** G3-PROJ, G3-DATA. **Requirements:** GUD-23–25. **Decisions:** D7. **Contracts:** int-gc int-recovery int-event.

**Acceptance and evidence:** Measure GC/recovery limits and test writer fence, new epoch and reverse handoff; uncertain fence pauses writes. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-REC resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-REC created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Preserve holds and verified checkpoints, reconcile delete receipts and independently verify eligible removal. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-NATIVE

**Stage / owner:** production; companion-native (accountable owner open). **Prerequisites:** G3-API, G3-DATA. **Requirements:** GUD-10–13,15–17,26–27. **Decisions:** D3 D5. **Contracts:** int-command int-pin int-stage.

**Acceptance and evidence:** Prove native–Workers parity per admitted profile; runtime compares paired workloads. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-NATIVE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-NATIVE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Remove test pins, caches and credentials, preserve sanitized fixture and revoke test configuration. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-ENGINE

**Stage / owner:** production; companion-data (accountable owner open). **Prerequisites:** G3-DATA, G3-API, G3-NATIVE. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Demonstrate independent-reader two-table evidence and provider/engine-specific behavior for each admitted table profile. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-ENGINE resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-ENGINE created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-RUNTIME

**Stage / owner:** production; companion-native (accountable owner open). **Prerequisites:** G3-JOB, G3-PROJ, G3-REC, G3-NATIVE. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Run version-pinned paired tests of admitted roles with correctness/security vetoes, preregistered budgets and scoped measurements; all Wasm Rust. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-RUNTIME resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-RUNTIME created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-CUT

**Stage / owner:** production; svc-recovery (accountable owner open). **Prerequisites:** G3-ENGINE, G3-RUNTIME. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Exercise isolated two-store closure, metadata, receipts/audit/event high-water and old-writer fence before new epoch; verify reverse handoff after admissions. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-CUT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-CUT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-RET2

**Stage / owner:** production; svc-recovery (accountable owner open). **Prerequisites:** G3-CUT. **Requirements:** See linked canonical stage and prerequisite role tasks. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** After verified cutover and reverse-handoff obligations, retire temporary adapters, migration routes and old-writer credentials; preserve held and external copies. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-RET2 resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-RET2 created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.

## G3-EXIT

**Stage / owner:** production; svc-authority (accountable owner open). **Prerequisites:** G3-RET2. **Requirements:** GUD-27. **Decisions:** D1–D7 as applicable. **Contracts:** See linked canonical contracts and prerequisite role tasks.

**Acceptance and evidence:** Verify all stage prerequisites and exact revision/environment acceptance receipts, usable self-service path, denied cases and cleanup records; preserve pending gates. Evidence is future and must name artifact revision, environment, configuration, fixture, observed result and verifier.

**Before:** Inventory G3-EXIT resources, leases/holds, scoped grants, prior state, rollback and expected cleanup receipt; assign owner and independent verifier.

**During:** Track G3-EXIT created identities, copies and attempts; stop on lost authorization, verification or fencing; record exact revision, environment, configuration and fixture.

**After:** Reconcile receipts and external effects, preserve holds, retire eligible temporary grants/resources and independently verify existence and denial separately. Revoke temporary grants, reconcile IaC and independently read back resource existence and permission separately; record unobservable retention.
