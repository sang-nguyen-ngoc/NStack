---
name: execute-tests
description: Run authorized tests with verified prerequisites, safe scheduling and evidence for every attempt.
disable-model-invocation: true
user-invocable: true
---

# K10 Execute tests

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Return execution requests to [O01](../orchestrate/SKILL.md) for [W05](../orchestrate/playbooks/test-execution.md). Direct use ends with the requested run outcome and handoffs. O01 reads this definition for authorized workflow stages. Execution grants no code changes, quarantine or attachment.

## Before each run

Confirm the current project, target, environment, account, permitted actions and restrictions through X01 and B01. Check [K09](../select-tests/SKILL.md) membership, exclusions, actual execution grant and whole-suite gate. Verify the exact artifact, runner, command, effective configuration and capabilities under B05. Prefer sufficient native runner controls. Inspect implicit selection, hooks, retries, timeouts, setup, teardown and all possible effects. Check actual controls and evidence. Installation or a past success cannot establish readiness.

Require [B03](../orchestrate/policies/data-safety.md) and [K08](../manage-data/SKILL.md) for ownership and verified individual preconditions. Require [B04](../orchestrate/policies/execution-safety.md) admission for actual scheduling and conflicts. Confirm independent expectations, observable outcomes, proof access and evidence requirements with [K07](../verify/SKILL.md). Verify the evidence path can safely preserve required records and diagnostics. Hold any dependent execution with missing or uncertain mandatory conditions. Recheck changes before proceeding.

Before uncertain effects prepare B06 pending identity with B02. Use the project runner with established settings. Verify actual selection, execution timing and retry behavior against current control evidence before relying on it. Prefer headless execution. Justify interactive diagnostics and check their scope. Preserve configuration and target state outside permitted operations. Never change settings, expectations, assertions, skips or retries to obtain a pass.

## Wait and retry safely

Poll observable conditions with bounded configurable timeouts appropriate to the operation. Record the condition and timeout outcome. Retry an operation only with evidence that repetition is safe. Reconcile actual effects before repeating a state change. A transport timeout can follow a committed write. Polling and operation retries are distinct from rerunning a test.

## Automatic diagnostic rerun

At failure intake from W05 or W06, apply DEC-03 to the currently failed individual test. Check the original failure and all runner attempts across handoffs. Never restart the allowance on entry to W06. Preserve the original failure and evidence first. Check that the allowance remains unused for this failure. Hold execution for read-only requests, missing authority, bypassable controls, invalid setup or unresolved effects. Before investigation automatically rerun that test once only when all checks hold.

1. Establish a reliable estimate of test execution duration, excluding setup and teardown. Use the applicable configured limit from X01. Defaults are **two minutes for isolated tests** and **five minutes for sequential tests**. The estimate must be at or below the limit. Investigate conflicting classification or configuration before deciding.
2. Verify or safely restore valid individual preconditions through K08. Confirm the test can repeat alone without replaying another test or relying on earlier effects.
3. Confirm safe repeatability, current authority, isolation, scheduling and evidence capture. Verify the runner targets only the failed test. Check how the runner accounts for every attempt before starting. A runner retry consumes the single allowance and must meet the same conditions. Hold execution if the runner can bypass those conditions or multiply retries. Never repeat the containing suite under this allowance.

Record actual runner retries and any violations under B01. Record the estimate, basis, classification, threshold, precondition checks, safety evidence and decision. If an automatic rerun has already occurred, preserve it and proceed to investigation. Investigate first for unknown or unreliable duration, excess duration, unsafe repetition, missing individual setup or uncertain retry controls. Hold the affected path when investigation is unavailable. Setup failures, invalid results and unknown interrupted effects require resolution before any dependent repetition.

Compare meaningful signatures against the original failure. Ignore incidental timestamps and generated IDs.

- **Matching signatures** indicate persistent failure. Investigate a common cause.
- **Different signatures** require investigation of both failures before another rerun.
- **Retry pass** indicates intermittency. Preserve the failure and require investigation.

Return failures to O01 for K06/W06. Hold dependent conclusions and further runs until required investigation is complete. Later diagnostic or correction-validation runs require a specific investigative purpose, such as testing a hypothesis or following new evidence. Apply the same authority, readiness and safety checks. The automatic limit imposes no lifetime cap. Never repeat to seek a pass. Quarantine requires owner approval, justification and visible reporting.

## Preserve outcomes

Use [B02](../orchestrate/policies/evidence.md) for the actual selection, target, command or mechanism, configuration identity, attempts, timings, process state, observations and limitations. Record expected and actual behavior, signatures, relevant logs and diagnostics. Protect sensitive values. Keep every attempt and original evidence before cleanup. Use K08 for cleanup and residue. Confirm required proof remains accessible afterward. Reconcile interruptions through B06 and K13 before replay or compensation.

Distinguish first pass, retry pass, persistent or other failure, skipped, unexecuted, blocked, quarantined, interrupted, inconclusive and invalid results. Separate setup, execution and cleanup outcomes. Failed prerequisites or unreliable verification invalidate affected results. Report unknown measurements and missing evidence explicitly. Use K07 to link actual consumed inputs to each attempt. Compare actual membership with the intended set. Account for exclusions and untested behavior. A runner pass alone proves neither application correctness nor automation adequacy. Return evidence and limits to O01 for independent assessment and reporting handoff.

## Example invocations

`/nstack:execute-tests run the approved refund regression selection in staging within the current grant and return all attempts and cleanup outcomes`
