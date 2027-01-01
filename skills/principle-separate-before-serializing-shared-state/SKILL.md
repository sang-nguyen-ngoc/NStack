---
name: principle-separate-before-serializing-shared-state
description: Separate independent writes before serializing access to shared state.
user-invocable: false
---

# P20 separate before serializing shared state

Map each writer, reader and affected resource, including remote data and cleanup. Determine whether actors publish independent facts or must preserve one joint invariant. Give independent facts distinct owned targets and combine them at read time where safe. Separate fields in one file still share a writer boundary. Worktrees cannot isolate remote data.

For necessary sharing, require demonstrated coordination covering all writers through commit and recovery. Verify actual isolation or serialization and failure behavior before use. Instructions alone cannot exclude competing writes. Give scheduling the evidence and hold unsafe overlap or unresolved ownership.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
