---
name: manage-data
description: Verify test prerequisites and manage authorized automation-owned data in the current environment.
disable-model-invocation: true
user-invocable: true
---

# K08 Manage test data

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Use [O01](../orchestrate/SKILL.md) for coordination. Apply [B03](../orchestrate/policies/data-safety.md) and [B04](../orchestrate/policies/execution-safety.md) before stateful discovery or effects. Direct use stops at the requested state check or authorized lifecycle operation. For a workflow stage O01 reads this definition under the current grant. A data request grants no test run or code change.

## Verify prerequisites

Take the required state and dependencies from the inquiry, approved scenario or concrete test. Resolve the actual target, access, ownership and interference risks. Discover the project's reusable setup, verification, recovery and cleanup mechanisms. Reuse sufficient project tools independent of NStack and private records. Check B05 suitability and usage scope. Distinguish an inspection from a probe with side effects.

Prefer API generation. Justify permitted database or stored procedure use when API setup is unavailable, impractical or unnecessarily costly. Before relying on reusable setup, require [K07](../verify/SKILL.md) and independent non-author A02 proof of intended-state correctness and reliability for the current mechanism. Use controlled prerequisites and an oracle independent of the generator. Check partial failure and recovery. For proof of the mechanism itself, use independently established starting state and an authorized evaluation. Require the applicable safety controls without assuming the result under evaluation. A successful setup call cannot prove the feature works.

Use lightweight checks of actual state on each use. Reuse current proof. Investigate unexpected setup failures and assess dependency changes for impact. Revalidate affected proof before reuse. Hold untrusted setup. If a safe project mechanism is missing, return the gap to O01 for K05/W04. Use approved engineering scope and independent proof before reliance.

## Establish independent state

1. Discover relevant records in the selected environment, including after a switch. Validate identity, ownership and actual values against the required state. Reuse valid persistent prerequisites and stable read-only references. Prevent tests from invalidating shared prerequisites.
2. Preserve evidence of unexpected absence, modification, staleness or conflict. Investigate and report origin, effect, affected dependents and uncertainty. Reconcile external changes before acting. Preserve newer changes and recheck ownership and safety at the point of mutation. Hold unresolved ownership or interference.
3. Before uncertain local or external effects prepare B06 pending identity with B02. Under B03 create necessary missing owned prerequisites. Restore invalid owned state only when safe. Where restoration is unsafe or impractical, establish a suitable replacement if permitted and safe. Record the reason and old and new identities. Avoid duplicates and uncontrolled accumulation. Recheck actual state and dependencies before use.
4. Establish only the temporary data needed by this execution. Track ownership, dependencies and cleanup responsibility. Verify the individual test can start without another test having run. Return the current precondition evidence, scope, confidence and limits to O01.
5. Fail fast if required state cannot be established. Identify setup, environment or dependency failure and stop dependent tests. Preserve diagnostics and return unexpected failures to O01 for K06/W06 investigation. Hold dependent tests until valid state is established. Continue unaffected authorized work.

## Reconcile and clean up

Recheck B03 ownership and B04 controls through cleanup. Preserve diagnostics under B02 before cleanup on success, failure or interruption. Separate valid persistent data, temporary residue and uncertain writes. Check actual state and active users before retry, compensation or cleanup. Use B06 and K13 for interrupted operations. Check for live work and reconcile state before treating anything as stale. Hold unresolved effects and dependent work. Never replay a write blindly.

Retain valid persistent prerequisites. Clean only safe owned temporary residue through the project mechanism within grants, business rules, dependencies and retention requirements. Verify the outcome. Report retained records and reasons, unresolved effects, cleanup failures, recovery obligations and evidence. Keep cleanup distinct from the test verdict.

## Example invocations

`/nstack:manage-data check whether the persistent refund account meets the approved preconditions in staging and report discrepancies without changing data`

`/nstack:manage-data reconcile the interrupted refund setup and clean up only its authorized temporary records where safe`
