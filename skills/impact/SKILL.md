---
name: impact
description: Trace a functional change through related behavior and existing tests to propose justified regression coverage.
user-invocable: true
---

# K02 Impact analysis

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Return the impact question to [O01](../orchestrate/SKILL.md) for [W02](../orchestrate/playbooks/impact-analysis.md). Direct use ends with the requested analysis. Apply the same readiness, principle, delegation and proof rules in either route.

## Trace the change

Establish what changed or is proposed, where, for whom and under which conditions. Compare the relevant baseline and current evidence. Distinguish intended, observed and inferred effects. Use X01 facts and [K01](../explore/SKILL.md) findings. Check available requirements, interfaces, release information, project records and actual observations. A filename, diff size or test label cannot establish impact. Mark unknown implementation details.

Trace direct effects and dependencies through shared business rules, data, permissions, interfaces, resources, state transitions and user journeys. Follow producers and consumers across feature boundaries. Include automation helpers, setup and shared assertions where affected. Identify conflicts and assumptions that could fail. For each plausible risk explain the path, likelihood, consequence and evidence. Check the assumptions that matter most against authorized actual behavior through [K07](../verify/SKILL.md). Record checked and cleared risks separately from confirmed effects and unproven dependencies.

## Compare coverage

Inspect relevant test paths, preconditions, expectations, assertions and results against independently established intent. Check current feature maps against actual evidence. Distinguish documented coverage, exercised behavior and verified adequacy. Flag stale descriptions, untested behavior and potential automation impact. Cite the specific deficiency before calling it verified.

For affected tests recommend reuse, review, adaptation, addition, removal or further investigation. Explain what each proposal protects. Preserve meaningful coverage and verification strength. Identify equivalent coverage before proposing removal. Return material changes for W03 approval. A wider gap can justify proposing W10. Start only on explicit owner initiation.

## Propose regression scope

Under DEC-07 include new and modified tests, directly affected tests, dependent features and effects of approved shared changes. Add checks as evidence reveals further impact. Explain each inclusion and avoid repeating equivalent proof. Describe the smallest sufficient check for each material risk, including its expected effect and evidence.

A large subset can remain targeted. Use technical and functional impact without a count or percentage cutoff. If the entire project regression suite is needed, explain why and flag the separate B01 gate. State what remains untested. Return the impact map, confidence, exclusions, unresolved dependencies, coverage proposals and regression rationale to O01. K09 owns concrete selection and checks the union against whole-suite scope. Analysis grants no execution, edits or refactoring.

## Example invocations

`/nstack:impact trace how the refund limit change affects partial refunds and propose targeted regression coverage`
