---
name: design-methods
description: Analyze cross-function changes, compare materially uncertain designs, coordinate coverage or challenge a result.
user-invocable: true
---

# K04 Design methods

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Use O01 for endpoint selection and applicable [delegation](../orchestrate/references/delegation.md). O01 owns coordination, actual assignment and final audit. Use the selected workflow's required methods. Return a bounded design, comparison, coverage result or critique. Implementation, evaluation and changes require their own scope and authority.

## Frame the decision

Restate the intended outcome and define an observable completion predicate. Before any cross-function edit, including correction, trace affected systems, ownership, callers, dependencies, existing mechanisms, conventions, risks, evidence and blocking unknowns. Hold missing analysis. Apply [external guidance](../orchestrate/references/project-context.md#external-technical-guidance) before dependent choices. Give comparable candidates the same applicable constraints and permitted sources. Keep evaluator criteria separate. Identify the current approach, retention option, alternatives, trade-offs and required evidence. For nontrivial or cross-boundary changes compare two distinct shapes before coding. Prefer clear ownership, simple callers and a single path for each necessary operation.

For large or multi-part work, outline units, effort, ordering, decision points and evidence before starting. Put the riskiest unknowns and baseline checks first. Make each approved unit falsifiable. Check the actual result before advancing. Preserve negative results. If the check is flawed, correct and revalidate the check within authority. Pair applicable delegated work with independent assessment. Keep a decision trail under B02. Report verified, unsupported and inconclusive conclusions separately.

## Choose the method

- Use OP-02 for assignments and writer selection. A settled shared fix still needs analysis and applicable approval.
- Require competition when material uncertainty makes alternatives likely to diverge or a binding requirement calls for it. Size or multiple settled options alone do not trigger competition. Compare error handling, abstraction and test structure as relevant. Significant structural changes require the owner's decision before implementation.
- Use parallel investigation for distinct questions or coverage slices when access, safety and ownership allow. Use a race only for a question where the declared selection rule can answer the task.
- Require separate read-only adversarial challenge for contested designs and applicable independent assessments. Challenge requested or consequential assumptions early. Apply both competition and critique when required. Neither replaces K07 proof.

## Compare competing designs

1. Define the artifact, common grounding, constraints and measurable success criteria. Predeclare a separate evaluator rubric with concrete criteria, normally three to six. Keep it and peer outputs out of generation. Give each fresh [designer](../../agents/designer.md) the same task, requirements and access with a distinct owned output. Establish actual isolation before launch. Require at least two viable independent candidates.
2. Collect complete outputs, rationale, rejected alternatives and receipts. Identify dropouts, substitutions and any exposure. Reject contaminated comparisons. Check OP-02 and B01 remaining limits before any fresh replacement for missing or mismatched mandatory receipts. If fewer than two viable isolated outputs remain, report incomplete competition.
3. After generation, seek an authorized independent different-vendor read-only judge. Give the judge labeled outputs and the rubric. Record actual vendor evidence. Try supported alternatives when a request fails. If vendor identity is unknown, disclose that the vendor check did not run. If no qualifying cross-judge is available, disclose the skipped judge and proceed with primary comparison under Arena's fallback. Preserve mandatory independent proof and candidate isolation.
4. O01 reads every candidate in full and compares each criterion. Keep the independent assessment separate from generation and any candidate recommendation. Examine the judge's reasoning where available. Resolve disagreement against evidence and rubric ambiguity. Choose the most maintainable base that preserves invariants. Prefer a simpler interface when otherwise equivalent. If candidates diverge because the task is unclear, reframe and repeat within authority.
5. Revisit the alternatives and integrate useful differences deliberately. Record convergence where no graft is needed. Verify the resulting design against the original predicate and applicable proof requirements. Revisit framing or synthesis on failure. Report the base, reasons, judge outcome or limitation, graft sources, rejections, dropouts and actual checks.

## Investigate in parallel

Declare the required coverage and per-slice completion predicate. For a race or mixed assignment, specify first pass, rank all or best of before assigning arms. Give each worker a complete comparable brief and disjoint output. Partition only independent work. For measurements specify sample count, unit and order.

Collect terminal results, audit each receipt and consolidate evidence by slice. Report every established issue, gaps, dropouts and any race rule. Only valid results count. A race cannot replace missing required coverage. Preserve the original evidence and identify unresolved dependencies.

## Challenge a result

Give independent [critics](../../agents/critic.md) the exact draft or change, stated intent, relevant baseline and permitted read-only evidence. Include the applicable assessment method and K05 comment criteria for automation diffs. Seek counterexamples that would break the intended behavior. O01 checks the cited observations and reproductions on the permitted surface, rejects unsupported defect claims and merges duplicate causes. Report verified defects separately from untested risks, including rejected claims and reasons. No winner, graft or repair follows from critique. A clean result is limited to the reviewed scope.

## Example invocations

`/nstack:design-methods compare two isolated designs for checking refund balances against the approved rules`
