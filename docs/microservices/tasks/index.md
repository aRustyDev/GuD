# GUD task graph

**Future work; no implementation or execution is claimed.** The independent Phase 10 whole-task-set design review passed at `f2bf18a44122a214bc7c8b7503436f9bf16057a1` (phase-10-review-04); the manifest phase envelope is a historical in-progress snapshot, and final corpus review remains pending. [Authoritative task manifest](manifest.json) · [Task records](records.md) · [Canonical stages](../stages/canonical/index.md) · [Worker specs](../worker-specs/index.md) · [Contract register](../worker-specs/contracts.md) · [Features](../../design/features.md) · [Decisions](../../design/decisions.md) · [BDD](../../design/bdd/index.md) · [Governance](../data-governance/index.md). Baseline `9f606ba658abd8d625a745663566241ca212e22f`. Owners and original issues are open. All Wasm is Rust; no Support, quota exception, private enablement or provider-only recovery/disposal is assumed. Optional gates can pass only by scoped proof or explicit deferral with disabled/no-binding/no-privilege/no-advertising evidence and reopening criteria.

## Role and decision crosswalk

| Role | Requirements | Decisions | Contracts | Records |
| --- | --- | --- | --- | --- |
| svc-directory | GUD-01 | D1 D2 | int-tenant | [poc](records.md#g0-dir), [prototype](records.md#g1-dir), [mvp](records.md#g2-dir), [production](records.md#g3-dir) |
| svc-authority | GUD-02–05,09,19,22 | D1 D2 | int-command int-evidence int-event int-recovery | [poc](records.md#g0-auth), [prototype](records.md#g1-auth), [mvp](records.md#g2-auth), [production](records.md#g3-auth) |
| companion-data | GUD-02,14–17,28 | D1 D3 | int-stage int-pin int-gc | [poc](records.md#g0-data), [prototype](records.md#g1-data), [mvp](records.md#g2-data), [production](records.md#g3-data) |
| svc-api | GUD-10–14,20–21 | D6 | int-command int-stage int-pin int-delegation | [poc](records.md#g0-api), [prototype](records.md#g1-api), [mvp](records.md#g2-api), [production](records.md#g3-api) |
| svc-jobs | GUD-06–09,19,28 | D4 | int-evidence int-stage int-delegation | [poc](records.md#g0-job), [prototype](records.md#g1-job), [mvp](records.md#g2-job), [production](records.md#g3-job) |
| svc-projection | GUD-18–19,22 | D2 | int-event int-pin | [poc](records.md#g0-proj), [prototype](records.md#g1-proj), [mvp](records.md#g2-proj), [production](records.md#g3-proj) |
| svc-recovery | GUD-23–25 | D7 | int-gc int-recovery int-event | [poc](records.md#g0-rec), [prototype](records.md#g1-rec), [mvp](records.md#g2-rec), [production](records.md#g3-rec) |
| companion-native | GUD-10–13,15–17,26–27 | D3 D5 | int-command int-pin int-stage | [poc](records.md#g0-native), [prototype](records.md#g1-native), [mvp](records.md#g2-native), [production](records.md#g3-native) |

GUD-27 also applies to every BOOT and EXIT and G3-RUNTIME. D1 is covered by AUTH/DATA, D2 by AUTH and integration gates, D3 by DATA/NATIVE/ENGINE, D4 by JOB/CORE, D5 by NATIVE/RUNTIME, D6 by API/GRANT/FILTER, and D7 by REC/MIRROR/CUT. Features GUD-01–28 map to the role rows and linked requirements; no two-object result establishes native, S3, CSI or two-table conformance.

## Graph and shared tasks

The JSON manifest is the sole dependency authority. Links below navigate its 55 tasks; prerequisites are reproduced in each record for reading. G0/G1/G2/G3 mean PoC/Prototype/MVP/Production. Seven reviewed first exercises: G0-DATA local int-stage fixtures followed by the first integrated API → adapter int-stage round trip at G0-API and G0-EXIT; G0-REC int-gc, G1-JOB mediated int-delegation, G1-PROJ int-pin, G1-REC int-recovery and int-event, G1-NATIVE int-stage. Integrated gates require actual producers and consumers.

### G0

[G0-BOOT](records.md#g0-boot), [G0-NATIVE](records.md#g0-native), [G0-AUTH](records.md#g0-auth), [G0-DIR](records.md#g0-dir), [G0-DATA](records.md#g0-data), [G0-API](records.md#g0-api), [G0-JOB](records.md#g0-job), [G0-PROJ](records.md#g0-proj), [G0-REC](records.md#g0-rec), [G0-EXIT](records.md#g0-exit)

### G1

[G1-BOOT](records.md#g1-boot), [G1-AUTH](records.md#g1-auth), [G1-DIR](records.md#g1-dir), [G1-DATA](records.md#g1-data), [G1-API](records.md#g1-api), [G1-JOB](records.md#g1-job), [G1-PROJ](records.md#g1-proj), [G1-REC](records.md#g1-rec), [G1-NATIVE](records.md#g1-native), [G1-ASSURE](records.md#g1-assure), [G1-RET0](records.md#g1-ret0), [G1-EXIT](records.md#g1-exit)

### G2

[G2-BOOT](records.md#g2-boot), [G2-AUTH](records.md#g2-auth), [G2-DIR](records.md#g2-dir), [G2-DATA](records.md#g2-data), [G2-API](records.md#g2-api), [G2-JOB](records.md#g2-job), [G2-PROJ](records.md#g2-proj), [G2-REC](records.md#g2-rec), [G2-NATIVE](records.md#g2-native), [G2-CORE](records.md#g2-core), [G2-GRANT](records.md#g2-grant), [G2-FILTER](records.md#g2-filter), [G2-S3](records.md#g2-s3), [G2-ICE](records.md#g2-ice), [G2-MOUNT](records.md#g2-mount), [G2-CSI](records.md#g2-csi), [G2-MIRROR](records.md#g2-mirror), [G2-RET1](records.md#g2-ret1), [G2-EXIT](records.md#g2-exit)

### G3

[G3-BOOT](records.md#g3-boot), [G3-AUTH](records.md#g3-auth), [G3-DIR](records.md#g3-dir), [G3-DATA](records.md#g3-data), [G3-API](records.md#g3-api), [G3-JOB](records.md#g3-job), [G3-PROJ](records.md#g3-proj), [G3-REC](records.md#g3-rec), [G3-NATIVE](records.md#g3-native), [G3-ENGINE](records.md#g3-engine), [G3-RUNTIME](records.md#g3-runtime), [G3-CUT](records.md#g3-cut), [G3-RET2](records.md#g3-ret2), [G3-EXIT](records.md#g3-exit)

## Phased roadmap

The proposed [delivery roadmap](../roadmap/index.md) derives milestones from the reviewed task graph.
