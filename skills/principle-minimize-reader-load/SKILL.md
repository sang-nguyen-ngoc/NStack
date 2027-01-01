---
name: principle-minimize-reader-load
description: Reduce the layers and hidden state a reader must trace during review.
user-invocable: false
---

# P14 minimize reader load

Trace a representative value from its source to the decision it affects. Identify every writer. Prefer local values, explicit returns and derived facts to mutable globals or synchronized copies. Remove forwarding wrappers and unnecessary adapters when the approved change preserves behavior. Name each invariant at its owning boundary.

Ask whether a new maintainer can locate the value and its writers in about 30 seconds. Use a difficult trace to identify the next simplification. Keep distinct authority, evidence and readiness owners and every required safety check.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
