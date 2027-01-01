# Maintaining NStack

Use this guide to locate the maintained source and review an approved change. [K14](../skills/improve/SKILL.md) owns the improvement process. A proposal may end with a decision request. Obtain explicit owner approval before changing NStack. Ordinary project work, including refactoring and coverage reconciliation, grants no product maintenance authority.

The [common entry contract](../skills/orchestrate/references/entry-contract.md#writing-discipline) owns runtime writing guidance. [K05](../skills/engineer-automation/SKILL.md#assess-code-comments) owns automation comment criteria. Check their callers and preserve the separate K15 revision operation when changing either contract.

## Locate the owner

Start at the standalone plugin root. Use the [O01 dispatch table](../skills/orchestrate/SKILL.md#dispatch-by-responsibility-and-availability) for the eight playbooks in `skills/orchestrate/playbooks/` and capability definitions in `skills/<name>/SKILL.md`. O01 coordinates. The thin [setup entry](../skills/setup/SKILL.md) uses the [common entry](../skills/orchestrate/references/entry-contract.md). The [principle index](../skills/orchestrate/references/entry-contract.md#principle-index) locates all 24 contextual definitions. Use the [delegation protocol](../skills/orchestrate/references/delegation.md) and actual role files in `agents/`.

The six policies in `skills/orchestrate/policies/` own [authority](../skills/orchestrate/policies/authority.md), [evidence](../skills/orchestrate/policies/evidence.md), [data safety](../skills/orchestrate/policies/data-safety.md), [execution safety](../skills/orchestrate/policies/execution-safety.md), [readiness](../skills/orchestrate/policies/readiness.md) and [continuity](../skills/orchestrate/policies/continuity.md). X01 owns [project context](../skills/orchestrate/references/project-context.md) and [personal state](../skills/orchestrate/references/personal-state.md). The five files in `templates/` support capability inventory, continuity, planning and both reports. Check [usage](usage.md) and the [README](../README.md) for public instructions.

## Review a change

1. Identify the actual source revision, problem, affected requirement and owner decision. Trace the canonical owner, dependent callers, valid cases and prior evidence. Keep development specifications and review records in the development workspace. Record the proposed scope, alternatives, consequences, compatibility, proof and recovery needs there.
2. Compare the proposal with current behavior. Obtain the applicable decisions for significant architecture, policy, dependency, enforcement, resource or protocol changes. Apply [B01](../skills/orchestrate/policies/authority.md) to the actual approval. Preserve valid unaffected decisions. Hold unresolved material changes.
3. Edit the canonical owner and reconcile direct, contextual, workflow and worker callers. Check references, examples, templates, briefs and evidence obligations. For additions or removals reconcile the approved inventory and actual discovery. Migrate consumers before retiring a path. Preserve local safeguards and failure handling.
4. Compare [provenance](provenance.md) with the pinned definitions, local adaptations and approved decisions. Record exact source identities, dispositions and changed consumers. Preserve [NOTICE](../NOTICE.md), attribution and the exact [upstream license](../LICENSE.upstream). Review new source terms before adoption. Keep product licensing separate.
5. Check the actual diff, inventory, links, fragments, metadata, native names, syntax, dependency closure and approved scope. Trace inputs, approvals, holds, proof, recovery and endpoints through affected paths. Check the original failure and valid cases. Apply [K04](../skills/design-methods/SKILL.md) and [K07](../skills/verify/SKILL.md) for applicable challenge and independent proof. Record source findings, untested behavior and remaining gaps under B02. Obtain separate authority before operational evaluation.

## Check native integration and independence

Reconcile `.claude-plugin/plugin.json` with `.claude-plugin/marketplace.json`, the catalog root and the actual plugin tree. Check names, descriptions, invocation controls, role restrictions, `/nstack:<skill>` namespacing and public examples. Match the sole SessionStart registration in `hooks/hooks.json` to `scripts/startup-context.ps1`, installed resource pointers and the personal-state protocol. Check independent role entry from absolute brief pointers. Preserve explicit entry when startup is unavailable. Native metadata communicates scope. Verify actual enforcement separately.

Keep optional [technical guidance](../skills/orchestrate/references/project-context.md#external-technical-guidance) independently maintained. Check the product for imports of development files, upstream trees, private records and external skill paths. Check project code, tests, generators, runners and configuration for dependencies on NStack, its cache or personal state. Project deliverables must work with ordinary project tools alone.

## Control updates and recovery

Use [usage](usage.md#future-installation-updates-and-removal) and K14 for release and installation boundaries. Require approved revision, version, terms and reproducible source resolution before release-bearing distribution. Check separate authority for Git actions, publication, registration, installation, update and removal. Distinguish source, catalog, intended artifact, installed content and loaded resources per interface and session.

Before updating, assess compatibility and identify supported restoration options. Reconcile actual outcomes before retry. Preserve personal records and project deliverables. Check association, identity, exclusion, privacy, safe writers and record compatibility through X01. Hold incompatible use. Require specific authorization and verified reconciliation for significant migration. Preserve grants only where still applicable. Uninstall and personal cleanup have separate scopes.

Verify actual Windows and Claude Code support, discovery, role isolation, startup delivery, state protection, monitoring and recovery under separate authority. Check actual project controls, proof, selection, retries, reporting and external delivery before relying on them. The startup helper can miss parent substitution or a change between checks. Hold unsafe reads or automatic reliance when association or access cannot be established. Source review alone establishes neither installation nor runtime conformance.
