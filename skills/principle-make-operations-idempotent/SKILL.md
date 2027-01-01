---
name: principle-make-operations-idempotent
description: Design state changes to converge safely after retries or partial completion.
user-invocable: false
---

# P12 make operations idempotent

Read current authorized state and compare it with the intended outcome. Apply only a verified difference. Identify each possible interruption point, including a completed remote effect with a lost response. Establish how a later run distinguishes owned stale artifacts from live work and how it reconciles incomplete changes.

Check what happens on a second run and after each interruption. Use the applicable writer, ownership and recovery contracts. A temporary file and rename cannot establish writer coordination. For external effects require actual readback or sufficient duplicate prevention. Hold replay or compensation when the outcome, permission or safety is uncertain. Return the reconciled state and remaining unknowns.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
