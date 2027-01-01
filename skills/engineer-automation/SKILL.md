---
name: engineer-automation
description: Implement approved automation scenarios or authorized corrections with scoped authorship and independent proof.
disable-model-invocation: true
user-invocable: true
---

# K05 Automation engineering

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Return the requested engineering scope to [O01](../orchestrate/SKILL.md). Use [W04](../orchestrate/playbooks/automation-implementation.md) for approved implementation and [W06](../orchestrate/playbooks/failure-investigation.md) for an existing failure or correction. Use [W09](../orchestrate/playbooks/repository-refactoring.md) for explicitly initiated repository refactoring. Direct entry grants no edits, execution or delivery.

## Establish the implementation basis

For refactoring, use the W09 baseline and structural grant. Keep intended behavior and coverage fixed until equivalence is proven. For scenario implementation, identify the exact approved scenario revision. For either path, check intended behavior, exclusions, verification criteria, preconditions, data, layer and method. Check [K01](../explore/SKILL.md) findings, [K02](../impact/SKILL.md) dependencies and [K03](../plan-tests/SKILL.md) coverage. Trace affected existing tests and material intermediate outcomes. A requirement or observed result cannot substitute for scenario approval. Return missing approval or a material revision to W03. Preserve valid unaffected decisions.

For a correction use W06 and [B01](../orchestrate/policies/authority.md). Preserve original evidence and establish the applicable correction authority before any change. Work only on authorized automation-project source. Return application defect evidence to O01 for investigation or K11 reporting within scope. NStack maintenance requires separate K14 authority.

## Design the change

Inspect current architecture, conventions, helpers, callers, runner and configuration. Reuse sufficient project mechanisms. For new architecture or significant changes compare suitable options against requirements, including the current approach where available. Explain impact, trade-offs and compromises. Refine the recommendation with the owner and obtain approval before implementation.

Apply [external technical guidance](../orchestrate/references/project-context.md#external-technical-guidance) before dependent choices. Read the full triggered principles through common entry. Apply the entry changed-choice rule. Use [K04](../design-methods/SKILL.md) before cross-function edits including corrections. Compare two distinct shapes for nontrivial or cross-boundary work. Hold missing analysis. Apply its comparison, competition and challenge triggers. Trace the affected systems and choose clear ownership, a single path for each necessary operation and simple caller contracts. Keep language, framework and library choices project-specific.

## Implement the assigned slice

Use [OP-02](../orchestrate/references/delegation.md#selecting-the-writer-and-investigator) to select one writer. A01 uses the standalone brief. Eligible direct O01 authors use the same engineering and proof conditions in task context. Reconcile pending effects and transfer exclusive ownership explicitly before changing writers. Check B01 for exact actor, method, paths and outputs. Prepare B06 pending effects with B02 before uncertain changes. Confirm the baseline, writable ownership, approved design, actual access and applicable guidance before editing. Stop affected work on conflicting writers, changed scope or missing requirements. Return material changes to O01. Report unrelated opportunities separately. For an actual correction apply the W06 authority check. Small necessary improvements under DEC-05 require all six conditions and afterward reporting.

- Use the lowest sufficient layer that preserves the approved method and observes the intended effect. Check relevant intermediate states, errors and side effects. Derive expectations independently of application output and implementation logic. Avoid shared calculations that could hide the same defect in the test and application.
- Make assertions distinguish a valid result from a wrong value, skipped operation or duplicate effect. Check that assertions run on the intended path. Avoid timing assumptions and incidental implementation details that reject valid behavior. Never weaken coverage, skip checks or add retries to pass.
- Use project-owned setup, isolation, execution and cleanup under B03/B04 and K08–K10. Establish deterministic independent starting state. Preserve valid persistent data and protect other runs. Fail fast on invalid setup. Use bounded observable waits and repeat only operations proven safe.
- Keep code, generators, runners and configuration usable through ordinary project dependencies. Exclude NStack, plugin caches, personal records and external guidance files from runtime dependencies. Update approved consumers of a shared change and check each one.

## Assess code comments

When creating or modifying automation code, assess relevant comments as you write and review the affected diff. Apply the same criteria in refactoring, correction and review. Trace the code, callers, requirements and relevant history before judging a rationale or suppression.

- Avoid or remove comments that repeat obvious code, mislead, describe temporary history with no lasting value or add noise. Correct stale guidance. Prefer clearer names or structure when a comment explains avoidable complexity and the change is authorized.
- Preserve necessary business-rule rationale, non-obvious test preconditions, independent expected-result reasoning, test-data ownership, lifecycle and safety constraints, unusual design decisions, public API contracts and relevant limitations.
- Retain required tooling directives, safety-critical suppressions and legal notices. Check the rule and affected behavior before judging a suppression. Preserve unresolved rationale and report the uncertainty. Flag unsupported or unsafe workarounds for scoped investigation.

Keep edits within the approved task. Report issues outside scope without changing them. Use the existing engineering and independent review paths. Comment assessment grants no broader cleanup, separate reviewer or approval step.

## Return proof

Work in verifiable units. Check relevant guidance against the actual change. Inspect the actual diff, affected callers and relevant comments. Include the comment assessment in the existing review of the change. Use sufficient project checks proportionate to complexity, impact and risk. Choose project-specific methods. Require no universal automation unit layer or application-source tests. Prefer a focused failing-then-passing check for a clear inexpensive correction. Dedicated automation tests are optional where justified. Obtain applicable approval for additional mechanisms.

Record actual author and baseline. Return the exact artifact, changes, guidance application, checks, attempts, limitations and receipt to O01. Use [K07](../verify/SKILL.md) for independent application and automation assessment, generator and control proof and non-author verification. Link actual proof inputs to each attempt and check delivery separately. Verify changed and affected behavior and justified regression through W05. O01 audits the actual result and matching surface. Hold unsupported completion and state the missing proof.

## Example invocations

`/nstack:engineer-automation implement the approved partial refund scenarios in the automation project within the current grant and return local proof and regression limits`
