# B06 Continuity and recovery policy

## Context monitoring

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

Before consequential operations preserve necessary pending action evidence under the current grant. Update it with actual outcomes. This is routine evidence work. Only explicit owner authorization or invocation starts [W11](../playbooks/session-continuity.md) handover or pickup. [K13](../../continuity/SKILL.md) handles bounded recall and recovery. Startup, resume and compaction can identify incomplete work. They cannot start a workflow, renew grants or repeat effects.

Classify each inherited claim independently. Mark known facts with current observation and evidence. Label inferred facts with their basis. Identify stale, invalidated, incomplete, unresolved and unknown items. Separate historical claims from revalidated evidence. Check actual records, project artifacts, workers, processes, data, runs, cleanup and external outcomes before reliance. Retain unresolved effects and their holds until reconciled. Reuse valid evidence. Recheck only affected claims after changes.

A saved handover establishes a recoverable checkpoint only when the required record and evidence are available. A pickup establishes a current-state brief. Neither establishes completion of the original task. Native history supplements durable state and cannot undo remote effects or guarantee recovery after abrupt loss.
