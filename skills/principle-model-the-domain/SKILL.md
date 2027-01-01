---
name: principle-model-the-domain
description: Represent domain states and transitions explicitly when branching obscures the rules.
user-invocable: false
---

# P15 model the domain

List the valid states, impossible combinations and permitted transitions. Distinguish intended behavior, observed results, ownership, grant validity and supporting evidence. For example, a completed run can have an inconclusive result. Avoid a single success flag for both.

Choose the simplest project representation that prevents invalid combinations and fits the actual access patterns. Consider a state model or keyed collection where scattered flags must change together. Keep clear local logic when a new abstraction would only add indirection. Show the affected cases and transitions to review. Leave schema and mechanism choices open.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
