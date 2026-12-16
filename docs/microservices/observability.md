# gud · Worker observability

[Roadmap](roadmap/index.md) · [Work and dependencies](tasks/records.md) · [Signals and flows](data-governance/data-flows.md) · [Operating boundaries](data-governance/permissions.md) · [Decisions](adr/index.md) · [Worker scope](worker-specs/index.md)

<a id="dec-obs-v1"></a>
## Decision and scope

Use G0–G3 receipts to verify stable pins, object identity and one ordered event on lost reply. Separate native clients from deployed adapters. Requalify each conditional protocol and runtime independently. No raw repository paths, object keys or delegated credentials in diagnostics.

OBS-v1 governs development acceptance. Existing authorization, audit, telemetry custody, rollback and release decisions still apply. Each matrix cell is a task for the owner of the linked work. Assign any open owner before dispatch. It inherits the operation test below, its source task dependencies, the stage checks and the cleanup rules. No cell records a completed test.

<a id="task-observe"></a>
## Worker and stage tasks

Read across a row for the dependent work. After the named operation works, run its check before refinement and attach the result to the stage exit. The linked work identifies the scope to exercise, including when the source task also owns the exit. The observation precedes sign-off and never waits on that sign-off.

**L** local Worker eligible for a local proof. **H** hosted Worker proof required. **E** embedded in the serving host, with a distinct operation and host evidence. **F** synthetic or oracle fixture only. **X** external companion with boundary evidence. **D** deferred, verify absence of the capability and grants. **C** conditional, verify disabled state or apply the full active checks. Use the source task to decide activation. Earlier hosted use always requires hosted proof, including fixtures deployed as Workers. An external or fixture designation never excuses an active serving Worker.

