# Using NStack development source

NStack is a native Claude Code plugin under private development. The source includes the [twelve workflows](../skills/orchestrate/SKILL.md#dispatch-by-responsibility-and-availability), shared policies and supporting resources. Operational use requires actual installation, authority and readiness. Intended initial platform is native Windows, without a WSL2 requirement or fixed Claude Code version floor. Required features are assessed for the actual account/provider/managed settings and interface: VS Code extension, integrated-terminal CLI and standalone CLI. None of those configurations has been operationally demonstrated by source authoring.

## Skill invocations

After authorized installation, use the skill name followed by a plain-language request. Specify the subject and where to stop. The links open examples. Native discovery and invocation remain unverified.

| Entry | Request |
| --- | --- |
| [`/nstack:setup <scope>`](../skills/setup/SKILL.md#example-invocations) | Check personal readiness for a new or existing project, including non-Git projects. |
| [`/nstack:orchestrate <task>`](../skills/orchestrate/SKILL.md#example-invocations) | Coordinate a task across the [available workflows](../skills/orchestrate/SKILL.md#dispatch-by-responsibility-and-availability). |
| [`/nstack:explain <request>`](../skills/explain/SKILL.md#example-invocations) | Restate, revise or explain text, refine a prompt, teach a topic or explain a decision. |
| [`/nstack:explore <feature>`](../skills/explore/SKILL.md#example-invocations) | Compare intended and observed behavior. Identify open questions. |
| [`/nstack:impact <change>`](../skills/impact/SKILL.md#example-invocations) | Trace affected behavior and propose regression coverage. |
| [`/nstack:plan-tests <scope>`](../skills/plan-tests/SKILL.md#example-invocations) | Assess automation value and propose a [scenario plan](../templates/scenario-plan.md) for review. |
| [`/nstack:engineer-automation <approved scope>`](../skills/engineer-automation/SKILL.md#example-invocations) | Implement approved automation with delegated changes and independent proof. |
| [`/nstack:diagnose <failure>`](../skills/diagnose/SKILL.md#example-invocations) | Investigate preserved failures and identify causes, uncertainty and next checks. |
| [`/nstack:bug-report <issue>`](../skills/bug-report/SKILL.md#example-invocations) | Prepare a defect report or an open intent question from evidence. |
| [`/nstack:execution-report <run>`](../skills/execution-report/SKILL.md#example-invocations) | Reconcile actual results, attempts and coverage gaps. |
| [`/nstack:manage-data <state>`](../skills/manage-data/SKILL.md#example-invocations) | Check prerequisites or perform authorized owned-data operations. |
| [`/nstack:select-tests <scope>`](../skills/select-tests/SKILL.md#example-invocations) | Resolve concrete tests, exclusions and gaps. |
| [`/nstack:execute-tests <selection>`](../skills/execute-tests/SKILL.md#example-invocations) | Run an authorized selection with verified state and scheduling. |
| [`/nstack:design-methods <decision>`](../skills/design-methods/SKILL.md#example-invocations) | Compare designs, coordinate coverage or challenge a proposed approach. |
| [`/nstack:verify <claim>`](../skills/verify/SKILL.md#example-invocations) | Assess application behavior or automation adequacy against independent expectations. |
| [`/nstack:continuity <mode>`](../skills/continuity/SKILL.md#select-the-requested-endpoint) | Request handover, pickup, recall or recovery. Pickup stops at the current-state brief. |
| [`/nstack:improve <problem>`](../skills/improve/SKILL.md#example-invocations) | Examine recurring problems and propose an NStack improvement. |

Each entry uses O01 and the same readiness, authority, principle, delegation and proof checks. Invocation alone grants no adoption, evaluation, execution or mutation. A plan or regression proposal grants no execution. Obtain scenario approval before implementation. Hold dependent work when actual evidence or required capabilities are missing.

For a named principle, ask `/nstack:explain` or `/nstack:orchestrate` to examine or apply it. Both use the [24 contextual definitions](../skills/orchestrate/references/entry-contract.md#principle-index).

## Readiness and authority

Setup and ordinary entries use one [common entry](../skills/orchestrate/references/entry-contract.md) and [O01 coordinator](../skills/orchestrate/SKILL.md). A successful setup response alone does not prove readiness. Discover and list mechanisms within existing access. Present findings, limits and proposed evaluations. Obtain owner authorization before operational evaluation. Present actual results for owner confirmation of suitability before reliance. Obtain explicit authorization for the permitted usage scope. One explicit instruction may cover multiple gates when its timing, terms, evidence and scope satisfy each. Reuse valid unchanged confirmations; new needs/material changes trigger affected reassessment. Complete unaffected supported portions while reporting unavailable, insufficient, unauthorized, stale or unverified dependencies separately.

Installation, personal adoption, discovery, evaluation, suitability, usage and substantive QA action are separate. No implied application-source fixes, automatic external report delivery, whole-suite run, Git action or self-change. Use the approved workflow, delegation and independent proof for automation engineering. [B01](../skills/orchestrate/policies/authority.md) owns gates; [B05](../skills/orchestrate/policies/readiness.md) owns capability establishment. Do not bypass them by direct file or skill invocation.

## Data and execution

Use [B03](../skills/orchestrate/policies/data-safety.md) for ownership and [B04](../skills/orchestrate/policies/execution-safety.md) for scheduling. For an authorized run [W05](../skills/orchestrate/playbooks/test-execution.md) checks concrete membership, grant, individual state, independent proof and project controls. A whole regression suite needs approval or a defined prior grant covering the run. K10 preserves every attempt and limits automatic repetition. Missing safety or proof holds dependent work. Use W06 for failure investigation. Use W08 for requested execution reporting.

## Engineering and diagnosis

Use [W04](../skills/orchestrate/playbooks/automation-implementation.md) for an approved scenario and current implementation grant. Use [W06](../skills/orchestrate/playbooks/failure-investigation.md) for an existing failure. Preserve original attempts. Diagnosis alone ends before repair. A correction needs its own authority, delegated implementation and independent proof on the relevant surface.

[External technical guidance](../skills/orchestrate/references/project-context.md#external-technical-guidance) can refine a technical choice. Optional skills may be absent. For user-only reference use, designate a particular skill or a defined category or source scope. For example, an owner can designate relevant technical best practices under the project's `.claude/skills` directory for reference use. Actual access and task scope still apply. This does not invoke skills or authorize commands.

## Refactoring and coverage reconciliation

Use the [orchestration examples](../skills/orchestrate/SKILL.md#example-invocations) to initiate either workflow. State the repository or features, evidence scope and stopping point. For [W09](../skills/orchestrate/playbooks/repository-refactoring.md), approve significant structural changes before implementation. Establish intended equivalence before rationalizing coverage. For [W10](../skills/orchestrate/playbooks/coverage-reconciliation.md), reconcile each feature against actual implementation, availability and proof. A proposal grants no edits. Material scenario revisions require affected approval. Execution and delivery keep their own gates.

## Personal state and ordinary project deliverables

The [X01 protocol](../skills/orchestrate/references/personal-state.md) specifies the default location for authorized personal records inside the associated project, partitioned by principal and workspace. It requires exclusion before record creation in Git, continuing checks of access, exclusion and identity, safe writer coordination and safeguards for later Git initialization. No actual records, grants, exclusions or project configuration are shipped/created by these source files. The startup lookup uses SID and a project path digest. Verify physical association and safe writers separately. Inability to establish sufficient safety holds affected persistence and dependent automatic reliance; bounded explicit in-context work can continue where sufficient.

Automatic activation requires individual project enablement and actual supported startup supply. The [startup hooks](../hooks/hooks.json) use the [read-only helper](../scripts/startup-context.ps1) for SessionStart and the four NStack SubagentStart roles. They supply a preflight for a matching enabled record. Actual activation requires the full current X01 checks. The helper cannot prove effective exclusion or current approval. Missing support, blocked execution, timeout, no output or failed delivery require explicit entry and reassessment. Check the installed executable and loaded plugin for the actual interface. Do not bypass execution policy. Explicit entries do not require automatic enablement. Never infer adoption/readiness/grants from copied records, another user's run or installation. Disablement intent can be prepared via setup; if actual safe change/readback cannot be established, report that and offer owner-controlled native disablement/explicit-only use. Do not claim automatic activation disabled from a proposal or cancel unrelated effects.

Automation projects keep their own code, tests, generators, configuration, runners and sufficient mechanisms. They must be independently usable without NStack, plugin-cache, private-state or external guidance dependencies. Contributors reuse sound shared engineering knowledge; their personal local readiness/grants remain separately established. Personal records default local and are not shared through Git. Sharing approved sanitized engineering evidence transfers no grants.

## Evidence, interruptions and monitoring

Use [design methods](../skills/design-methods/SKILL.md) and [verification](../skills/verify/SKILL.md) with the four scoped roles under [delegation](../skills/orchestrate/references/delegation.md). Actual worker access, isolation, effective controls and independent proof require evidence.

[B02](../skills/orchestrate/policies/evidence.md) requires actual identities/methods/confidence, original failure/all-attempt evidence and safe classification/retention. Missing proof stays missing; screenshots are diagnostic, not automated visual oracles. Protect sensitive data and active investigation evidence; external submission/attachment needs substantive approval. Reconcile unknown external outcomes before retry; no blind replay after interruption.

Follow [B06](../skills/orchestrate/policies/continuity.md) for measurement, notification delivery and active owner monitoring when either is unavailable. Use the [continuity modes](../skills/continuity/SKILL.md#select-the-requested-endpoint) for explicit checkpoints, reconciliation and bounded history or recovery checks. Unknown effects require actual reconciliation before any retry. [K13](../skills/continuity/SKILL.md) owns these actions. Use [K14](../skills/improve/SKILL.md) for evidence-led proposals. Product edits require separate approval.

## Reporting and delivery

Use [W07](../skills/orchestrate/playbooks/bug-reporting.md) for issue evidence and [W08](../skills/orchestrate/playbooks/execution-reporting.md) for actual run records. Use the project format or the [bug](../templates/bug-report.md) and [execution](../templates/execution-report.md) prompts. Drafts work offline. State the endpoint and identify missing proof. For delivery specify the destination, content and actions, including attachments. Apply [B01](../skills/orchestrate/policies/authority.md) to substantive approval and action authority. Check actual project access and [delivery outcomes](../skills/orchestrate/SKILL.md#coordinate-reporting-and-delivery) separately.

## Operational prerequisites

Missing mandatory resources hold dependent functionality. Actual project capabilities, independent surfaces/oracles/workers, mechanical safety, effective privacy/exclusion and reliable recovery remain separately assessed operational prerequisites.

## Future installation, updates and removal

Default direction is user-level installation of `nstack@nstack-marketplace` from the standalone repository-root catalog. Current metadata is unreleased development source; no approved release version or NStack-wide product license is selected. Before release-bearing distribution obtain owner-approved source revision/version/terms and sufficient reproducible source resolution. A mutable default branch is not an approved release. Relative catalog source `./` requires a repository/directory catalog root; a raw JSON URL alone does not supply relative plugin resources.

For a future authorized operator, inspect approved provenance, actual supported native management/schema/interface and private repository access, then separately authorize catalog registration, installation or update. This document performs none. Distinguish catalog refresh, intended artifact, installed artifact and actual loaded components per session/interface; command success is not loading proof. Verify material capability/protocol changes, disclose partial/unknown outcomes and hold affected functionality. Establish a supported restoration/loading path before an authorized update where available; no native rollback capability is assumed. No automatic settings change or personal-state migration/material grant reinterpretation.

Uninstall, catalog removal, personal cleanup, exclusion removal and external process termination have distinct scopes. Preserve project deliverables and personal records absent explicit approved cleanup under X01. Use the [maintenance guide](maintenance.md) for approved changes. [Provenance](provenance.md), [NOTICE](../NOTICE.md) and [upstream license](../LICENSE.upstream) preserve source attribution from implementation.
