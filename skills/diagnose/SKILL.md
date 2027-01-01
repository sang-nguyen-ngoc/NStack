---
name: diagnose
description: Investigate current or historical failures and distinguish observations, causes, uncertainty and project report terms.
user-invocable: true
---

# K06 Failure diagnosis

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Use [O01](../orchestrate/SKILL.md) and [W06](../orchestrate/playbooks/failure-investigation.md) for existing failures, including setup failures and failures outside the implementation scope. A diagnosis request ends with findings and proposed action. Restrict read-only diagnosis to permitted observations and preserved evidence. It grants no repair, application-source change or submission.

## Establish the failure

Preserve the original evidence and all attempts under [B02](../orchestrate/policies/evidence.md). Identify the exact test, revision, target, runner, configuration, execution identity, selection, data, preconditions, timing and cleanup. Record the actual failed behavior, meaningful signatures and available diagnostics. Distinguish first failure, retry pass, persistent failure, invalid setup and unknown effects.

At individual failure intake route the original failure and runner history to K10 via W06 before investigation. For historical evidence use [X01 recovery](../orchestrate/references/project-context.md#recovery-and-reassessment). Check completeness, historical and current applicability separately. Hold unsupported current claims.

Use [K01](../explore/SKILL.md) and [K07](../verify/SKILL.md) to establish intent independently of the test. Compare the required result, current application behavior and what the automation actually observes. Check historical rationale against current requirements. Mark gaps and interpretations. An assertion, message or retry result alone cannot establish cause.

## Discriminate between explanations

Use the [delegation contract](../orchestrate/references/delegation.md). O01 owns reproduction and verification. OP-02 selects direct bounded inquiry or distinct investigation for material competing causes, expertise, coverage gaps or independence. Require delegated causal investigation before correction. Apply [external technical guidance](../orchestrate/references/project-context.md#external-technical-guidance) when it bears on the cause, diagnostic method or correction. A deviation is a lead. Establish its effect before attributing a failure.

1. Trace the failure back through the relevant application interaction, test logic, setup, data, environment, infrastructure, dependencies, timing and interference. Identify the earliest divergence. Check affected callers and neighboring behavior with [K02](../impact/SKILL.md).
2. Form competing explanations. For each, state the observation that would distinguish it and the evidence that would refute it. Choose the smallest safe authorized check that separates plausible causes. Preserve contrary findings. Reassess after each observation.
3. For captured evidence identify the format, origin, time and target. Preserve the original. Delegate bulk reduction when needed and cite the relevant events. Compare matched captures where available. An unpaired trace may support a hypothesis. Disclose missing attribution. For live investigation use the permitted matching interface and check effects before probing. Require current authority and readiness for instrumentation or new captures.
4. Verify the causal mechanism against actual evidence. Check whether it explains the observed conditions and whether another explanation fits. If reproduction or independent proof is missing, report the limit and the next discriminating check. Keep confirmed causes, supported hypotheses, unresolved contributors and insufficient evidence distinct.

## Classify the result

Use the seven QAR-10 classes. Keep observed failure patterns distinct from causal conclusions. Identify which observations support each finding. Intermittency can coexist with an established cause.

| Class | Evidence to examine |
| --- | --- |
| Product defects | Direct application behavior violates established intent or independently demonstrates harm. |
| Automation defects | The test, helper, assertion or setup logic misrepresents the intended behavior or fails to observe it. |
| Test-data issues | Actual prerequisites, ownership, values or dependencies differ from valid starting state. |
| Environment issues | Configuration, access, connectivity, infrastructure or service readiness affects the result. |
| Outdated expectations | Current authoritative rules differ from the expectation encoded in the test. |
| Intermittent failures | Equivalent attempts differ. Preserve the failed and passing evidence and investigate the variation. |
| Unresolved causes | Evidence cannot discriminate between explanations or establish a mechanism. |

Map each applicable project term separately from these classes. Distinguish application, automation, data or cleanup, environment or infrastructure, execution or configuration, expected or acknowledged failure and inconclusive outcomes. Record acknowledgement, known issue, expectation, validity, configuration, confidence and applicability independently. Prior acknowledgement cannot settle intent. Invalid setup cannot prove product behavior. Preserve focus exclusions, hook stops, ignored exceptions, absent retries and missing coverage. Keep separate rules and competing explanations distinct. Flag unresolved mappings. Send all material findings including reviewer additions outside selection to O01 for disposition.

Under DEC-06 explain any demonstrated harm independently of the undefined desired behavior. Keep the expected result open as a question or suggestion. Investigate material uncertainty and request owner clarification. Never copy defective behavior into an expectation.

Return evidence, cause class, confidence, reproduction conditions, remaining questions, affected scope and proposed action to O01. Keep routine DEC-02 data recovery separate from DEC-05 correction. For suspected or confirmed product defects retain reproduction conditions, expected basis or open question, observed effects, any demonstrated harm and confidence for K11. Preserve execution evidence for K12. Return these handoffs to O01 for the requested reporting scope.

## Example invocations

`/nstack:diagnose investigate the failed refund test using the preserved attempts and authorized observations, report the cause and gaps, and stop before repair`
