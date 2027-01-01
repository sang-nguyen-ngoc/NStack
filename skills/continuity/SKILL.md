---
name: continuity
description: Handle explicit handover or pickup and bounded recall or recovery of interrupted QA work.
user-invocable: true
disable-model-invocation: true
---

# K13 Session continuity

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Use [X01 recovery](../orchestrate/references/project-context.md#recovery-and-reassessment), applicable B01 and B05, [B06](../orchestrate/policies/continuity.md), [X01 personal state](../orchestrate/references/personal-state.md) and [B02](../orchestrate/policies/evidence.md). Use current scope and actual evidence. Apply B06 monitoring and owner control throughout. Prefer sufficient native capabilities while keeping durable project-local records independent of session resumption.

## Select the requested endpoint

- `/nstack:continuity handover` requests a safe checkpoint. `/nstack:continuity pickup` requests a current-state brief. Require explicit approval or invocation of the named mode. O01 coordinates only the requested mode. A notice, setup, activation, catch-up or recovery check cannot start handover or pickup. If the mode is ambiguous, clarify before acting.
- `/nstack:continuity recall <scope>` requests a bounded history answer. Use the relevant authorized records and state checks. Give a concise timeline by topic, current status, recurring issues and the next useful action. Identify source, uncertainty and missing history. Delegate large reductions under the standalone brief rules. Never search unrelated projects, invoke handover or resume work.
- `/nstack:continuity recover <operation>` requests reconciliation for an interrupted operation. Recovery checks can also be part of authorized workflow preflight. Report facts, uncertainty and the first safe next step. Recovery does not grant permission to retry or compensate.

## Save and verify a handover

Confirm the stopping point and record scope. Start no new substantive or external work. Bring the current atomic step to a safe boundary within authority. Account for all workers, processes and pending effects. Never assume cancellation or timeout prevented an effect. Use the [continuity record](../../templates/continuity-record.md) prompts and preserve necessary operational evidence, including unsaved state and missing artifacts. Reference the same O01 result, governing decisions, outstanding duties, original failures, decisive witnesses and dispositions by verified locators. Hold dependent proof when originals are missing. Do not duplicate sensitive history.

Resolve the current personal partition and approved discovery pointer. Default to `continuity/handover.md` under that partition. Accept an approved alternative only within the associated project. Verify access, ownership, exclusion or non-Git safeguards, continuing validity and actual writer coordination before the update. Obtain any missing record or exclusion authority. Do not change tracked guidance or shared configuration to add pointers.

Use one accountable writer and disjoint worker notes. Protect the entire check through commit interval. Preserve newer facts, unrelated records and a prior readable version. Where supported, use a same-directory temporary save and safe replacement under the established coordination mechanism. Reconcile conflicts and failures. Read back the saved content and verify identity, discovery and evidence availability. A successful rename or readback cannot alone prove safe coordination. Hold unsafe persistence. Report an unsaved summary and limitations where useful. Never claim recoverability without durable proof. Report verified location, unsaved boundary, risks, workers, effects and first safe resume check. Stop without automatic commit, push, termination, switch or pickup.

Apply the writing discipline to handovers, pickup briefs and recall answers. Preserve original records and evidence. Identify what was confirmed, what remains uncertain and where work stopped.

## Reconcile pickup or interruption

1. Resolve only the current authorized project and principal records. Check loaded protocol compatibility and relevant identity changes. Hold copied, foreign, conflicting or unverified state. Pickup creates no record or pointer. Use native history only as supplementary evidence within permitted scope.
2. Compare inherited progress with actual artifacts, branch, worktree, unsaved state, target, data, current ownership, workers, processes and permissions. Check completed and pending proof against exact identities. Reuse valid evidence. Revalidate stale or changed claims on the relevant surface. Use a faithful reproduction only where necessary and authorized.
3. Use B06 pending identity and the same result. For uncertain writes, runs, data, tracker actions, deliveries and cleanup, identify attempted content, target, identifiers and possible partial effects. Check the actual external outcome and surviving work through authorized readback. A timeout, absent response or historical receipt cannot establish failure or success. Check for duplicates, residue and dependencies. If required access, evidence or required safety owners are unavailable, retain the unknown and hold affected repetition, compensation and completion.
4. Report inherited, revalidated, inferred, invalidated, incomplete and unknown state. Identify actual remaining work, holds, grants requiring reassessment and the first safe check. Do not infer substantive authority from the record. If the checkpoint is untrusted, report the gap and available evidence. Pickup waits for new substantive instruction. Any separately authorized continuation enters O01. Any later action requires current scope, readiness and its applicable workflow.

Use X01 cleanup only for explicitly authorized owned state. Preserve active evidence, incomplete operations and unrelated project records and exclusions.