| Role | PoC | Prototype | MVP | Production |
| --- | --- | --- | --- | --- |
| [Directory](observability.md#sig-directory) | <a id="obs-directory-poc"></a>E · [G0-DIR](tasks/records.md#g0-dir) | <a id="obs-directory-prototype"></a>H · [G1-DIR](tasks/records.md#g1-dir) | <a id="obs-directory-mvp"></a>H · [G2-DIR](tasks/records.md#g2-dir) | <a id="obs-directory-production"></a>H · [G3-DIR](tasks/records.md#g3-dir) |
| [Authority](observability.md#sig-authority) | <a id="obs-authority-poc"></a>L · [G0-AUTH](tasks/records.md#g0-auth) | <a id="obs-authority-prototype"></a>H · [G1-AUTH](tasks/records.md#g1-auth) | <a id="obs-authority-mvp"></a>H · [G2-AUTH](tasks/records.md#g2-auth) | <a id="obs-authority-production"></a>H · [G3-AUTH](tasks/records.md#g3-auth) |
| [Data adapters in serving host](observability.md#sig-data) | <a id="obs-data-poc"></a>E · [G0-DATA](tasks/records.md#g0-data) | <a id="obs-data-prototype"></a>E · [G1-DATA](tasks/records.md#g1-data) | <a id="obs-data-mvp"></a>E · [G2-DATA](tasks/records.md#g2-data) | <a id="obs-data-production"></a>E · [G3-DATA](tasks/records.md#g3-data) |
| [API](observability.md#sig-api) | <a id="obs-api-poc"></a>L · [G0-API](tasks/records.md#g0-api) | <a id="obs-api-prototype"></a>H · [G1-API](tasks/records.md#g1-api) | <a id="obs-api-mvp"></a>H · [G2-API](tasks/records.md#g2-api) | <a id="obs-api-production"></a>H · [G3-API](tasks/records.md#g3-api) |
| [Jobs](observability.md#sig-jobs) | <a id="obs-jobs-poc"></a>D · [G0-JOB](tasks/records.md#g0-job) | <a id="obs-jobs-prototype"></a>H · [G1-JOB](tasks/records.md#g1-job) | <a id="obs-jobs-mvp"></a>H · [G2-JOB](tasks/records.md#g2-job) | <a id="obs-jobs-production"></a>H · [G3-JOB](tasks/records.md#g3-job) |
| [Projection](observability.md#sig-projection) | <a id="obs-projection-poc"></a>D · [G0-PROJ](tasks/records.md#g0-proj) | <a id="obs-projection-prototype"></a>H · [G1-PROJ](tasks/records.md#g1-proj) | <a id="obs-projection-mvp"></a>H · [G2-PROJ](tasks/records.md#g2-proj) | <a id="obs-projection-production"></a>H · [G3-PROJ](tasks/records.md#g3-proj) |
| [Recovery](observability.md#sig-recovery) | <a id="obs-recovery-poc"></a>E · [G0-REC](tasks/records.md#g0-rec) | <a id="obs-recovery-prototype"></a>H · [G1-REC](tasks/records.md#g1-rec) | <a id="obs-recovery-mvp"></a>H · [G2-REC](tasks/records.md#g2-rec) | <a id="obs-recovery-production"></a>H · [G3-REC](tasks/records.md#g3-rec) |
| [Native companions](observability.md#sig-native) | <a id="obs-native-poc"></a>F · [G0-NATIVE](tasks/records.md#g0-native) | <a id="obs-native-prototype"></a>X · [G1-NATIVE](tasks/records.md#g1-native) | <a id="obs-native-mvp"></a>X · [G2-NATIVE](tasks/records.md#g2-native) | <a id="obs-native-production"></a>X · [G3-NATIVE](tasks/records.md#g3-native) |

## Operation checks

For each active role, trace the normal path below to its owner-confirmed outcome. Inject the listed fault, remove it and repeat. Compare counters and timings for all three runs and explain every missing hop. For a disabled capability, use its source task to verify the activation prerequisite remains unmet, the route or trigger is closed and an attempted operation has no effect. For a fixture, record only the simulated scope.

| Role | Trace boundary | Fault and recovery check | Additional measurements |
| --- | --- | --- | --- |
| <a id="sig-directory"></a>Directory | tenant scope → repository mapping | Retry initialization and read one stable identity | duplicate initialization, mapping latency |
| <a id="sig-authority"></a>Authority | reference change → receipt and event | Lose reply and replay with a stale neighbor writer | rejected writers, revision conflicts |
| <a id="sig-data"></a>Data adapters in serving host | stage → immutable object verification | Interrupt transfer and retry without publishing a partial object | incomplete stages, staged age |
| <a id="sig-api"></a>API | request → pinned read | Advance the head and verify both original objects under an authorized pin | pin denials, read duration |
| <a id="sig-jobs"></a>Jobs | hook → scoped evidence | Expire a delegated candidate then retry with fresh authorization | expired jobs, retries |
| <a id="sig-projection"></a>Projection | event → consumer checkpoint | Inject a gap and duplicate, rebuild and verify ordered catch-up | gap count, consumer lag |
| <a id="sig-recovery"></a>Recovery | hold check → GC or restore | Acquire a new pin during deletion and verify restore closure | blocked deletes, restore delay |
| <a id="sig-native"></a>Native companions | client → mediated adapter | Interrupt a native client and recover the authorized transaction | client retries, transfer latency |

<a id="gate-observed"></a>
## OBS-v1 · Evidence before refinement

Apply **Working → Observed → Refined → Assured → Secured → Fine-tuned → Extended** to each feature increment, starting with the first functional Worker. Preserve minimum authorization and safe effects from the start. The operation owner can hand off partial work. Hold only the affected slice before refinement until an independent reviewer accepts its evidence. Continue unrelated work, containment, cleanup and repairs. A plan, configuration, CI pass or sampled trace alone earns no runtime credit.

### Acceptance by stage

| Stage | Required work and evidence, cumulative |
| --- | --- |
| PoC | Run a synthetic success, controlled failure and recovery through the real entrypoint or designated fixture. Inspect structured logs, the invocation trace and the role-specific counters or timings. Check redaction on both automatic and application capture. Record the local baseline, query procedure, runtime limits and gaps. |
| Prototype | Reproduce the operation across active boundaries, including retry, denial and duplicate handling where applicable. Verify the expected joins, durable effects and recovery. Require an isolated Cloudflare witness for every serving Worker, including hosts of embedded roles, before exit. Record queries, version, configuration, resource baseline, sampling, cost and missing spans. |
| MVP | Run the approved workload. Verify scoped dashboards, thresholds and alert delivery to the responsible operator, then recovery and clearing. Exercise telemetry loss and readiness pause with heartbeat still visible, restore the dependency and verify admission resumes. Approve retention, access, sampling and spend limits. |
| Production | Agree SLO population, numerator, denominator, window, missing-data treatment and error budget with the owner. Rehearse an incident, sink outage, canary stop and compatible rollback. Verify continuous collection, release comparisons, detection of missing signals, cost controls, retention and disposal. |

**First hosted use takes precedence.** Before the first deployed exercise, configure [Workers Logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/) and [Traces](https://developers.cloudflare.com/workers/observability/traces/) explicitly in the effective environment. During that exercise read both back and query [Workers Metrics](https://developers.cloudflare.com/workers/observability/metrics-and-analytics/) for the same script, version where available, environment and UTC interval. If a stage originally used local fixtures only, add a small authorized synthetic deployment after local correctness and before Prototype exit. Reuse the earliest safe bootstrap prerequisites without pulling forward pilot admission, live integrations or load tests. Missing authority or isolation leaves the hosted gate open.

### What to inspect

- **Logs.** Use allowlisted operation, role, environment, release, bounded outcome and reason, duration and a protected opaque correlation reference. Filter first by release and time, then by operation and outcome. Inspect a success and denial or fault and compare to the owning receipt. Scan automatic invocation records, exception fields, spans and exports with synthetic sentinels. Exclude credentials, raw identities, bearer material, URLs, query strings, bodies, private data and unfiltered errors. Disable unsafe capture before exercising the path.
- **Traces.** Start at ingress or the trigger. Inspect the binding, Durable Object, storage or provider call and terminal outcome. Record enqueue, receive, claim, durable commit, retry and acknowledgment separately where used. Link Queue and Workflow attempts by safe operation reference and attempt number across split traces. Verify both ends of shared paths against their own builds. Preserve ordering and duplicate suppression with independent receipts.
- **Metrics.** Report invocation and logical completion counts separately, errors by class, latency distribution in ms, CPU and memory scope, retries, dependency failures, heartbeat freshness, readiness reason and backlog age in seconds when relevant. Group by bounded role, operation and result, never raw IDs. Compare an idle baseline, injected fault and recovery. Missing data is unknown. Exact counts and product audit require durable records independent of sampled telemetry.
- **Local and Wasm.** Use [Local Explorer](https://developers.cloudflare.com/workers/local-development/local-explorer/) where supported, or capture equivalent local spans, structured events and test counters. Mark local CPU and memory proxies explicitly. For Rust/Wasm isolate module load, initialization, invocation, trap, host call and dependency time. Compare cold and warm requests. Record linear memory separately from whole-isolate evidence and state unavailable measurements. Keep existing runtime qualification gates.

### Access, exceptions and cleanup

1. **Before** the test, identify the candidate, scope, task, owner and independent reviewer. Inventory all bindings, telemetry readers, destinations, retention, sampling, cost ceiling, restoration steps and temporary resources. Prefer pinned OpenTofu/Terraform with scoped self-service CLI or dashboard steps. Use an environment-scoped reader distinct from the deployment identity. Demonstrate permitted lookup and denial outside scope. No dependency on Cloudflare Support or tickets.
2. **During** the test, use full trace sampling only for bounded, approved synthetic traffic where safe. Preserve stricter project restrictions and separately approved production rates. Stop on disclosure, scope drift, exceeded limits or uncertain effects. Quarantine and reconcile outstanding work before retrying. Keep the service safe when the sink is unavailable.
3. **After** the test, restore sampling and permissions, drain or fence remaining work, retire temporary resources, verify deletion or record approved retention with a custodian and deadline. Preserve only redacted evidence and reproducible query instructions. Recheck the baseline and revoked access.
4. **Restricted signals** require a security rationale, owner, independently approved substitute, positive and negative tests, linked result and review trigger. Use caller spans, safe counters or an independent probe when capture is prohibited. Never turn on a forbidden signal to satisfy this gate. Unavailable signals without approved substitutes remain open.
5. **Handoff** the tested commit, config identity, actual environment, window, role, operation, three signal verdicts, success, failure, recovery, correlation and redaction results, stage checks, gaps, cleanup and evidence links. Recheck changed code, bindings, runtime, instrumentation and affected callers or consumers. Carry forward unaffected evidence only with a linked review of impact and matching scope. No previous pass automatically qualifies another consumer or environment.
