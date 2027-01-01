---
name: principle-outcome-oriented-execution
description: Plan approved phased migrations around a verifiable final outcome.
user-invocable: false
---

# P17 outcome oriented execution

Define the intended end state and the behavior, coverage and safety that must survive. Identify boundaries where an intermediate incompatibility is explicitly allowed. Keep it scoped, reversible and isolated from actual use. Hold any unapproved breakage or unmet dependency.

Sequence verified units with checks for each touched area. Avoid temporary compatibility code that has no consumer. At the planned endpoint verify the complete affected behavior and static contracts using the required methods and independent proof. Report unresolved differences and hold completion if required runtime evidence is missing.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
