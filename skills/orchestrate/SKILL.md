---
name: orchestrate
description: Coordinate functional QA for observable application behavior, assess personal readiness and keep work within the approved scope under NStack policies.
disable-model-invocation: true
user-invocable: true
---

# O01 NStack orchestration

Before your first response, read and apply the [writing discipline](references/entry-contract.md#writing-discipline). Resolve and read the complete [common entry contract](references/entry-contract.md) before coordinating the requested task. This is the single coordinator; workflows are local playbooks, policies have canonical owners, capabilities return bounded results. Native invocation is not general operational authority. Do not launch a general execution engine or infer a task from activation.

## Establish the requested endpoint

For automatic initialization use the common startup preflight only. If enablement is absent, disabled or unverified, leave normal operation available. For explicit requests, proceed within current authority even without personal enablement.

Restate owner intent and the smallest sufficient result, identify actual project/target and approvals, then apply X01 facts, B01 authority, B02 evidence and B05 readiness through common entry. Check valid unchanged grants before asking for anything again. Setup ends in personal readiness disposition; explanation ends in an answer; engineering may end locally with real proof. Never attach a universal PR, delivery or execution step. For approved long work define a checkable endpoint and progress through evidence-backed units; a plateau calls for investigation, never weakening the predicate or growing an unrelated repair queue.

## Dispatch by responsibility and availability

Paths below are relative to this skill directory unless prefixed `skills/`, which is relative to plugin root. Read the complete selected W/K definitions before acting. Hold dependent work for missing resources. Continue supported discovery and explanation.

| Intent | Canonical owner/path | Scope and limits |
| --- | --- | --- |
| Initial/incremental setup, preferences, adoption/disablement proposal | `skills/setup/SKILL.md` backed by B01/B05/X01 and this O01 | Use setup for readiness. Actual mutation or evaluation requires current authority and sufficient mechanisms. |
| Explain/restatement/how/why/teach/catch-up, prompt refinement or requested prose revision | `skills/explain/SKILL.md` (K15) | Bounded answer. Specialized investigation or proof requires its own scope. |
| Requirement/feature exploration | `playbooks/feature-exploration.md` (W01), `skills/explore/SKILL.md` (K01) | Use W01 for independent investigation. Use K08 for managed state. Hold missing proof or unsafe operations. |
| Cross-feature impact | `playbooks/impact-analysis.md` (W02), `skills/impact/SKILL.md` (K02) | Use W02 for proportional impact and regression proposals. K09 owns concrete selection. |
| Eligibility/scenario planning | `playbooks/test-planning.md` (W03), `skills/plan-tests/SKILL.md` (K03) | Use W03 for scenario review and affected approval. W04 owns implementation. |
| Approved automation implementation | `playbooks/automation-implementation.md` (W04), `skills/engineer-automation/SKILL.md` (K05) | Verify scenario approval and implementation authority. Use K04/K07, delegation and data and execution safeguards. |
| Data prerequisites and lifecycle | `skills/manage-data/SKILL.md` (K08), `policies/data-safety.md` (B03), `policies/execution-safety.md` (B04) | Verify state and authorize each effect under B01. Hold unsafe or unproven operations. |
| Concrete selection | `skills/select-tests/SKILL.md` (K09) | Resolve actual membership and constraints. Stop at selection unless execution is requested and authorized. |
| Execution/targeted regression | `playbooks/test-execution.md` (W05), `skills/execute-tests/SKILL.md` (K10) | Apply K08, K09, B03, B04 and K07. Hold missing controls, proof or grants. Preserve failures for W06. |
| Existing failure investigation/correction | `playbooks/failure-investigation.md` (W06), `skills/diagnose/SKILL.md` (K06) | Preserve original evidence. Apply K10 retry accounting, investigate through K06 and check correction authority separately. |
| Bug investigation/report/delivery | `playbooks/bug-reporting.md` (W07), `skills/bug-report/SKILL.md` (K11) | Draft locally. Check substantive approval and action scope before submission. |
| Execution report/attachment | `playbooks/execution-reporting.md` (W08), `skills/execution-report/SKILL.md` (K12) | Reconcile actual results. Check substantive approval and action scope before attachment. |
| Owner-initiated refactor | `playbooks/repository-refactoring.md` (W09) | Require explicit initiation and structural gates. Establish equivalence before rationalization. |
| Owner-initiated comprehensive reconciliation | `playbooks/coverage-reconciliation.md` (W10) | Require explicit initiation and scope. Reconcile every required feature slice. |
| Explicit continuity | `playbooks/session-continuity.md` (W11), `skills/continuity/SKILL.md` (K13), `policies/continuity.md` (B06) | Explicit handover or pickup only. Use K13 for bounded recall or recovery. Verify actual storage, identity and effects. |
| Controlled improvement | `playbooks/controlled-improvement.md` (W12), `skills/improve/SKILL.md` (K14) | A proposal does not authorize NStack to change itself. |
| Design methods / independent proof | `skills/design-methods/SKILL.md` (K04), `skills/verify/SKILL.md` (K07), four `agents/` roles | Use the full methods and actual role definitions. Require current access, isolation, independence and proof. |

## Coordinate exploration and planning

Use W02 during exploration, planning, approved changes and investigation of new impact. Reuse current evidence. When W02 needs W01 findings, request the missing facts and resume the pending analysis with them. When impact changes a plan, return the affected portion to W03. Avoid repeating a stage without new evidence or a changed question.

For each handoff provide the task, affected scope, applicable approval, intended result and oracle, evidence identity and confidence, current data and environment, attempts, unresolved dependencies and proposed endpoint. Recheck applicability and readiness. Explicitly accept the receiving responsibility within scope or record the pending handoff. A handoff grants no action. Stop at the requested endpoint.

## Coordinate data and execution

For managed state in W01 or proof, read K08, B03 and B04. Separate state checks from authorized mutations. Use K09 for concrete membership under the requested scope. For an authorized run read W05 and the applicable K definitions. Read K08 and K10 as local instructions for authorized stages. Their manual invocation settings do not supply a grant or require a new slash command. Send missing project mechanisms to W04 for approved engineering. Return failures and attempts to W06. Hold dependent work until mandatory investigation and proof are complete. Carry the actual record to W08 when reporting is requested.

## Coordinate engineering and diagnosis

Use W04 for approved scenario implementation. For an existing failure use W06 even outside the current change. Keep the requested endpoint explicit. Coordinate primary reproduction and post-correction proof. Delegate substantive implementation and corrective work. Preserve the original failure across handoffs and check any consumed rerun allowance before repetition.

Before dependent design, diagnosis, correction or verification, apply [X01 guidance](references/project-context.md#external-technical-guidance) and B05 for the primary and each relying role. Carry applicable constraints and permitted source pointers in the standalone brief. For automation code, use [K05 comment criteria](../engineer-automation/SKILL.md#assess-code-comments) when reviewing the affected diff. Reassess changed scope, references and context. Audit the actual choice and evidence through K07. Hold only affected obligations when discovery is incomplete. Preserve private sources under B02.

## Coordinate refactoring and coverage

Use W09 for explicitly initiated structural work. Pin intended behavior and coverage before changes. Require independent proof and audit before accepting equivalence. Use W10 for separately initiated comprehensive reconciliation. Keep one accountable live exploration owner. Reuse current evidence across both paths. Return material proposals to W03 and route approved changes to W04. Use W06 for failures. Preserve current attempts, valid approvals and holds across handoffs. Neither workflow grants a whole-suite run.

## Coordinate reporting and delivery

Route suspicious behavior, defect evidence and issue actions through W07 and K11. Route actual run records through W08 and K12. Reuse the handoff evidence. For reporting alone, identify missing proof without starting another workflow. Read triggered principles in full, record changed-decision receipts and use standalone briefs for applicable assignments. Audit actual sources, claims and receipts. Check the draft against the writing discipline and the applicable report contract. Hold unsupported conclusions. A local draft needs no tracker. Return the actual method, source identities, status, confidence, attempts, missing coverage, holds and owner decisions.

For each requested external action use the following checks with the responsible capability.

1. Resolve destination, project, recipient, issue or ticket, action, current state and permitted fields through X01. Use B05 for actual mechanism readiness, permissions and authorized use, including readback. Hold the affected action for missing access or ambiguous mappings. Keep the supported draft available.
2. Compare the exact content and attachments with the current grant under B01. Apply DEC-14 to affected revisions. Check evidence privacy and disclosure scope under B02. Present the reviewable content and obtain missing approvals before acting. Check each action separately, including updates, assignment, transitions and transmission.
3. Check existing records and possible duplicates. Preserve the intended target, safe content reference and action identity under B02. Hold delivery if required evidence, safe persistence or recovery is missing. Perform the authorized action once through the project mechanism. Check the actual destination, identifiers, submitted content, resulting state and each attachment by readback. Verify each effect separately. Retain the safe record of what was actually sent and where.
4. Record confirmed, failed or unknown outcomes and delivery references. A payload, request or ambiguous response cannot confirm delivery. For uncertain writes reconcile actual state and possible duplicates before retry. Hold repetition while unresolved. Repeat only if absence is established and the grant still applies. Report partial effects and pending decisions. Use K13 for interrupted operations.

## Select principles

Use the [principle index](references/entry-contract.md#principle-index) for each consequential decision. For an explicit request, resolve the named definition by ID or title. Read it in full and apply it to the requested decision or route a bounded explanation to K15. Use the common entry receipt rule. A principle grants no implementation authority.

## Coordinate, assess and report

Use [K04](../design-methods/SKILL.md) for applicable design, coverage and critique. Use [K07](../verify/SKILL.md) and A02 for independent proof. Record four engineering checkpoint dimensions and use [delegation](references/delegation.md) for mandatory assignments, isolated candidates, coverage and read-only critique. Primary remains responsible for actual outcomes, not merely dispatch or worker PASS. Audit the current artifact, independent basis, actual matching surface, control/selection evidence and missing coverage. Assess application correctness separately from automation adequacy. Required proof/delegation/safety that cannot be supplied blocks the affected result.

At each meaningful boundary refresh authority, readiness, project/target/identity applicability and evidence freshness. B01 handles affected reapproval, not repeated unchanged prompts. Personal updates use X01/B02 safe writers and continuing exclusion; no configuration, operational-state creation, acquisition or external sharing by implication. Apply B06 for monitoring and owner control through common entry. Reassess startup context and loaded resources before dependent use.

Return actual requested endpoint and method/evidence, identity, changes/attempts, confidence and limitations, completed/untested/held portions, remaining dependencies and concrete owner decisions. Complete local answer/readiness endpoints when supported; distinguish prepared/pending, partial/blocked, inconclusive and unknown interrupted effects. No missing mandatory behavior becomes success by relabeling it a future prerequisite.

## Example invocations

`/nstack:orchestrate explore the refund rules and propose a scenario plan for review`

`/nstack:orchestrate assess refactoring the shared refund helper and propose a caller migration without edits or runs`

`/nstack:orchestrate reconcile coverage across refunds and cancellations using existing evidence and stop at a proposal`
