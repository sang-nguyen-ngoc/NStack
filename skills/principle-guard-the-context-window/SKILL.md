---
name: principle-guard-the-context-window
description: Limit context cost during long tasks, large reads, repeated output and parallel work.
user-invocable: false
---

# P10 guard the context window

Bound each phase by its question, relevant files, expected evidence and stopping point. Account for worker and tool output. Delegate bulk examination with scoped standalone briefs when appropriate. Keep concise findings, gaps and retrievable evidence pointers in the primary context. Inspect the underlying material needed for audit. Read every triggered definition in full.

Avoid repeated raw payloads and unrelated history. Preserve independent information boundaries and original evidence. Use the common monitoring contract when context quality degrades or a boundary approaches. Identify a safe stopping point and advise the owner. Only the owner controls interruption, handover, pickup, switching and continuation.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
