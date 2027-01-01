---
name: principle-redesign-from-first-principles
description: Reconsider the whole design when a new requirement changes existing assumptions.
user-invocable: false
---

# P19 redesign from first principles

Read affected contracts, callers, project conventions and evidence. Describe what the design would look like if the requirement had applied from the start. Compare coherent alternatives with the current approach using intended behavior, risk, maintenance cost and migration impact. Include a minimal change where sufficient.

Show which assumptions and references would change, including tests, types, examples, documentation and rationale. Bring significant changes to the owner before implementation. Deliver approved changes in verified increments and preserve applicable equivalence and coverage. A design comparison grants no redesign authority.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
