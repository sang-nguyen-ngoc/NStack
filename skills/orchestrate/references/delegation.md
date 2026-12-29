# O01 Delegation protocol

This file owns the common OP-02 delegation contract. Read the actual role definition and applicable [design methods](../../design-methods/SKILL.md) and [verification](../../verify/SKILL.md). Hold a required assignment if its role, proof or controls are unavailable. O01 retains primary accountability and [B01](../policies/authority.md)/[B02](../policies/evidence.md)/[B05](../policies/readiness.md) apply to every actor.

## Before assignment

Record blocking first steps, independent workstreams, shared mutable state and smallest safe decomposition; retain n/a reasons and refresh at boundaries. Selected workflows own when delegated feature/bug/refactor implementation and independent proof are mandatory. A worker's inability to spawn does not waive the primary's duty. Primary plans, assigns, reviews, verifies and integrates; the implementer owns its slice rather than delegating indefinitely.

Give code-coupled work one writable owner. Use disjoint worker-owned artifacts or isolated candidate outputs for parallel writing. Worktrees isolate source only, not remote data or all information. Establish actual required isolation, access, mechanical protection and fresh context before relying on them. Prefer fresh standalone workers for follow-ups, retries and new items. Reuse only for justified costly live state that cannot reasonably move; disclose why and the inherited-context limits. Fork/resume is not automatically fresh independence. Delegate bulk reduction when context warrants, retaining concise attributable evidence pointers within current scope. Use B06 and K13 for incomplete worker effects. Account for active assignments at handover. Do not treat lost contact as cancellation or completion.

## Standalone brief

Include the following in each standalone brief.

