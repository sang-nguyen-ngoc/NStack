---
name: explore
description: Investigate a functional requirement or user journey and compare observed application behavior with independent evidence of intent.
user-invocable: true
---

# K01 Feature exploration

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Return the exploration need to [O01](../orchestrate/SKILL.md) for [W01](../orchestrate/playbooks/feature-exploration.md). Direct use ends at the requested inquiry. Apply the same readiness, principle, delegation and proof rules in either route.

## Establish intent

Identify the feature, actors, permissions, user journeys, business rules, boundaries and relevant state. Use X01 to validate current requirements, specifications, interface contracts, project knowledge and prior engineering evidence. Cite their scope and currency. Reuse sound knowledge and check the current user's access independently. For setup discovery, inventory existing knowledge and mechanisms within actual read access. Route proposed capability probes through B05 evaluation.

For each material behavior, derive the expectation from authoritative requirements, confirmed owner intent, business rules or an independent calculation. Check applicable exceptions and conflicting sources. Distinguish confirmed requirements, inferred behavior and unresolved intent. Cite historical rationale where available and mark interpretations. Record what existing tests expect and what their actual results show separately. Neither the implementation nor the tests establish intent by themselves.

## Investigate actual behavior

Use [K07](../verify/SKILL.md) to choose sufficient authorized observations. Check the target, version, actor, inputs and starting state. Follow the relevant paths through the application independently of existing automation. Compare visible outcomes, state transitions and downstream effects with the independent expectation. Include relevant boundaries, invalid inputs, alternate roles and failure paths as risk warrants.

Use available functional UI, API, database, stored procedure, log or other evidence according to the question. Application source access is unnecessary. Require separate live-action authority and readiness. Check actual effects before probing, including reads that change state. Use existing safe state. For managed prerequisites or consequential effects return the required state, ownership, independent setup proof and cleanup constraints to O01. Use [K08](../manage-data/SKILL.md) under B03/B04. Hold unsupported effects. Route any separately authorized test execution through W05 and K10. A missing required observation limits the affected finding.

Identify the source, format, target and time of an existing trace. Preserve the original and delegate bulk reduction under [delegation](../orchestrate/references/delegation.md). Cite relevant events and correlate them with the observed path. Compare matched captures where available. A lone trace may support a hypothesis. Disclose missing attribution and distinguish captured evidence from live diagnostics. Check authority and effects before any new capture or instrumentation. Keep screenshots diagnostic or for human visual review.

## Classify each material observation

- **Confirmed intended behavior.** Cite the independent basis and matching observation within its tested conditions.
- **Contradiction of a defined requirement.** Show the applicable rule, valid preconditions, actual difference and evidence excluding relevant setup or observation errors.
- **Confirmed defect with desired behavior undefined.** Under DEC-06, show independent evidence of harm or a violated invariant and explain confidence. Leave the desired result open. Label any suggested remedy as a proposal.
- **Unresolved or ambiguous behavior.** Record unexplained differences, conflicting sources and missing evidence. Separate suspicious observations, questions and improvement ideas from established defects.

Return the cited findings, confidence, assumptions, dependencies, unobserved paths, testing implications and material questions. Mark missing investigation or proof explicitly. Send follow-up needs to O01 for W02 impact or K11 issue reporting as applicable. Exploration grants no product change, automation edit or filing.

## Example invocations

`/nstack:explore compare the refund rules with observed behavior on the authorized interface and flag unresolved intent`
