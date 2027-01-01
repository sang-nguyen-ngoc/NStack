---
name: principle-foundational-thinking
description: Define ownership and data shape before adding logic to a QA capability.
user-invocable: false
---

# P09 foundational thinking

Trace reads, writes, lifetimes and consumers. Identify the owner of each fact and invariant, including who can change shared data concurrently. Choose a representation suited to the dominant access paths and isolate conflicting writers. Share a structure where callers share a contract. Keep distinct policies separate.

Sequence necessary shared checks and project foundations before dependent logic. Identify obsolete paths for authorized retirement. Give design the ownership map and evidence that the proposed boundaries cover real callers. Leave storage, language and synchronization choices to the approved project design.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
