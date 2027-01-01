---
name: principle-experience-first
description: Choose coverage and automation design for the people who depend on the result.
user-invocable: false
---

# P06 experience first

Identify the affected user journey, the owner making a coverage decision and the person maintaining the tests. Trace each proposed case or control to a meaningful outcome, risk or diagnostic need. Prefer clear failure feedback, usable setup and reliable recovery over implementation convenience. Compare alternatives on a representative journey before committing to a significant design.

Keep required scenarios, material variants and negative paths. Reduce friction without cutting meaningful coverage to reach a smaller count. Explain the trade-off to planning or engineering using the observed impact. Route visual judgment to human review.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
