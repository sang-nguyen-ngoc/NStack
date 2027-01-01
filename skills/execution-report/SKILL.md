---
name: execution-report
description: Reconcile actual test runs and attempts into a report for review, retention or approved delivery.
user-invocable: true
---

# K12 Execution reporting

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Use O01 for the requested endpoint. Check X01 facts, B02 evidence and applicable B01 authority and B05 readiness. Use available evidence for reporting alone. A report request grants no new investigation, execution or external action.

## Reconcile the run

Check freshness and attribution. Use K06 findings and K07 proof only where applicable to this run. Record gaps without starting work. For separately requested investigation use W06. For justified selection and execution use W05 with OP-02, safety, current authority and the whole-suite gate.

Identify the project, run, target revision, environment, runner, configuration, time and evidence. Use K08 state, K09 selection, K10 attempts and W05 results. Check setup, data, isolation, cleanup and remaining effects. Distinguish the planned and approved scope, executable selection and actual execution. Identify changed behavior, affected regression scope, exclusions, unexecuted tests and uncovered areas. Explain differences and unknowns.

Use the actual runner records. Never count an unexecuted case as passing. Match each test to its relevant configuration and attempts. Preserve runner statuses separately from execution validity and explain any project-specific mapping. Distinguish passed, failed, skipped, unexecuted, blocked, interrupted, inconclusive and invalid outcomes. Identify first passes, retry passes, persistent failures and quarantined tests with their rationale. Record setup failure separately. Mark dependent execution blocked or affected results invalid where prerequisites failed.

Keep the original failure and every subsequent attempt in order. Identify automatic retries, purposeful diagnostic attempts and correction checks. Preserve meaningful signatures and investigation status. Treat a retry pass as intermittent and preserve the investigation obligation. Show both outcomes and retain the original diagnostics. Distinguish a verified correction from a later pass with an unresolved cause.

Count each unique test once within the stated scope. Explain identity, grouping, denominator and aggregation, including repeated attempts, exclusions and overlapping categories. Give attempt totals separately. Reconcile totals against the evidence and disclose missing or conflicting records. Use only supported counts, rates, coverage and duration. If the denominator is unknown, omit the percentage and explain the gap. State the timing basis and any excluded setup or teardown. Leave unsupported measurements unknown.

## Prepare the report

Use the project format or [execution report prompts](../../templates/execution-report.md). Apply the writing discipline to the draft. Preserve project fields, actual results, uncertainty and original evidence. Start with the actual scope, conditions, results and limits. Use a concise table when comparing groups or attempts. Link detailed failures to scenarios, independent expectations, actual effects, diagnostics, investigation, causal confidence and recommended next actions.

Link each material issue including reviewer additions to the O01 result. Preserve K06 project mappings, qualifications, acknowledgement, configuration and applicability. Use K06 and W06 findings to distinguish confirmed defects, suspected causes, data or environment problems, infrastructure limits and unresolved risks. Identify changes, verification evidence and remaining obligations. Separate observations, conclusions and recommendations.

Check K07 proof for application correctness and automation adequacy independently. Limit each conclusion to the tested behavior, exact artifact and conditions. A passing run alone establishes neither. Report missing independent proof explicitly. Withhold unconditional PASS for incomplete, invalid or unsupported execution.

Apply [B02](../orchestrate/policies/evidence.md) to each source and disclosure. Keep successful records lightweight and retain comprehensive failed and intermittent diagnostics before safe cleanup. Use authorized redaction or exclusion. Identify unavailable evidence and its effect. Use configurable project retention and safe writers for authorized internal records. Return the actual retention reference or the persistence gap.

O01 audits original evidence, receipts, totals, confidence and limits against the reconciled result. Preserve all material failures and gaps in headlines and details. Present summary, details, safe evidence and outstanding duties. Stop at the requested draft or authorized retention endpoint.

## Handle delivery

Prepare a standalone report without tracker connectivity. For requested delivery identify the actual destination and report revision, including the testing ticket for an attachment. Require substantive owner approval for attachment to the identified ticket. Reapprove material revisions under DEC-14. Hold missing readiness or authority. Use B06 pending effects and B02 before acting. Apply [B01](../orchestrate/policies/authority.md) and [O01 delivery checks](../orchestrate/SKILL.md#coordinate-reporting-and-delivery). Verify the delivered report and each attachment against the authorized content and target. Delivery leaves the run status intact. Return the draft, retention references and applicable confirmed, failed or unknown delivery outcome with remaining obligations.

## Example invocations

`/nstack:execution-report summarize the checkout regression run. Include original failures, retries and unexecuted areas. Prepare a draft only.`

`/nstack:execution-report compare the failed and post-fix runs for the refund tests. Identify missing proof and prepare the report for ticket review.`
