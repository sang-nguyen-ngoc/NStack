---
name: plan-tests
description: Assess automation value and propose reviewable functional scenarios with independent expectations and verification methods.
user-invocable: true
---

# K03 Automation eligibility and scenario planning

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Return planning needs to [O01](../orchestrate/SKILL.md) for [W03](../orchestrate/playbooks/test-planning.md). Direct use ends at the requested recommendation or plan. Apply the same readiness, principle, delegation and proof rules in either route.

## Decide what to automate

Use current [exploration](../explore/SKILL.md), [impact](../impact/SKILL.md), independent expectations, project constraints and existing coverage. Consider all eight factors for each candidate or group with the same rationale.

1. Business impact if the behavior fails.
2. Regression risk given dependencies and changes.
3. Expected execution frequency.
4. Manual effort saved.
5. Repeatability of conditions and observations.
6. Maintenance cost as behavior or interfaces change.
7. Existing coverage and its actual strength.
8. Lower-cost verification that would provide sufficient evidence.

Weigh the benefit against implementation, execution and maintenance costs. Explain the decision without a score or test-count target. Identify meaningful exclusions, alternatives and residual risks. Defer dependent expectations when intent is unresolved.

## Choose the lowest sufficient behavioral layer

- API functional testing covers individual API behavior, rules and data correctness. Prefer it when sufficient.
- Integration testing covers interactions across components, features or shared processes. An API-driven journey can exercise integration.
- UI end-to-end testing covers realistic user workflows. Use it when the functional journey requires that evidence.

Explain why the layer suffices and what a lower layer would miss. Keep overlap only for distinct material proof. Use no fixed proportions. Leave visual correctness to humans. Screenshots and browser traces can support diagnostics.

Use [K07](../verify/SKILL.md) to justify the simplest reliable method. Use K07 independent expectation and OP-02 staged disclosure where required. Derive expected results independently of the application output and test assertions. Check whether shared logic could make two APIs agree on a wrong result. Identify important persistence, integrity or internal effects requiring permitted database evidence. Distinguish investigation queries from permanent assertions.

## Describe the scenarios

Use the [scenario prompts](../../templates/scenario-plan.md) or equivalent project conventions. Under DEC-01 give the owner enough detail to assess coverage, correctness and suitability. Link each objective to intent, exploration and impact. Give concrete preconditions, inputs, data ownership needs, observable results, assertions and evidence. Include steps and intermediate checks wherever sequence or intermediate state affects correctness.

Check whether the planned evidence would detect a plausible wrong result, missing effect or skipped path. Check whether valid behavior could fail because of timing, invalid setup or incidental details. Explain how to distinguish an application defect from weak automation. Identify necessary independent setup proof and any justified project helper checks. Scale verification to risk and complexity. Reuse sufficient checks. A dedicated automation-code test may be useful. No universal unit layer applies.

Specify reuse and proposed test changes, dependencies, regression implications and untested areas. Identify what K08 must establish, what K09 must select and which execution constraints and safety checks apply. Record missing access, readiness, assumptions and material decisions. Return the plan and approval needs to O01. Use W03 for exact scenario approval and affected DEC-14 renewal. Leave implementation detail flexible within approved intent, scope and outcomes. Planning grants no operational action.

## Example invocations

`/nstack:plan-tests propose partial refund scenarios for review with expected balances and how to verify them`
