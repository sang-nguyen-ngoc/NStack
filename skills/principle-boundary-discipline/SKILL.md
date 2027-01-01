---
name: principle-boundary-discipline
description: Place validation and error handling at the boundaries of automation and project data.
user-invocable: false
---

# P02 boundary discipline

Trace each input to the point where it crosses a trust boundary. Parse external responses, configuration, runner arguments and fixtures into project domain values there. Reject invalid or ambiguous values with an actionable error. Keep transport types and framework dependencies out of reusable decision logic. Extract pure decisions where the project supports them.

Inside a verified contract, remove redundant checks only when the invariant holds for every caller. Recheck permissions, target, ownership and live preconditions at the operation that depends on them. A validated identifier proves neither access nor current remote state. Show engineering or review which boundary protects each invariant.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
