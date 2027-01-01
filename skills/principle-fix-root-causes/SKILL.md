---
name: principle-fix-root-causes
description: Trace a failure to the first incorrect decision or missing handling before proposing a correction.
user-invocable: false
---

# P08 fix root causes

Reproduce within scope or preserve the original evidence and report why reproduction is unavailable. Compare intended behavior, real preconditions and observed state. Trace backwards through the permitted application interface, data, environment and automation. Use authorized diagnostics to distinguish a causal explanation from correlation.

For legitimate input, locate the missing handling. For impossible state, find its producer. Check other affected cases with the same fault. Avoid retries, swallowed errors and weaker assertions that hide symptoms. Propose a low-cost diagnostic when the deciding evidence was hard to obtain.

Give diagnosis the cause, counterevidence and remaining uncertainty. Route suspected product defects to investigation and reporting. Only authorized automation corrections may proceed under their own gates.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
