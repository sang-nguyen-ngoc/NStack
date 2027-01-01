---
name: principle-laziness-protocol
description: Choose the smallest sufficient change when considering abstractions, refactoring or repeated decisions.
user-invocable: false
---

# P11 laziness protocol

Locate the existing owner of the decision. Reuse its result where the same invariant applies. Compare a direct local change with an added layer or propagated flag. Prefer the simpler option that meets the approved behavior, error handling and evidence requirements. Avoid copying a policy or introducing an abstraction for hypothetical callers.

Show the affected paths and why the chosen change preserves coverage. Keep necessary distinctions, implementation delegation where OP-02 requires it, independent proof and safety controls even when they increase the diff.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
