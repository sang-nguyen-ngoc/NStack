---
name: principle-migrate-callers-then-delete-legacy-apis
description: Migrate all callers before removing an obsolete internal automation contract.
user-invocable: false
---

# P13 migrate callers then delete legacy apis

Use this approach for an approved coordinated simplification or refactor. Inventory consumers, including fixtures, runners, configuration, examples and external users. Establish whether any depend on compatibility. If the project cannot absorb a breaking change, hold removal and present the dependency.

Move consumers to the new contract in verified units. Update tests to assert the intended behavior. Preserve coverage and eliminate only checks tied solely to obsolete internals. Search for remaining callers and verify affected behavior before deleting the old path within the same approved change. Report migrated callers, evidence and any retained obligations.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
