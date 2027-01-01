---
name: principle-attack-the-premise
description: Challenge a shared assumption when two or more fixes fail the same check.
user-invocable: false
---

# P01 attack the premise

Before another fix, write the assumption all failed attempts relied on. Use the original evidence and each attempt to identify a permitted observation that would differ if the assumption were false. Make that observation. Compare which cases fail and which pass, including data, target and execution order.

If the assumption fails, trace the common condition it missed. For example, if failures follow a shared account across workers, investigate account ownership before adding waits. Give diagnosis the discriminating evidence and the proposed change in direction. If you cannot test the assumption, hold the next speculative fix.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
