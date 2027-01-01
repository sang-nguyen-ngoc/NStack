---
name: principle-explain-the-number
description: Explain a measurement before using it to choose a QA method or claim a benefit.
user-invocable: false
---

# P07 explain the number

Before measuring, state the decision, workload, result that would change it and expected noise. Compare equivalent authorized runs with the same scope, inputs, settings and success criteria. Retain run count, spread, method and workload with the number. Check errors, skips, caching, incomplete work, differing configurations and whether the measured part matters to the whole.

For a performance claim, use permitted run evidence such as counters or profiles to identify what limits further improvement. For an evaluation, check task completion, representative cases and whether differences persist across applicable trials and models. If variation exceeds the effect or a confound remains, report uncertainty. Give the decision maker the observed limiter or mark it unknown. Never infer a benefit from code inspection alone.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
