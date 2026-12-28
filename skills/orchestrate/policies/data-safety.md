# B03 Data and environment safety

Apply DEC-02 whenever a test, investigation or proof needs state. [K08](../../manage-data/SKILL.md) performs operations. Use [B01](authority.md) for authority, [B05](readiness.md) for mechanism readiness, [B02](evidence.md) for evidence and [B04](execution-safety.md) for noninterference throughout the lifecycle.

## Establish the boundary

Use [X01](../references/project-context.md) to identify the actual project, target, environment, tenant, account and configuration. Check service readiness, connectivity, dependencies, credential scope and effective permissions, including database access. Recheck after a switch. Dedicated and shared environments follow the same policy. A label, credential, plan or execution request grants no blanket access. Production writes are prohibited by default, including indirect writes through tests, helpers or cleanup.

Identify each required record, purpose, owner, required initial state, current state, business rules, allowed operations and affected dependents. Use project conventions and actual evidence of ownership. Require meaningful readable names, automation identification and unique identities where needed. A historical ID or naming pattern alone cannot establish current suitability or ownership.

- **Persistent automation-owned prerequisites** may be reused after current validation. Retain valid records and protect other tests' starting state.
- **Temporary execution-owned data** belongs to a specific execution. Establish who can clean it up, when and under which retention and dependency constraints.
- **Stable project or shared reference data** is read-only. Verify suitability before reuse.
- **Unrelated or externally owned data** includes a colleague's mutable records. Exclude it from test prerequisites and cleanup.
- **Unknown ownership or state** requires investigation. Hold affected use or mutation until resolved. Ask the owner when evidence cannot settle a material question.

## Admit each operation

Allow reads within authorized investigation and verification. Check actual effects of nominal reads. Prefer read-only database access. Within established grants, allow necessary routine creation, modification, restoration, replacement and safe cleanup of automation-owned data without repeated approval. Check the actual target, ownership, permissions, business rules, current state and mechanical protection against interference before each effect. Include discovery, setup, use, recovery and cleanup by other tests, workers, runs, users and processes. Hold conflicting operations when protection is unproven.

Require separate approval and actual permission for unrelated modification or deletion, bulk deletion or resets and environment configuration changes. A generic teardown never deletes unrelated records or valid persistent prerequisites. Protect external changes. Do not overwrite them silently. Preserve and investigate unexpected state before recovery. Never change business rules or manipulate data to conceal a defect. Routine owned-data recovery follows DEC-02. Actual automation corrections follow B01 and DEC-05.

Return the admissible operations, state checks, isolation and cleanup obligations, or the specific hold with evidence, residue and recovery needs. Revalidate affected decisions when facts change.
