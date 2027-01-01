# Using NStack

Start with the [installation and setup instructions](../README.md#getting-started). The [eight playbooks and direct capabilities](../skills/orchestrate/SKILL.md#dispatch-by-responsibility-and-availability) share the same policies. Check the features available to your account, provider and interface under your organization's settings. NStack has no fixed Claude Code version floor. Installation and runtime behavior still need verification.

The [writing discipline](../skills/orchestrate/references/entry-contract.md#writing-discipline) applies during NStack tasks, including delegated work. Ask for an explanation or a revision of existing text through `/nstack:explain` or a request routed by the coordinator.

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
| [`/nstack:engineer-automation <approved scope>`](../skills/engineer-automation/SKILL.md#example-invocations) | Implement approved automation with scoped authorship and independent proof. |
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

Invoke setup, orchestration, automation implementation, data management, test execution and continuity explicitly. Claude Code can also select the other public skills when relevant. Each entry uses the common writing and monitoring rules. Load the required decisions for the requested work. A direct factual explanation can use just the permitted source, entry, monitoring and explain instructions. Navigation and broader tasks use coordinator dispatch. Invocation alone grants no adoption, evaluation, execution or mutation. A plan or regression proposal grants no execution. Obtain scenario approval before implementation. Hold dependent work when actual evidence or required capabilities are missing.

The [24 principles](../skills/orchestrate/references/entry-contract.md#principle-index) provide contextual guidance. They are hidden from the public command menu. Ask `/nstack:explain` to explain a named principle or `/nstack:orchestrate` to apply it to a decision.

## Readiness and authority

Setup and ordinary entries use one [common entry](../skills/orchestrate/references/entry-contract.md) and [coordinator](../skills/orchestrate/SKILL.md). A successful setup response alone does not prove readiness. Discover and list mechanisms within existing access. Present findings, limits and proposed evaluations. Obtain owner authorization before operational evaluation. Present actual results for owner confirmation of suitability before reliance. Obtain explicit authorization for the permitted usage scope. One explicit instruction may cover multiple gates when its timing, terms, evidence and scope satisfy each. Reuse valid unchanged confirmations; new needs/material changes trigger affected reassessment. Complete unaffected supported portions while reporting unavailable, insufficient, unauthorized, stale or unverified dependencies separately.

Installation, personal adoption, discovery, evaluation, suitability, usage and substantive QA action are separate. No implied application-source fixes, automatic external report delivery, whole-suite run, Git action or self-change. Use the approved workflow, writer selection and independent proof for automation engineering. The [authority policy](../skills/orchestrate/policies/authority.md) defines required approvals. The [readiness policy](../skills/orchestrate/policies/readiness.md) defines how to establish capabilities. Both apply to direct file or skill invocation.

## Data and execution

Check [data ownership](../skills/orchestrate/policies/data-safety.md) and [safe scheduling](../skills/orchestrate/policies/execution-safety.md). Before an authorized [test run](../skills/orchestrate/playbooks/test-execution.md), confirm the exact test selection, permission, individual state, independent proof and project controls. A whole regression suite needs approval or a defined prior grant covering the run. [Test execution](../skills/execute-tests/SKILL.md) preserves every attempt and limits automatic retries. Pause dependent work if safety or proof is missing. Use [failure investigation](../skills/orchestrate/playbooks/failure-investigation.md) for failures and [execution reporting](../skills/execution-report/SKILL.md) when requested.

## Engineering and diagnosis

Use [automation implementation](../skills/orchestrate/playbooks/automation-implementation.md) for an approved scenario and current implementation grant. Use [failure investigation](../skills/orchestrate/playbooks/failure-investigation.md) for an existing failure. Preserve original attempts. Diagnosis alone ends before repair. A correction needs delegated causal investigation, a distinct authorized writer and independent proof on the relevant surface. Use [writer selection](../skills/orchestrate/references/delegation.md#selecting-the-writer-and-investigator). One worker normally writes. A scoped implementation grant can authorize direct coordinator edits when the change is bounded, behavior settled, consumers known, effects controlled, ownership exclusive and independent proof feasible. All engineering gates still apply.

## External technical guidance

Keep language and framework guidance in the project that uses it. NStack checks applicable guidance before technical decisions, including delegated work. TypeScript and Cypress are optional project choices. NStack bundles neither.

For example, a TypeScript project can maintain this standalone file at `.claude/skills/typescript-best-practices/SKILL.md`.

```markdown
---
name: typescript-best-practices
description: Review TypeScript test helpers and API response handling.
disable-model-invocation: true
user-invocable: true
---

Treat unvalidated API data as unknown. Check the response shape before
reading fields. Report a missing balance separately from a zero balance.
```

The [Claude Code skill settings](https://code.claude.com/docs/en/skills) reserve invocation for the user. To let NStack consult the text, give a standing instruction in the project's existing guidance or in your request.

> For this project's TypeScript test work, I designate the technical best practices in .claude/skills/typescript-best-practices/SKILL.md for reference use only.

You can designate a single skill, a defined category or a bounded source such as applicable technical best practices under the project's `.claude/skills/`. A valid designation carries forward within its scope. Without one, NStack excludes user-only content. The designation grants no invocation, command execution, tool activation, hooks, agent execution or additional access. Only you can invoke the example skill directly.

Each relying agent checks the actual source, permissions, relevance and freshness. It reads the full applicable definition and relevant references before relying on them. Disabled or denied sources remain excluded. Reassess changes to the project, guidance or access. If optional guidance is absent, use available project evidence. If a required rule is inaccessible or a material conflict remains unresolved, report the gap and pause the affected decision. See [project context](../skills/orchestrate/references/project-context.md#external-technical-guidance) and [guidance access](../skills/orchestrate/policies/readiness.md#assess-guidance-access).

## Refactoring and coverage reconciliation

Use the [orchestration examples](../skills/orchestrate/SKILL.md#example-invocations) to initiate either workflow. State the repository or features, evidence scope and stopping point. For [repository refactoring](../skills/orchestrate/playbooks/repository-refactoring.md), approve significant structural changes before implementation. Establish intended equivalence before rationalizing coverage. For [coverage reconciliation](../skills/orchestrate/playbooks/coverage-reconciliation.md), reconcile each feature against actual implementation, availability and proof. A proposal grants no edits. Material scenario revisions require affected approval. Execution and delivery keep their own gates.

## Personal state and ordinary project deliverables

The [personal-state protocol](../skills/orchestrate/references/personal-state.md) specifies the default location for authorized personal records inside the associated project, partitioned by principal and workspace. It requires exclusion before record creation in Git, continuing checks of access, exclusion and identity, safe writer coordination and safeguards for later Git initialization. No actual records, grants, exclusions or project configuration are shipped/created by these source files. The startup lookup uses SID and a project path digest. Verify physical association and safe writers separately. Inability to establish sufficient safety holds affected persistence and dependent automatic reliance; bounded explicit in-context work can continue where sufficient.

Automatic activation requires individual project enablement and actual supported startup supply. The [SessionStart hook](../hooks/hooks.json) use the [read-only helper](../scripts/startup-context.ps1) for startup, resume, clear, compact and fork. Each role starts from its own brief. The helper supplies a candidate for a matching enabled record. Actual activation requires all current personal-state checks. The helper cannot prove effective exclusion or current approval. Missing support, blocked execution, timeout, no output or failed delivery require explicit entry and reassessment. Check the installed executable and loaded plugin for the actual interface. Do not bypass execution policy. Explicit entries do not require automatic enablement. Never infer adoption/readiness/grants from copied records, another user's run or installation. Disablement intent can be prepared via setup; if actual safe change/readback cannot be established, report that and offer owner-controlled native disablement/explicit-only use. Do not claim automatic activation disabled from a proposal or cancel unrelated effects.

Automation projects keep their own code, tests, generators, configuration, runners and sufficient mechanisms. They must be independently usable without NStack, plugin-cache, private-state or external guidance dependencies. Contributors reuse sound shared engineering knowledge; their personal local readiness/grants remain separately established. Personal records default local and are not shared through Git. Sharing approved sanitized engineering evidence transfers no grants.

## Evidence, interruptions and monitoring

Before dispatch or other consequential actions with uncertain interruption effects, preserve pending identity and the reconciliation check in the [task result](../skills/orchestrate/SKILL.md#reconciled-result). Hold dependent actions when necessary preservation or controls are missing. A valid counterexample fails the claim. A disputed decisive witness or missing proof holds acceptance. Check consumed inputs throughout proof and delivery separately.

Use [design methods](../skills/design-methods/SKILL.md) and [verification](../skills/verify/SKILL.md) with the four scoped roles under [delegation](../skills/orchestrate/references/delegation.md). Actual worker access, isolation, effective controls and independent proof require evidence.

[Evidence policy](../skills/orchestrate/policies/evidence.md) requires actual identities/methods/confidence, original failure/all-attempt evidence and safe classification/retention. Missing proof stays missing; screenshots are diagnostic, not automated visual oracles. Protect sensitive data and active investigation evidence; external submission/attachment needs substantive approval. Reconcile unknown external outcomes before retry; no blind replay after interruption.

Follow [the continuity policy](../skills/orchestrate/policies/continuity.md) for measurement, notification delivery and active owner monitoring when either is unavailable. Use the [continuity modes](../skills/continuity/SKILL.md#select-the-requested-endpoint) for explicit checkpoints, reconciliation and bounded history or recovery checks. Unknown effects require actual reconciliation before any retry. Use [the improvement skill](../skills/improve/SKILL.md) for evidence-led proposals. Product edits require separate approval.

## Reporting and delivery

Use [bug reporting](../skills/bug-report/SKILL.md) for issue evidence and [execution reporting](../skills/execution-report/SKILL.md) for actual run records. Use the project format or the [bug](../templates/bug-report.md) and [execution](../templates/execution-report.md) prompts. Drafts work offline. Preserve every material finding, including failed and missing cases, and its disposition. State the endpoint and identify missing proof. For delivery specify the destination, content and actions, including attachments. Apply [the authority policy](../skills/orchestrate/policies/authority.md) to substantive approval and action authority. Check actual project access and [delivery outcomes](../skills/orchestrate/SKILL.md#coordinate-reporting-and-delivery) separately.

## Operational prerequisites

Missing mandatory resources hold dependent functionality. Actual project capabilities, independent surfaces/oracles/workers, mechanical safety, effective privacy/exclusion and reliable recovery remain separately assessed operational prerequisites.

## Future installation, updates and removal

Install `nstack@nstack-marketplace` at user scope. The approved source is `main` in `sang-nguyen-ngoc/NStack`. The `v0.1.0` tag identifies the initial public development version. The catalog uses `./` to locate the plugin at the repository root. Register the whole repository or directory so Claude Code can resolve the files alongside the catalog.

### Check the installation

For the [installation](../README.md#install-for-your-user-account), verify access, approved provenance and support for the commands in your actual Claude Code interface. Authorize registration, installation and updates separately. In a terminal, check the catalog and installed plugin.

```powershell
claude plugin marketplace list
claude plugin list
```

Look for `nstack-marketplace` and `nstack@nstack-marketplace`. Compare the reported version, scope and status with the intended installation. The initial tag declares `0.1.0`. The v0.1.1 manifest declares `0.1.1`. For v0.2.0, check for `0.2.0` at user scope. [Claude Code uses the manifest version](https://code.claude.com/docs/en/plugins/loading) to identify the cached plugin. Check the actual resolved revision and loaded components in each interface and session. A successful command alone establishes neither loading nor project readiness.

- **Catalog unavailable.** Check the repository address, approved ref, Git access and organization policy. Register the repository root, which contains both manifests.
- **Plugin installed but missing from the menu.** Check the Installed and Errors tabs in `/plugin`. Look for a disabled plugin, another installation scope or a local or project override. Start a new session or use `/reload-plugins`. Check for `/nstack:setup` in the project. In VS Code, inspect the plugin manager for the active session.
- **No startup context.** Check personal enablement, the loaded plugin and the PowerShell helper as described in [personal state](#personal-state-and-ordinary-project-deliverables). Use explicit setup when available. A missing hook response proves neither activation nor disablement.
- **Setup reports a missing capability.** Review the proposed evaluation and the affected tasks. Provide permitted project evidence or authorize the specific check. Continue with supported work while the dependent operation waits.

### Update an approved installation

Check compatibility and identify a supported way to restore a known suitable version before updating. Verify the intended revision, version, terms and source. Refresh the catalog, then update the user installation.

```powershell
claude plugin marketplace update nstack-marketplace
claude plugin update nstack@nstack-marketplace --scope user
claude plugin list
```

For each update distributed through `main`, the maintainer must advance the plugin version in `.claude-plugin/plugin.json`. Claude Code can retain the cached copy when the version stays the same. A catalog pinned to `v0.1.0` follows that tag. To receive a later version, select an approved source that contains it. Reload the plugin or start a new session, then verify the loaded version and affected capabilities. If an update fails or leaves an uncertain result, inspect the installed and loaded artifacts before retrying. Report gaps and pause dependent use. There is no assumed rollback command.

Recheck personal records, identity, privacy, exclusions and grants against the updated protocol. Preserve records and project deliverables. Significant migration requires separate approval and verified reconciliation. Updates grant no automatic settings changes, personal-state migration or reinterpretation of grants.

### Disable or uninstall

To turn off automatic context in one project, request personal disablement through `/nstack:setup` and verify the change. Explicit entry can remain available. For the user-level plugin, choose the appropriate [Claude Code command](https://code.claude.com/docs/en/plugins/cli-reference).

```powershell
claude plugin disable nstack@nstack-marketplace --scope user
claude plugin enable nstack@nstack-marketplace --scope user
claude plugin uninstall nstack@nstack-marketplace --scope user
```

Run only the command for the intended action. Check `claude plugin list`, other scopes and active sessions. Reload or start a new session and verify the result. Removing the marketplace is a separate choice.

Uninstall, catalog removal, personal cleanup, exclusion removal and external process termination have distinct scopes. Preserve project deliverables and personal records absent explicit approved cleanup under the personal-state protocol. Use the [maintenance guide](maintenance.md) for approved changes. [Provenance](provenance.md), [NOTICE](../NOTICE.md) and [upstream license](../LICENSE.upstream) preserve source attribution from implementation.
