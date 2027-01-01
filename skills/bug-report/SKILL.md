---
name: bug-report
description: Draft a bug report from evidence or handle a scoped issue action after the applicable approvals.
user-invocable: true
---

# K11 Bug reporting

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Use O01 for the requested endpoint. Check X01 facts, B02 evidence and applicable B01 authority and B05 readiness. A draft request ends with a reviewable report and its limits. Use existing evidence for reporting alone. Refer investigation, repair and delivery needs to O01 within their own authority.

## Establish the issue

For a suspicious observation, owner report or handoff, check the actual conditions through K08 where state matters. Only for authorized inquiry route missing observations through W01 and reproduction or diagnosis through W06. Apply OP-02 for assignments. O01 audits originals, receipts, contrary evidence and actual proof. Hold dependent claims on gaps. Investigate available sources first. Ask immediately for a material decision blocking meaningful work. Consolidate other questions.

Identify the project, affected feature, build or revision, environment, observed behavior, reproduction conditions and intended recipient. Use current K01 observations, K02 impact, K06 diagnosis and K07 independent proof. Check the actual sources and confidence for each claim. Keep the original failure, intermittent behavior and relevant attempts together.

Preserve K06 classifications, project terminology and separate validity, acknowledgement, confidence and applicability. Link each material finding to its O01 disposition. An automation defect, invalid data, environment failure or outdated expectation can explain a failed test. Report the supported finding and any unresolved cause. Classify an application defect as confirmed only on independent evidence of a requirement violation or demonstrated harm. A test failure alone supplies neither.

Apply DEC-06 to the expected result.

- For a defined requirement or criterion, cite the independent basis and state the expected result directly. Show the actual difference under valid conditions.
- For an established defect with undefined intent, explain the independently demonstrated harm or violated invariant. Keep the observed result explicit. Ask the specific question about desired behavior or label a proposed remedy as a suggestion for the developer or product manager.
- For unexplained behavior, distinguish a suspected issue, question or improvement suggestion from a confirmed defect. State what would resolve the uncertainty. Refer material intent questions to O01.

## Draft for review

Use the existing project format or [bug report prompts](../../templates/bug-report.md). A standalone draft works without tracker access. Apply the writing discipline to the draft. Preserve project fields, actual results, uncertainty and original evidence. Give a short specific title and a description sufficient to reproduce the issue. Include necessary state, steps, actual and expected results or open question, observed impact, affected scope, reliability and known limits. Flag missing reproduction evidence and explain which claims it leaves open.

Describe an established root cause when identifiable. Label supported hypotheses and their evidence separately. Leave unavailable causes unknown. Limit frequency, affected users and business impact to the evidence. Give a reason for severity based on demonstrated impact and for priority based on project criteria. Use X01's actual vocabulary. Include applicable values in the description and populate the configured severity and priority fields. If evidence or mapping is insufficient, mark the value pending and identify the decision needed.

Use [B02](../orchestrate/policies/evidence.md) to check each diagnostic against the issue, environment and attempt. Inspect readability, relevance, provenance and disclosure safety. Preserve required originals. Use authorized redaction or exclude unsafe material. Explain any resulting proof gap. Human-readable screenshots can illustrate an observation. Automated visual correctness is outside scope.

Check the draft against original evidence, fields, tracker context, severity and priority rationale and the reconciled result. Include reviewer additions and qualifications. Present draft and limits. Stop at diagnosis or draft when requested.

## Handle the requested issue action

Before submission require substantive approval and authorization for each action and attachment. Apply DEC-14 for material revisions. Use B06 pending effects and B02 before acting. For delivery, map the approved report to the actual issue type and fields. Hold submission for missing mandatory content or unresolved required values. Use the existing authorized mechanism. Check the destination, issue identity for updates, current state and possible duplicates within permitted access. Compare matching issues and prior delivery records before creating anything. Resolve ambiguous matches with the owner. An existing match grants no update or assignment.

Apply [B01](../orchestrate/policies/authority.md) and [O01 delivery checks](../orchestrate/SKILL.md#coordinate-reporting-and-delivery). For a defined transition verify the current state, applicable rule and permitted next state. Ask when the mapping or authority is unclear. Verify submitted content, identifiers, transition and each attachment by readback. Return the draft, confirmed issue or action reference, verified failure or unknown outcome with supporting evidence and remaining obligations.

## Example invocations

`/nstack:bug-report draft a refund defect report from the captured duplicate charge and approved refund rules. Stop before filing.`

`/nstack:bug-report prepare a question about the observed loss of a saved address. Cite the evidence and leave the intended recovery behavior open.`