- **Writing.** Give every delegate the absolute path to the common entry contract. Require the delegate to read and apply its [writing discipline](entry-contract.md#writing-discipline) before communicating and throughout the assignment. Keep all required evidence and receipt fields.
- **Task.** State the goal, bounded endpoint, exact current artifact, baseline and target identities, assigned slice and writable ownership.
- **Authority.** Specify the principal, project and operational scope, inherited grants and holds, prohibited actions and data, dependencies, applicable full-read principles and decision constraints. Include the assigned role and required information boundaries. Give complete canonical resource pointers as absolute paths from the installed root. Do not assume inherited instructions. Require the worker to read the full triggered definitions before deciding and return any actual changed-decision receipts under common entry.
- **External guidance.** For each relying role include the applicable source identities, verified locators, reference pointers, constraints, decisions, holds and expected checks. Keep external locators distinct from installed paths. Share only what B02 permits. Each fresh relying worker reads the complete applicable definition and relevant references before deciding, acting or judging. Confirm actual access and freshness through X01 and B05. Return a gap before dependent work if scope, access or identity differs. Parent visibility cannot establish worker access.
- **Data and execution.** Where applicable include the resolved selection, exact target, ownership, preconditions, allowed operations, conflicts, scheduling controls and attempt budget. Identify the applicable B03/B04 and K08–K10 definitions. Require evidence of all attempts and residue. Hold unproven controls.
- **Evidence.** Specify the actual verification method, independent oracle, completion predicate and expected receipt. For measurements, define the sampling method, what counts as a sample and the order.
- **Recovery.** Specify necessary cleanup, recovery and boundaries for operations with unknown outcomes.

The scoped SubagentStart hook may supplement a brief. It cannot replace it. Verify the loaded role, actual project, context delivery and restrictions. Brief built-in or unsupported workers explicitly and hold unsupported mandatory conditions. Share only necessary private context. Exclude broad records and credentials.

Apply [X01 model and effort preferences](project-context.md) and B05 actual supported native controls. For the primary and each role, record the current preference source, supported request route and effective configuration. Check host inheritance, managed limits, foreground/background access, permissions, actual fork or resume state and available tools. Distinguish preference, request, effective resolution, reliably observed executing model/provider/effort and unknowns. Disclose substitutions/unknown identity, never infer vendor diversity from two same-model executions or endpoint labels. No fixed map, settings edits or mandatory external-provider acquisition.

## Distinct coordination methods

Use the full K04 method for selection, evaluation and reporting. For W04 delegate feature implementation to A01. For W06 delegate investigation and correction while O01 owns reproduction and post-change proof. For W09 delegate mechanical edits and verify equivalence. For W10 use parallel feature evidence readers where applicable and a single accountable live exploration owner.

| Method | Required behavior |
| --- | --- |
| Competing design (Arena lineage) | At least two viable isolated candidates; identical applicable task/requirements/access briefs; separate outputs; no peer outputs/evaluator-only rubric during creation. Primary predeclares criterion-level rubric separately, reads every candidate fully, compares by criterion, chooses a base and deliberately grafts useful differences. Verify synthesis. Wild divergence requires reframing rather than averaging. Missing viable supply is incomplete. |
| Coverage fan-out/race | Declare required slices and, for a race/mixed shape, first-pass/rank-all/best-of before assignment. Every mandatory coverage slice needs a valid receipt. Disclose dropouts; aggregate only valid results. |
| Adversarial critique | Read-only findings, no fix/winner/graft grant. Parent checks claimed reproductions and deduplicates causes. Keep reproduced defects separate from labeled non-runnable risks; clean review is not universal safety. |

Arena cross-judging prefers an available independent different-vendor judge. Record actual vendor evidence; if unknown disclose that the vendor check did not run. Try supported authorized alternatives within the approved policy; when no qualifying judge is available disclose the skipped judge, preserve at least two candidates, isolation, primary comparison and synthesis proof. This optional judge fallback is not a waiver of competition. C079 trail assessment instead follows B02/S8-OD-01: prefer available authorized cross-vendor independent assessment, permit disclosed independent same-vendor NON-AUTHOR assessment when unavailable. Self-review supplies neither mandatory assessment nor proof.

## Role and actual restriction contract

| Role | Scope and required separation |
| --- | --- |
| A01 `agents/worker.md` | Scoped investigation/implementation; exact writable ownership, no recursive grant bypass or self-proof substitute. |
| A02 `agents/verifier.md` | Non-author of target, independent intended-result basis and actual matching-surface proof. No target authoring/fixing; authorized setup/run access is distinct. |
| A03 `agents/designer.md` | Viable isolated candidate outputs with identical briefs, no peer/rubric leakage or selected-design implementation authority. |
| A04 `agents/critic.md` | Read-only adversarial/comparison/rationale findings, no implicit corrections or winner selection. |

For A01 request only the assigned investigation or writing access. For A02 request inspection plus separately authorized proof access. For A03 request isolated analysis and output access. For A04 request read-only inspection. Exclude unnecessary tools, delegation and control routes. Where native restrictions cannot be established, hold any operation that requires them.

For each assignment record requested native tool allow/deny selection versus established effective inherited tools/permissions; necessary information boundaries; required mechanical controls, all relevant routes/writers, coverage and failure/recovery proof; known gaps; actual context mode and model/effort evidence. A brief is semantic scope, not containment. Broad shell/MCP/child/background paths cannot bypass required protection. Tool registration/allowlists/worktrees do not prove enforcement. Do not rely on plugin-agent permissionMode, hooks, mcpServers or initialPrompt for mandatory controls. Use one native role representation and supported actual controls; no second tree or universal sandbox/engine. Unknown mandatory restrictions or independence hold affected assignments/results; instruction-led obligations do not universally require added infrastructure.

## Receipt and primary audit

Worker returns PASS/ISSUES/BLOCKED with exact artifact/base/target identity, actual methods/evidence/freshness, changes/findings, actual scope/ownership, requested/effective/observed/unknown selections and controls, missing coverage, uncertainty, residue and incomplete effects. Include the assigned predicate, role, actual context mode, information separation, restrictions, changed-decision receipts where applicable and all established issues. For applicable guidance include the rule, resulting choice, artifact check or unresolved exception in this receipt. PASS refers only to the assigned predicate. If a mandatory identity, method or receipt is missing or mismatched, reject the result and withhold PASS for that obligation. Reassign the affected slice or verification obligation once to a fresh worker. Supply the relevant original brief and subsequent directives. Preserve independence and information isolation. Retain the prior result for primary audit. Give it to the replacement only when independence and isolation rules permit disclosure. If the gap persists after reassignment, report it explicitly and withhold unsupported PASS conclusions. Disclose dropouts; every required slice remains necessary.

O01 checks each result for clarity and completeness during the existing audit. O01 inspects actual diff/artifact and evidence, verifies applicable claims on the matching actual surface and checks current identity/equivalence after changes. Independent verifier must not author/fix its target. Green CI/compilation, author report or a role label cannot replace non-author proof. Missing workers, independent oracle/surface, safety or required evidence blocks dependent completion while unaffected authorized work proceeds. Optional repository delivery retains its own scoped cleanup/checks/comment-rationale assessment and independent delivery proof; local completion implies no commit/PR/merge or external action.
