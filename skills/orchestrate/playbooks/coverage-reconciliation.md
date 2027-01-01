# W10 Comprehensive coverage reconciliation

O01 starts this workflow only on explicit owner initiation. Use [common entry](../references/entry-contract.md), X01, B01, B02 and B05. Confirm the application, automation project, agreed features, available evidence, permissions and requested endpoint. Ordinary impact analysis stays in W02. A broad review grants no edits or execution.

## Establish the evidence by feature

1. Use [K01](../../explore/SKILL.md), [K02](../../impact/SKILL.md) and [K03](../../plan-tests/SKILL.md) to identify intended behavior, approved scenarios, deliberate exclusions, shared rules, dependencies and known implementation. Compare authoritative expectations with actual exploration and execution evidence. Keep unknown implementation and unresolved intent explicit. Never assume full application implementation.
2. Define every required feature slice and its evidence needs. Use [delegation](../references/delegation.md) and K04 for parallel read-only feature evidence collection where applicable. Give readers disjoint outputs and standalone briefs. Require cited findings, gaps, relevant checks and receipts. O01 audits each slice, resolves overlaps and checks for omitted features, including behavior discovered outside the existing map. A missing slice prevents a complete map. Apply OP-02 and B01 before replacement.
3. Assign one accountable owner for live functional exploration. Use W01 for needed exploration within actual authority, with K08, B03 and B04 for managed state. Reuse sufficient current evidence. Record the checked route, prerequisites and observations. Distinguish demonstrated unreachability from missing access or an untried route. Preserve evidence through cleanup. Hold unsupported claims.
4. Inspect actual tests, fixtures, generators, assertions, expected results, preconditions, configuration, execution membership and constraints. Use [K09](../../select-tests/SKILL.md) to check concrete availability. Keep functional domain, behavioral layer, suite membership and execution constraints independent. A file, label, count or passing result cannot establish coverage.

## Reconcile intended and actual coverage

For each obligation, cite its intent, implementation, availability and proof. Use [K07](../../verify/SKILL.md) for independent assessment of application behavior and automation adequacy. Check the actual path, independent oracle, meaningful assertions, intermediate outcomes and side effects. Identify material defects the test could miss. Preserve evidence of all attempts. Use the project's format without imposing a schema, external tool or numerical threshold.

Distinguish approved and implemented coverage from approved but missing automation. Record disabled or unselectable tests separately from weak verification, stale or conflicting expectations and insufficient evidence. Identify overlap, uncovered behavior, uncertain suitability, approved exclusions and deliberate omissions. Check other valid evidence before calling missing automation a functional gap. Distinguish unconfirmed implementation from an established missing feature. A test can have several limitations.

Apply K03's eight eligibility factors and lowest sufficient layer to each test or group with the same rationale. Preserve apparently similar tests that protect different conditions, layers or effects. Explain the evidence, reason, affected behavior and consequences of each proposed addition, correction, consolidation, migration, improvement or removal. Record meaningful exclusions. Return the reviewable plan and unresolved questions to O01.

## Route only the requested work

- Stop at assessment or proposal unless implementation is requested and authorized. For material changes use [W03](test-planning.md) and DEC-01/DEC-14 to obtain affected scenario approval. Preserve valid unaffected decisions. Use [W04](automation-implementation.md) and K05 for approved engineering.
- Route established failures through K06 and [W06](failure-investigation.md). Apply all six DEC-05 conditions for autonomous correction. Preserve original evidence. Use K11 for suspected application defects or open intent questions. Keep reporting and delivery authority distinct.
- For explicitly initiated structural work use [W09](repository-refactoring.md). Where refactoring and rationalization intersect, require DEC-08 equivalence before rationalization. Reconciliation alone cannot initiate a refactor.
- Before technical choices and engineering assignments, apply [X01 guidance](../references/project-context.md#external-technical-guidance) and B05. Recheck affected paths, callers, technology, references and role access. Refresh affected briefs and proof. Require fresh relying roles to read the full applicable definitions and relevant references. Use K07 to check actual changes and preserve project independence.
- Use K09, K10 and [W05](test-execution.md) for authorized verification and justified regression. Check data, safety, independent proof and attempts. Broad assessment supplies no whole-suite grant. Check the union of actual selections. Apply DEC-07. Route requested run reporting through K12.

Return the intended and actual coverage, discrepancies, evidence, proposals, approvals, actual changes, verification and outstanding gaps by feature. State which slices were unavailable, blocked, inconclusive or unverified. Report the supported endpoint. Withhold complete coverage claims while gaps or required proof remain unresolved.
