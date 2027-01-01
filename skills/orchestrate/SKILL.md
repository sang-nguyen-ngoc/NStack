---
name: orchestrate
description: Route functional QA by requested endpoint, integrate findings and reconcile proof, authority and completion.
disable-model-invocation: true
user-invocable: true
---

# O01 NStack orchestration

Before first communication or action, use [entry](references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. O01 coordinates the requested endpoint. Use local playbooks and bounded capabilities without recursive activation.

## Establish the requested endpoint

For automatic initialization use [X01 recovery](references/project-context.md#recovery-and-reassessment) only. If enablement is absent, disabled or unverified, leave normal operation available. For explicit requests, proceed within current authority even without personal enablement.

Restate owner intent and the smallest sufficient result, identify actual project/target and approvals, then apply triggered X01 facts, B01 authority, B02 evidence and B05 readiness. Investigate material uncertainty within scope before asking for a decision. Check valid unchanged grants before asking for anything again. Setup ends in personal readiness disposition; explanation ends in an answer; engineering may end locally with real proof. Never attach a universal PR, delivery or execution step. For approved long work define a checkable endpoint and progress through evidence-backed units; a plateau calls for investigation, never weakening the predicate or growing an unrelated repair queue.

## Dispatch by responsibility and availability

Paths below are relative to this skill directory unless prefixed `skills/`, which is relative to plugin root. Use dispatch when routing is needed. For a named principle use the entry index and K15 for explanation. Read the complete selected W/K definitions before acting. Hold dependent work for missing resources. Continue supported discovery and explanation.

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
| Bug investigation/report/delivery | `skills/bug-report/SKILL.md` (K11) | Draft locally. Check substantive approval and action scope before submission. |
| Execution report/attachment | `skills/execution-report/SKILL.md` (K12) | Reconcile actual results. Check substantive approval and action scope before attachment. |
| Owner-initiated refactor | `playbooks/repository-refactoring.md` (W09) | Require explicit initiation and structural gates. Establish equivalence before rationalization. |
| Owner-initiated comprehensive reconciliation | `playbooks/coverage-reconciliation.md` (W10) | Require explicit initiation and scope. Reconcile every required feature slice. |
| Explicit continuity | `skills/continuity/SKILL.md` (K13), `policies/continuity.md` (B06) | Explicit handover or pickup only. Use K13 for bounded recall or recovery. Verify actual storage, identity and effects. |
| Controlled improvement | `skills/improve/SKILL.md` (K14) | A proposal does not authorize NStack to change itself. |
| Design methods / independent proof | `skills/design-methods/SKILL.md` (K04), `skills/verify/SKILL.md` (K07), four `agents/` roles | Use the full methods and actual role definitions. Require current access, isolation, independence and proof. |

## Coordinate exploration and planning

Use W02 during exploration, planning, approved changes and investigation of new impact. Reuse current evidence. When W02 needs W01 findings, request the missing facts and resume the pending analysis with them. When impact changes a plan, return the affected portion to W03. Avoid repeating a stage without new evidence or a changed question.

For each handoff provide the task, affected scope, applicable approval, intended result and oracle, evidence identity and confidence, current data and environment, attempts, unresolved dependencies and proposed endpoint. Recheck applicability and readiness. Explicitly accept the receiving responsibility within scope or record the pending handoff. A handoff grants no action. Stop at the requested endpoint.

## Coordinate data and execution

For managed state in W01 or proof, read K08, B03 and B04. Separate state checks from authorized mutations. Use K09 for concrete membership under the requested scope. For an authorized run read W05 and the applicable K definitions. Read K08 and K10 as local instructions for authorized stages. Their manual invocation settings do not supply a grant or require a new slash command. Send missing project mechanisms to W04 for approved engineering. Return failures and attempts to W06. Hold dependent work until mandatory investigation and proof are complete. Carry the actual record to K12 when reporting is requested.

## Coordinate engineering and diagnosis

Use W04 for approved scenario implementation. For an existing failure use W06 even outside the current change. At individual failure intake send the original failure and runner history to K10 for DEC-03 before investigation. Keep the requested endpoint explicit. Coordinate primary reproduction and post-correction proof. Use [OP-02](references/delegation.md#selecting-the-writer-and-investigator) for engineering dimensions, writer selection and distinct correction investigation. Preserve the original failure across handoffs and check any consumed rerun allowance before repetition.

Before dependent technical design, implementation, code diagnosis, correction, refactoring, review or verification, apply [X01 guidance](references/project-context.md#external-technical-guidance) and B05 for the primary and each relying role. Carry applicable constraints and permitted source pointers in the standalone brief. For automation code, use [K05 comment criteria](../engineer-automation/SKILL.md#assess-code-comments) when reviewing the affected diff. Reassess changed scope, references and context. Audit the actual choice and evidence through K07. Hold only affected obligations when discovery is incomplete. Preserve private sources under B02.

## Coordinate refactoring and coverage

Use W09 for explicitly initiated structural work. Pin intended behavior and coverage before changes. Require independent proof and audit before accepting equivalence. Use W10 for separately initiated comprehensive reconciliation. Keep one accountable live exploration owner. Reuse current evidence across both paths. Return material proposals to W03 and route approved changes to W04. Use W06 for failures. Preserve current attempts, valid approvals and holds across handoffs. Neither workflow grants a whole-suite run.

## Coordinate reporting and delivery

Route suspicious behavior, defect evidence and issue actions through K11. Route actual run records through K12. Reuse the handoff evidence. For reporting alone, identify missing proof without starting another workflow. Apply entry principles and use standalone briefs for applicable assignments. Audit actual sources, claims and receipts. Check the draft against the writing discipline and the applicable report contract. Hold unsupported conclusions. A local draft needs no tracker. Return the actual method, source identities, status, confidence, attempts, missing coverage, holds and owner decisions.

For each requested external action use the following checks with the responsible capability.

1. Resolve destination, project, recipient, issue or ticket, action, current state and permitted fields through X01. Use B05 for actual mechanism readiness, permissions and authorized use, including readback. Hold the affected action for missing access or ambiguous mappings. Keep the supported draft available.
2. Compare the exact content and attachments with the current grant under B01. Apply DEC-14 to affected revisions. Check evidence privacy and disclosure scope under B02. Present the reviewable content and obtain missing approvals before acting. Check each action separately, including updates, assignment, transitions and transmission.
3. Check existing records and possible duplicates. Apply [B06 pending effects](policies/continuity.md#pending-effects) before acting. Preserve the intended target, safe content reference and action identity under B02. Hold delivery if required evidence, safe persistence or recovery is missing. Perform the authorized action once through the project mechanism. Check the actual destination, identifiers, submitted content, resulting state and each attachment by readback. Verify each effect separately. Retain the safe record of what was actually sent and where.
4. Record confirmed, failed or unknown outcomes and delivery references. A payload, request or ambiguous response cannot confirm delivery. For uncertain writes reconcile actual state and possible duplicates before retry. Hold repetition while unresolved. Repeat only if absence is established and the grant still applies. Report partial effects and pending decisions. Use K13 for interrupted operations.

## Select principles

Use the [principle index](references/entry-contract.md#principle-index) for each consequential decision. For an explicit request, resolve the named definition by ID or title. Read it in full and apply it to the requested decision or route a bounded explanation to K15. Use the common entry receipt rule. A principle grants no implementation authority.

## Coordinate, assess and report

Assign only distinct questions, necessary capabilities or required independent roles. Use [K04](../design-methods/SKILL.md) for applicable design, coverage and critique. Use [K07](../verify/SKILL.md) and A02 for independent proof. Use [delegation](references/delegation.md) for mandatory assignments, isolated candidates, coverage and read-only critique. Primary remains responsible for actual outcomes, not merely dispatch or worker PASS. Audit the current artifact, independent basis, actual matching surface, control/selection evidence and missing coverage. Assess application correctness separately from automation adequacy. Required proof/delegation/safety that cannot be supplied blocks the affected result.

At each meaningful boundary refresh authority, readiness, project/target/identity applicability and evidence freshness. B01 handles affected reapproval, not repeated unchanged prompts. Personal updates use X01/B02 safe writers and continuing exclusion; no configuration, operational-state creation, acquisition or external sharing by implication. Apply B06 for monitoring and owner control through common entry. Reassess startup context and loaded resources before dependent use.

Return actual requested endpoint and method/evidence, identity, changes/attempts, confidence and limitations, completed/untested/held portions, remaining dependencies and concrete owner decisions. Complete local answer/readiness endpoints when supported; distinguish prepared/pending, partial/blocked, inconclusive and unknown interrupted effects. No missing mandatory behavior becomes success by relabeling it a future prerequisite.

## Reconciled result

Use the smallest representation able to retain the consequential facts. The table defines logical ownership. These are conditional information needs, not a required record schema.

| Information | Authoritative source or owner | Representation |
| --- | --- | --- |
| Requested objective, endpoint and applicable requirements | Owner and controlling project sources, selected by O01 and X01 | Current wording, revision and relevant approval or open ambiguity |
| Technical claims and proof obligations | K07 and independent reviewer | Claim, criterion, delivery target, consumed inputs and dependencies, method, independent expectation and disclosure basis, scope, coverage and proof limits |
| Original evidence | Producing actor or project mechanism, protected by B02 | Actual identity, method, time, attempt, result, confidence and retrievable locator |
| Material contrary findings and dispositions | O01 | One attributable finding per material issue, links to originals, affected claims, rationale, disposition and remaining consequence |
| Execution authority | Owner grant and B01 assessment | Applicable boundaries, actual methods, deviations, effects and holds |
| Diagnosis and reporting dimensions | K06 and project conventions via X01 | Observed symptom, supported cause, competing hypotheses, uncertainty, attempt pattern, applicability and required project fields |
| Completion and next step | O01 | Supported, prepared, blocked, partial, inconclusive or unknown outcome, remaining limitations and first authorized action or decision needed |
| Owner decisions | Owner at original source | Scope, rationale, effective version, validity, approval and supersession reference |
| Recovery | X01, B06 and K13 | Current state, pending action identity, grant, target, intended effect, attempt and actual or unknown outcome and verified references to the same decisions, evidence and result |

For a simple question the answer itself is authoritative. For substantial work with multiple claims, dependencies, assignments or interrupted effects, maintain one result in the existing task context or applicable task record. An existing approved project artifact can carry the result if it has suitable scope, ownership and retention. Preserve original receipts and proof as evidence. Do not create a second mandatory register for diagnosis, review, audit, reporting or handover. If a report needs a project-specific format, project the relevant findings and maintain the link to the disposition. A correction updates the authoritative result with prior evidence still attributable.

O01 checks every headline against actual claims and every material qualification against the outgoing answer. Include actual methods, identities, changes, attempts, failed or untested scope, confidence, limitations, authority deviations and outstanding decisions where relevant. Distinguish a prepared draft from confirmed transmission. No later report can strengthen confidence or silently omit an adverse result.

O01 links every material observation to affected claims, including outside the sample or in a PASS or defective return. Check original witnesses, preconditions, independent basis and actual behavior. Reproduce when required and authorized. Preserve individual observations before merging causes. For each finding record one supported disposition and effect. Use correction with independent recheck, evidence-based refutation, demonstrated inapplicability or retained limitation. Preserve earlier failures and conflicting interpretations. A valid contradiction forces FAIL. Unresolved decisive validity holds PASS. Apply [K07 verdicts](../verify/SKILL.md#technical-verdict-and-reconciliation) to each claim. Translate ISSUES to supported defects or unresolved concerns and BLOCKED to work status and missing proof.

Distinguish observed, reported and unknown preparation, actions and evidence. Record actual role, route, obligation, limits and departures. Disclose visibility gaps. A complete-looking return cannot establish that no action or witness was omitted. Hold claims lacking required proof or authority.

Check [B01 authority disposition](policies/authority.md#authority-disposition) separately. Local acceptance needs supported claims, authority, safety, coverage and all required duties. Record owner decisions and remaining holds independently. Risk acceptance or scope revision preserves the failed or unverified original. Never promote a draft to delivery or omit an adverse result.

A requested historical investigation can finish with a supported diagnosis, competing explanations or an unresolved cause after the permitted evidence has been assessed. State what remains unknown and the next discriminating observation. Do not require implementation proof for a diagnosis-only endpoint. An implementation cannot receive unqualified technical acceptance while any required claim fails or lacks support. Local completion requires resolved mandatory duties, scope, proof, safety and authority. Owner acceptance of a limited deliverable preserves all residual verdicts. No automatic delivery, repair, continuation or follow-up assignment follows.

## Example invocations

`/nstack:orchestrate explore the refund rules and propose a scenario plan for review`

`/nstack:orchestrate assess refactoring the shared refund helper and propose a caller migration without edits or runs`

`/nstack:orchestrate reconcile coverage across refunds and cancellations using existing evidence and stop at a proposal`
