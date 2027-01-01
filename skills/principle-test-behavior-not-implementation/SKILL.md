---
name: principle-test-behavior-not-implementation
description: Test intended observable behavior through the relevant interface.
user-invocable: false
---

# P23 test behavior not implementation

Choose concrete inputs and independently establish the expected result from the requirement. Verify preconditions, returned values, relevant errors, readable state and external effects. Check the error distinction callers depend on. Pair a prohibited effect with a valid case that exercises the observation mechanism.

Ask whether a wrong value, skipped effect or duplicate effect would fail the test. Then ask whether an internal rewrite preserving observable behavior would pass. Repair loose, circular or implementation-dependent assertions. Preserve required coverage and report remaining blind spots. Verification depth and methods depend on risk and project mechanisms. Screenshots support diagnosis and human review.

Apply this constraint within the selected task under [common entry](../orchestrate/references/entry-contract.md). It grants no action. Follow the [entry rule for changed choices](../orchestrate/references/entry-contract.md#changed-choices).
