---
name: principle-build-the-lever
description: Make nontrivial repeatable QA work reproducible with the smallest sufficient tool or check.
user-invocable: false
---

# P03 build the lever

For a few obvious edits, use direct inspection. For nontrivial repeated changes or comparisons, first work one representative unit by hand. Within the automation grant, reuse or build a small project-local script, generator or check. Run it against that unit and compare actual results with the independent expectation. Check a second run and interrupted state before relying on it.

Prefer deterministic work to discretionary fan-out. Use [OP-02](../orchestrate/references/delegation.md) for actor selection. Preserve required delegation and independent proof. For parallel work give all workers the same protected recipe, scope limits and verification criteria. Identify the actual reusable artifact and its run evidence. If creation or execution lacks authority, propose it and report the gap. Keep project deliverables independently usable. No application implementation, NStack change or commit follows from this choice.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
