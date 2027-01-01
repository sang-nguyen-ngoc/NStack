---
name: principle-type-system-discipline
description: Use the project type system to distinguish domain values and reject invalid states.
user-invocable: false
---

# P24 type system discipline

Where supported, give values with different meanings distinct types. For example, distinguish a target identifier from a test account identifier. Parse and validate external data at the boundary before using typed values. Derive shapes from authoritative schemas where available. Handle every supported variant and check that invalid combinations fail.

In an untyped project preserve the same distinctions through existing contracts and boundary checks. Verify behavior and live permissions independently of static checks. Report the prevented mismatch and remaining gaps. Do not introduce a language, compiler or dependency by implication.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
