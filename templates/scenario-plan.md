# Scenario plan

Use these prompts with [K03](../skills/plan-tests/SKILL.md) and [W03](../skills/orchestrate/playbooks/test-planning.md). Adapt the presentation to the project. State shared facts once and reference their evidence. Include the detail needed to review each decision.

## Scope and basis

- Feature, target, objective and boundaries
- Requirements and independent expectation sources
- Exploration findings, confidence and unresolved intent
- Affected journeys, risks, existing coverage and relevant gaps
- Shared assumptions, dependencies and readiness limits

## Proposed scenarios

Repeat for each scenario or group with a common rationale.

**Scenario and objective**

Identify the behavior, requirement and impact finding.

**Automation decision**

Explain value, cost, reuse or proposed test changes. Identify the regression risk addressed.

**Conditions and data**

Describe actor, starting state, inputs, ownership, setup proof and any isolation or cleanup needs.

**Behavior and expected outcomes**

Give the action and independently justified observable result. Include material order, intermediate states and relevant side effects.

**Planned verification**

Give the lowest sufficient layer, method, observations and assertions. Explain what error they would detect and what could mislead the check.

**Limits**

Identify dependencies, open questions, affected expectations and untested paths.

## Coverage and decisions

- Proposed regression scope and rationale. Record exclusions and reasons.
- Pending decisions and their consequences. Identify the affected portion of any revision and cite the reason and evidence.
- Approval status by portion. Start with proposed. Cite actual owner approval, revision, scope and conditions only when established. Link valid unchanged approvals.

Keep implementation status and actual execution evidence separate from the proposal and approval. Link later records if available. Completing this plan grants no authority.
