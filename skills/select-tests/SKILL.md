---
name: select-tests
description: Resolve executable tests for intended behavior and justified regression using the current project inventory.
user-invocable: true
---

# K09 Select tests

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Use [O01](../orchestrate/SKILL.md) for coordination. A direct selection ends with resolved test identities, constraints and gaps. Use [W05](../orchestrate/playbooks/test-execution.md) for execution requests. Selection grants no run, mutation or coverage change.

## Resolve membership

Read [B04](../orchestrate/policies/execution-safety.md) for selection constraints and [B03](../orchestrate/policies/data-safety.md) for any stateful checks. Use X01 to establish the actual project, revision, runner, configuration and suite definitions. Check the requested intent, [K01](../explore/SKILL.md) findings, [K02](../impact/SKILL.md) impact proposal and [K03](../plan-tests/SKILL.md) scenario coverage and approval where applicable. For existing tests use current authorized behavior and independent expectations. Return missing intent or material changes to O01. Require affected reapproval through W03 under DEC-14 before changing scenarios, layers, criteria or coverage.

Inspect actual tests, assertions, dependencies and preconditions. Use [K07](../verify/SKILL.md) for applicable independent proof of coverage claims. Match behavior, relevant paths and expected outcomes to executable test identities, including applicable parameter cases. Check project selectors, tags, filters, suite membership, defaults and exclusions against the runner's actual capabilities. Verify what the selection resolves to. A filename or label alone cannot establish coverage. Check B05 before any operational listing or probe.

Keep four dimensions independent. Support selection by each and by combinations through project mechanisms.

- **Layer** covers API behavior, integration across features or E2E user journeys through the UI. Classify by behavior. An API call can exercise integration. E2E describes scope. Prefer the lowest sufficient layer. Flag redundant checks and gaps without changing approved coverage.
- **Suite** distinguishes smoke and regression. Smoke is a small fast subset of regression covering essentials. Use no fixed count or duration.
- **Execution constraint** identifies parallel or serial tests and the reason for each exception.
- **Functional domain** identifies the features and business rules covered.

Allow multiple applicable classifications. Check combinations for contradictions. Send resource and ordering constraints to B04 and required state to [K08](../manage-data/SKILL.md). Record missing, ambiguous, disabled, quarantined, unsuitable and unselectable coverage. Hold unresolved membership and conflicting execution. Check the project mechanism can select the exact set without broadening scope. Report gaps without inventing tags or silently substituting tests.

## Bound regression

Include new and modified tests for verification. Under DEC-07 select sufficient additional tests by demonstrated technical and functional impact. Cover directly affected behavior, cross-feature dependencies, approved shared changes and new impact found during investigation. Avoid needless repetition. A large subset can remain targeted regardless of count or percentage. Consider equivalence after authorized refactoring and affected features after owner-initiated reconciliation. Refer comprehensive review to W10 when explicitly requested.

Recheck actual scope against B01 before each expansion. Compare resolved membership with the actual entire regression suite, including the union of selections. If all are needed, explain why. Require [B01](../orchestrate/policies/authority.md) owner approval or a valid defined prior workflow grant for that whole-suite run. A release or schedule grants nothing. Hold the full run when uncovered. Reassess the union after each change. Keep independently justified authorized targeted work available.

Return selected identities, project selection mechanism, classification, behavior mapping, rationale, constraints, dependencies, exclusions, untested areas and grant needs. Distinguish proposed, resolved and executed scope. [K10](../execute-tests/SKILL.md) records actual execution.

## Example invocations

`/nstack:select-tests map the approved refund scenarios to executable tests and list missing coverage without running anything`

`/nstack:select-tests identify the smoke tests for checkout and explain which require serial execution`
