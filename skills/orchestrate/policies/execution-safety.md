# B04 Execution safety

Apply to [K09 selection](../../select-tests/SKILL.md), [K08 data operations](../../manage-data/SKILL.md) and [K10 execution](../../execute-tests/SKILL.md). Read [B03](data-safety.md) for ownership and lifecycle. Use [B05](readiness.md) and [K07](../../verify/SKILL.md) to establish current control capability and proof.

## Assess the actual selection

Check the resolved tests and combinations of layer, suite, execution constraint and domain. Resolve contradictory constraints before admission. Require independently valid starting state for each test. A test must not rely on a previous test to prepare its data. Check whether a test can invalidate another's prerequisites, even when both start with valid state.

Prefer parallel execution. Separate independent mutable resources before serializing access to shared state. Identify each serial exception and its reason. Require evidence of impractical isolation, shared resource constraints or a real business workflow dependency. Ordered steps inside one E2E journey can run as one independent test alongside others. Preserve the order required by the behavior.

## Prove safe scheduling

Map resources, readers, writers, dependencies, ownership and conflicting operations across discovery, setup, use, recovery and cleanup. Include concurrent tests, workers, separate runs, users, background processes and interrupted operations. Check whether two actors can both discover missing data and create duplicates, restore over a newer change or clean up state still in use.

Require convenient parallel-only, serial-only and combined selection through project mechanisms. Inspect how the actual runner and target admit, order and isolate work. Require independent evidence that combined execution mechanically prevents unsafe overlap, including contention across runs, partial failure and cleanup. Check that protection lasts through the last dependent operation. Require evidence for the actual conflict, including concurrent discovery and cleanup. Tags, instructions, worktrees and manual splitting cannot prove this. Blanket serialization cannot replace parallel-first execution.

Return the admissible selection, constraints, serial reasons, control evidence and held conflicts. Recheck after changes to membership, resources, controls or active actors. Block affected execution if protection is absent or uncertain. Continue independently safe authorized work. For a demonstrated gap, present the missing control, alternatives, scope, dependencies and consequences to O01. Prefer sufficient existing mechanisms. Significant additions need owner approval. Use K05/W04 for approved project engineering. Require actual control proof before execution.
