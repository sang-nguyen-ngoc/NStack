---
name: verify
description: Assess application behavior and automation correctness with independent expectations and actual proof.
user-invocable: true
---

# K07 Functional verification

Before your first response, read and apply the [writing discipline](../orchestrate/references/entry-contract.md#writing-discipline). Read [common entry](../orchestrate/references/entry-contract.md), [evidence](../orchestrate/policies/evidence.md) and [delegation](../orchestrate/references/delegation.md). Use the selected workflow, current approved intent, exact artifact and target, authorized proof surfaces and independent verifier. Hold dependent claims where evidence, authority or required mechanisms are missing. Return a bounded verdict and limits to O01.

## Establish the question

Separate these judgments even when one run informs both.

- **Application correctness.** Establish intended behavior from authoritative requirements, business rules, confirmed owner intent or an independent derivation. Investigate actual behavior directly on the permitted application surface. Existing tests, current behavior and agreement between outputs cannot establish intent.
- **Automation correctness.** Independently inspect the exact implementation against the approved intent and plan. When reviewing an automation diff, apply the [K05 comment criteria](../engineer-automation/SKILL.md#assess-code-comments) and report findings without editing the target. Establish whether it would distinguish correct behavior from a material defect. A passing run, expected value embedded in a test or author report cannot establish adequacy.

Identify the behavior, preconditions, independent expectation, proof method and observable result before testing. Resolve material conflicts or report inconclusive intent. Use the relevant investigation, data, execution and safety owners for dependent paths. Use [K01](../explore/SKILL.md) for full feature exploration. Use [K08](../manage-data/SKILL.md) under B03/B04 for managed data and [W05](../orchestrate/playbooks/test-execution.md) with K10 for authorized runs. If a selected path requires an unavailable owner, stop that portion. Preserve independent inspection and other supported work.

## Select sufficient evidence

Choose the simplest reliable method that measures the intended effect. Prefer API evidence where sufficient. API-to-API comparison can work when the expectation is independent and shared logic cannot mask a defect. Check user-facing functional behavior through the relevant interface when an API cannot establish it. Screenshots are diagnostic or for human review. No automated visual oracle or application-source unit test is required.

For important persistence, integrity or internal effects, use permitted direct database evidence when needed. Prefer read-only access. For suspicious differences, compare records and inspect available procedures, logs, rules, inputs and test logic as authorized. Distinguish application, state, environment, data and automation causes. A database value alone cannot establish business correctness. Keep investigative queries separate from permanent assertions. Change the approved method only for an established reliability or coverage deficiency with applicable reapproval.

## Verify prerequisites and controls

Independently verify reusable generators and setup before reliance. Establish the expected state from an independent source. Use controlled prerequisites that do not depend on the generator being assessed. Check actual created values, ownership, dependencies, repeatability, failure handling and relevant cleanup against the intended state. For an API, database operation or stored procedure, establish correctness and reliability for the actual target and inputs. Record the method, limits and current proof. A prior pass cannot establish indefinite trust.

Validate the necessary current preconditions for each use. Reuse valid generator proof without repeating the full assessment. Investigate suspicious failures and revalidate affected evidence after changes. Fail fast on invalid setup. Hold dependent execution and report setup, environment or dependency failure separately from application behavior. Preserve partial effects and diagnostics.

For mixed execution inspect actual membership, resource conflicts and the project controls that prevent unsafe overlap through cleanup. Check individual selection, execution-only timing and retry limits against actual runner behavior. Distinguish proof of a control from reliance on it. Use independently safe authorized evaluation conditions. Hold dependent use if the control cannot be established.

Demonstrate required mechanical controls with actual evidence for all affected routes and writers, including isolation, restrictions, conflicting operations and failure recovery. Inspect what prevents an unsafe effect. A policy, tag, worktree, requested allowlist or observation after a write cannot establish prevention. Hold unsafe operations under B05.

## Assess the automation

For each applicable claim, independently check that the exact artifact

1. exercises the intended behavior and relevant path
2. establishes valid, independently verified preconditions
3. uses an expectation justified independently of the test
4. observes the actual result and relevant side effects
5. makes meaningful assertions against that result
6. detects materially incorrect behavior
7. preserves approved coverage and verification strength.

Trace incomplete, skipped and error paths. Look for circular expectations, shared wrong logic, invalid setup, assertions that never run, false positives and false negatives. Challenge a plausible wrong value, missing or duplicate effect, and a valid case. Use independent derivation, permitted negative controls or other sufficient methods. Check whether equivalent valid behavior would fail because of timing, environment or incidental implementation details.

Scale depth to complexity, impact and risk. Reuse sufficient project checks. Add project-specific tests or mechanisms only for demonstrated need and with applicable authority. Dedicated automation tests are optional where justified. No universal unit layer or single negative-control technique applies. For a clear inexpensive correction path, prefer a focused check that fails for the intended reason before the fix and passes afterward. Otherwise use the closest sufficient regression evidence and disclose missing before-state proof.

Assess the change, affected existing behavior and regression coverage together where applicable. Preserve original failures and all attempts. Never change expectations, weaken assertions or reduce coverage to pass. Apply the same obligations to diagnosis, fixes, refactoring and reconciliation.

## Check technical guidance

For applicable [external guidance](../orchestrate/references/project-context.md#external-technical-guidance), compare the selected rule with the actual design, diff or artifact and relevant evidence. Trace the decision and check its effect at a depth proportionate to risk. Identify exceptions, missing proof and affected scope. Use the existing decision evidence, worker receipt and verification result. A trigger, read or assertion of compliance is insufficient. Preserve independent expectations and mandatory non-author proof.

## Independent proof and primary audit

Use a fresh [verifier](../../agents/verifier.md) for mandatory non-author assessment. Establish actual independence, scope and restrictions. Separate the independent oracle from author assumptions. A02 cannot author or fix its target. Require the matching actual surface, current identity and attributable evidence. B02 owns S8-OD-01 for decision-trail assessment. Arena's optional judge fallback cannot satisfy mandatory independent proof.

Apply these standards to authorized setup evaluations, delivery, generator and control claims. Test claims about effective model, effort, provider, restrictions, startup coverage, project independence and loaded protocol against actual evidence where relevant. Documentation, requested settings, command completion and another user's success cannot prove those claims.

O01 audits the exact artifact, method and receipt, rechecks the relevant actual surface and resolves discrepancies. Revalidate affected proof when the artifact, inputs, environment, controls or identity change. Confirm equivalence before reuse. Return separate supported verdicts, confidence, observed values, evidence, coverage, untested limits and unresolved differences. Missing required independent assessment, oracle or actual surface blocks the affected conclusion.

## Example invocations

`/nstack:verify assess whether the current refund test would detect a duplicate credit and identify missing proof`
