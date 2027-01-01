# B06 Continuity and recovery policy

## Monitoring

At startup or applicable explicit entry, assess both reliable measurement of current context usage and reliable delivery of notifications to the operating agent. If either is unavailable, disclose the limitation and request active owner monitoring. Never invent token counts or infer usage solely from model capacity or a context percentage.

When both are reliable, monitor autonomously. Apply the configurable initial behavior and approximate, overlapping advisory defaults below.

| Context usage | Response |
| --- | --- |
| Below 150k tokens | Operate normally, subject to task complexity and context quality. |
| Around 150k tokens | Assess remaining work, complexity and a suitable stopping point for handover. |
| Approximately 150k–200k tokens | Notify the owner near a suitable handover point. |
| Around or above 200k tokens | Strongly recommend handover before substantial additional work. |

Task complexity or context degradation can justify earlier notice. Compaction may occur earlier. These defaults are advisory. They set no host limits and trigger no automatic interruption, termination, handover or continuation. The owner controls handover, pickup, session switching and substantive continuation. Notices authorize none of these actions.

Use applicable approved thresholds from X01. Record the signal, delivery evidence, limitations and settings. Reassess reliability after a change of session, interface, model, project or delivery path. If a reliable channel fails, switch to the disclosed manual fallback. Even without counts, watch for lost constraints, repeated work and inconsistent recall. Recommend a safe stopping point when appropriate. Do not infer monitoring from hook registration, a status display or a historical measurement.

## State and authority

Use [X01 personal state](../references/personal-state.md) for current association, authorized local discovery, privacy, ownership, exclusion and non-Git transition. Use [B02 evidence](evidence.md) for provenance, pending effects, retention and consequential writes. Require safe coordination across all writers through commit. A durable record alone cannot prevent lost updates. If safe storage, exclusion or access is uncertain, hold affected writes and automatic reliance. Preserve existing state. Continue supported in-context work when durability is unnecessary.

## Pending effects

Before a consequential local or external operation whose interruption could leave an uncertain effect, the acting role applies B06 through the action boundary. In the [existing result](../SKILL.md#reconciled-result) identify the actor, action or attempt, target, intended effect, applicable grant and limits, pending state and the observation needed to reconcile it. Include an available correlation key or locator where needed to distinguish duplicates. B02 governs evidence, safe writers, privacy and authorized retention. Update with actual outcome and evidence. Distinguish prepared, approved, attempted, confirmed, failed and unknown. A lost response can follow a completed write.

An ordinary warning needs no persistent checkpoint. Require durable preservation only when recovery, retention or proof needs it. Verify permitted storage, access, exclusion and writer coordination. If the necessary information cannot survive through a compliant route, hold the dependent operation before starting. For an interruption, X01 and K13 use the same result to inspect actual state, surviving work, exposures, duplicates and cleanup. Verify external identity, content and status by authorized readback. Keep unknown effects open before retry or independently authorized compensation. Preserve explicit handover and pickup control.

For a required checkpoint use project-owned evidence and existing decision sources. Verify identity, version and provenance. Preserve decisive original failures and results where later recovery requires them. Use verified locators for the same findings. If required preservation fails, report the unsaved boundary and hold recoverability or dependent action. A lost witness cannot be replaced by a remembered verdict. A valid bounded in-context answer remains possible when durability is unnecessary.

Only explicit owner authorization or invocation starts [K13](../../continuity/SKILL.md) handover or pickup. Startup, resume and compaction can identify incomplete work. They cannot start a workflow, renew grants or repeat effects. Use [X01 recovery](../references/project-context.md#recovery-and-reassessment) for current facts.

A saved handover establishes a recoverable checkpoint only when the required record and evidence are available. A pickup establishes a current-state brief. Neither establishes completion of the original task. Native history supplements durable state and cannot undo remote effects or guarantee recovery after abrupt loss.
