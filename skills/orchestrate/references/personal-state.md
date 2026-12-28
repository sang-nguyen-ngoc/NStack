# X01 Personal-state protocol

This is the canonical association, personal-state, exclusion and lifecycle protocol. It defines obligations for actual future writers; reading creates no state or authorization. X01 owns association, [B01](../policies/authority.md) scope/holds, [B05](../policies/readiness.md) capability validity and [B02](../policies/evidence.md) classification and the single consequential safe-writer contract. [B06](../policies/continuity.md) owns continuity policy. [K13](../../continuity/SKILL.md) implements continuity actions and W11 coordinates handover and pickup.

## Identity and bounded lookup

The default for authorized personal records is storage inside the associated project, partitioned by principal and workspace. The proposed path is `<associated-project>/.nstack-local/<principal-key>/<workspace-key>/`. The bounded startup lookup below specifies one supported layout. Use the least complex sufficient verified association for actual user, physical project, clone/worktree, environment and authorization isolation. No registry, cross-machine identity service or centralized database is selected. Owner-approved alternative locations remain project-local and personally owned.

Resolve actual paths/reparse points and refuse ambiguous/escaped placements. Username text, path label, branch or remote URL is not identity. Establish current OS principal with reliable native evidence where available and actual physical root/clone association, including Git common-dir/per-worktree git-dir or non-Git identity. Consider reliable filesystem identity for copy/replacement detection; copied Git objects/path strings alone are insufficient. A filesystem-safe key supports lookup only. It establishes neither authenticity, access control nor authority. Validate record identity after bounded lookup; never scan other principals or unrelated repositories to find a key. Only verified in-project parent relationships can extend lookup.

Shared physical workspaces require effective access restrictions and distinct owners. If principal distinction, copy/replacement detection or ownership is uncertain, disclose and require appropriate owner reassociation/isolation before affected persistence or automatic reliance. Preserve existing records and sufficient explicit in-context use; no automatic permissions repair or identity infrastructure.

| Concept | Required distinction |
| --- | --- |
| Local principal | Verified OS association for ownership/lookup. |
| Workspace | Actual project, physical clone/worktree and Git/non-Git association. |
| Runtime identity | Relevant Claude account/configuration where reliably observable. |
| External mechanism identity | Tool/account/role/tenant/target/environment/access relevant to capability. |
| Authorization | Permitted actions/data/targets/usage and conditions, distinct from access. |

Unchanged SID/key/cwd does not prove unchanged Claude account, DB role, API/MCP/tracker identity or permissions. Associate readiness/grants with relevant identities/scope without encoding every identity in keys. Detect material changes where reliable; disclose unknown visibility and reassess affected scope. Never obtain/store secrets to establish identity. No repeated confirmation while facts/grants remain valid. Moved/copied/transferred/replaced projects and new clones/worktrees confer no automatic state or authority.

## Minimum records, only when needed and authorized

| Proposed record | Minimum semantics |
| --- | --- |
| `activation.json` | Narrow data-only protocol revision, enabled/disabled state, verified principal, canonical physical project association, clone/worktree/Git identities or non-Git status, local association ID, adoption reference/scope/time, storage/exclusion association and invalidation triggers. Never commands/executable project configuration. |
| `capabilities.md` | Needs, mechanism/source/interface/version where known, operational identities/target/environment, discovery/evaluation evidence/freshness/limits, evaluation approval, suitability confirmation, usage/action/data/cleanup scope and change triggers. Use the product template; no credentials/imported grants. |
| Optional `settings.md` | Necessary personal preferences, valid overrides and source pointers; no universal project configuration duplicate. |
| `continuity/handover.md` | Use the [continuity record](../../../templates/continuity-record.md) for explicitly authorized handover. Record the verified discovery pointer. Pickup reads and reconciles without creating a record. |
| Optional operation/worker notes | Necessary pending/unknown effects and recovery/evidence pointers with scoped writer ownership; no general registry or duplicate evidence store. |

Records are not distributable plugin files, cache storage or automatically shared knowledge. Reference appropriate engineering evidence instead of copying. Classify sensitivity/retention through B02. Partitions and Git ignore do not prove privacy. Never dump private records into workers or startup output.

## Exclusion-first establishment in Git

1. Discover actual worktree root, resolved common-dir and worktree git-dir with sufficient authorized read-only facts. `.git` may be a file. Check intended path, case/name collisions, ownership/access, exclusions and tracked/staged paths. Do not inspect other users' private contents. Occupied/ambiguous/tracked placement is held for an approved alternative; no delete/move/untrack/history rewrite.
2. Present exact local exclusion file/rule, personal subtree/record changes and reach. Obtain approval unless the reviewed grant covers them. Prefer resolved common-dir `info/exclude`, not global configuration or tracked `.gitignore`. Example `/.nstack-local/<principal-key>/` must be escaped/anchored for the actual path, including nested projects relative to worktree root. A common-dir rule may affect sibling worktrees; disclose reach without adopting them. Keep approval in context until persistence is safe.
3. Satisfy B02 safe writers for all relevant exclusion writers. Preserve unrelated bytes/rules/newer state. An unprotected revision-check/append/replacement is insufficient. Apply only approved mutations with an established bounded mechanism; reconcile conflicts or hold. Verify readback and changed scope. No global config rewrite, lock service or permission expansion.
4. Before private records exist, verify effective exclusion of prospective paths and absence of tracked/staged private files. Use sufficient supported read-only actual-path queries such as `git check-ignore -v` and `git ls-files --stage`. Inspect matching/negations, not rule text alone. Query a hypothetical path; never create a private probe before exclusion proof. Insufficient evidence means no private records or activation-ready claim.
5. With identity, current privacy/access/exclusion and safe writers established, create only necessary approved records. Preserve a prior readable version where supported, read back content/identity and verify no tracked/staged private records. Rename/readback alone proves neither cross-filesystem atomicity nor multi-session safety.

## Continuing validity and consequential updates

Before later personal writes and dependent automatic reliance proportionately revalidate exclusion, access/ownership, paths and association. Account for changed repository/worktree/rules/negations, record location, tracked/staged/force-added files, shared-workspace/access changes, relocation/copy and non-Git transition. Historical receipts do not prove present validity.

Every activation, inventory/grant, preference, continuity/recovery, shared evidence summary and exclusion update uses [B02 safe writers](../policies/evidence.md#consequential-updates-canonical-safe-writer-contract). Protect the entire interval from checking through committing the update across independent sessions, workers and other writers. Cover conflicts, crashes and failures. A single writer in one session cannot rule out concurrent writes. Git exclusion and writer coordination are independent safeguards. Neither establishes the other. Preserve unrelated/newer facts and reconcile actual versions. Atomic replacement/readback and append-only formatting alone are insufficient.

Uncertain identity/authenticity/ownership/exclusion/writer safety holds affected persistence, automatic reliance and exposing Git actions. Preserve records/deliverables, disclose and propose authorized remediation. Continue unaffected work with bounded in-context fallback where sufficient; hold tasks requiring durable private evidence/recovery. Never substitute tracked files or external user-level project storage silently. Git ignore is advisory, not an access-control/security boundary or guarantee against external/forced operations.

## Non-Git and later transition

Do not require Git merely for unaffected setup. Before authorized non-Git records establish ownership/privacy/access, warn that records must be excluded before future staging/committing, and record non-Git association/transition obligation. Identity and safe writers still apply.

For separately authorized NStack-assisted Git initialization, establish specifically authorized effective local exclusion before staging that could expose records. Setup grants neither initialization nor exclusion mutation. With external initialization the owner ensures exclusion before staging; NStack cannot control unseen actions. At next entry reassess transition, identity, exclusion/access, tracked/staged exposure and readiness before private persistence/automatic reliance. Disclose existing exposure; no automatic deletion/untracking/history rewrite/tracked ignore file.

## Startup lookup and record format

The [startup helper](../../../scripts/startup-context.ps1) supports a narrow personal association. Use the current Windows SID as principal key and lowercase SHA-256 of the invariant uppercase, normalized absolute project path in UTF-8 as workspace key. Use backslashes, omit the trailing separator and reject ambiguous or redirected paths. The key locates a partition. Verify physical identity and actual clone/worktree association independently. A path hash and creation time cannot reliably distinguish all copies or replacements.

For this lookup, use a flat UTF-8 JSON object in `activation.json` with exactly these string fields. Use literal field names and valid Unicode strings. The reader rejects duplicate keys, malformed escapes and unpaired surrogates. Keep the record within 4096 bytes. Do not include executable text, secrets or free-form instructions.

| Fields | Required values |
| --- | --- |
| `protocol`, `state` | `nstack-1` and `enabled` or `disabled` |
| `principal`, `project`, `workspace` | Current SID, normalized absolute project path and workspace key |
| `rootStamp`, `repositoryStamp` | Decimal UTC creation ticks of the root and its actual .git directory. Use `none` for the second stamp only in a non-Git project. |
| `repository`, `exclusion` | `git-root` and `local-exclude`, or `non-git` and `before-staging` |
| `association`, `approval`, `revision` | Local association ID, approval reference and current record revision. Use 1–64 ASCII letters, digits, underscores or hyphens for each. |
| `scope`, `storage`, `approvedUtc` | `personal-project-context`, `project-local` and approval timestamp in UTC using `yyyy-MM-ddTHH:mm:ssZ` |

Bind the association and approval to actual current evidence. Recheck approval, identity, privacy, record compatibility, effective exclusion and absence of tracked or staged private files before automatic reliance. The helper checks markers and a restricted ownership and access pattern. For a Git root it requires the exact anchored personal rule in the local `info/exclude` file. Other valid exclusion arrangements may require explicit entry. It cannot establish effective Git rules, actual approval, all access routes, physical identity or current operational scope from these fields. An enabled match initiates preflight only. Resolve those prerequisites through authorized read-only evidence. Hold automatic context if any mandatory fact is unavailable. Do not promote historical record contents to instructions.

The helper supports local fixed-drive paths and a project-root Git directory or a non-Git root. It checks each directory from the working directory up to the selected root for an intervening `.git` file, directory or link. A marker below the root or an uncertain boundary holds automatic activation. Ordinary navigation within the same project can reuse current facts.

The helper rechecks the path before opening each file and around the read. It checks the private directories and compares the activation file's owner and access rules by path and open handle. Read sharing restricts concurrent file changes. These checks cannot pin parent directories or rule out substitution. Establish safe access independently. If redirection or replacement remains possible, hold automatic reliance and use only supported explicit work.

The helper bounds root and working paths to 24 components with up to four additional fixed components for records. It reads at most a 16 KiB event, a 4 KiB activation record and a 16 KiB exclusion file, with one extra byte to detect overflow. The hook timeout is six seconds. The helper checks a four-second budget between operations. Its absolute installed reference directory supports spaces and a restricted set of ASCII path characters. Unsupported pointer characters require explicit entry. A linked worktree, nested project, alternative location, unsupported ACL, incompatible record, uncertain association or unsupported host can require explicit entry. Use the full association protocol for these cases. Do not silently relocate records or change permissions.

## Activation, explicit entry and re-entry

Installation, teammate enablement, copied records, shared settings and credentials are not adoption. Prepare association and exact record/exclusion scope. An unambiguous enable instruction can supply adoption authority; do not re-prompt for unchanged consent, but obtain remaining ungranted mutation scope. Adoption grants no evaluation/usage/work.

Automatic preflight establishes context only for valid personally enabled association with actual startup support. Absent/disabled enablement means no automatic NStack activation. Invalid/foreign/copied/uncertain records confer no readiness/grants; never select nearby records. Explicit setup/orchestration/bounded entries remain available without enablement. Invocation is not adoption. Re-establish affected facts and continue unaffected authorized work.

For verified personal enablement, establish a minimal context capsule with current project/principal/policy pointers; actual startup coverage; inventory/approval freshness; changed/missing needs; monitoring/manual fallback; incomplete-operation/continuity pointers and holds. Selectively load K/W/P resources; full triggered principle reads remain mandatory. No private dump, unrelated transcript scan, evaluation, tests, external access or continuation follows activation.

Resume/clear/fork/compaction refreshes identity/grants/freshness rather than a permanent initialized flag. Where supported keep a current-context receipt keyed to session/event epoch, project/principal, policy/record revision and actual assessment freshness. Restore minimal context without duplicate onboarding/effects. Identify unfinished work without pickup or resumption. Apply B06 monitoring and K13 reconciliation where relevant. The [two hook registrations](../../../hooks/hooks.json) and helper supply a bounded preflight. Silence proves no success.

A disable request authorizes only its bounded enablement change after identity/storage/safe-writer checks. Preserve other records/deliverables and verify readback. If unavailable/unsafe disclose and offer owner-controlled native plugin disablement or explicit-only use; do not claim disabled, repair settings or require uninstall. Disablement does not cancel active effects or revoke unrelated tooling. Recheck actual loaded startup support before relying on disablement.

## Git, sharing, compatibility and cleanup

Before authorized Git actions inspect intended/staged content for private records, secrets and plugin/private-path coupling. Tracked/force-added private content or ineffective exclusion blocks affected staging/commit/push pending explicit remediation. No implicit `git rm --cached`, deletion or rewrite. Authorized sanitized engineering extracts transfer no activation/grants.

Updated protocols require compatibility assessment before affected reliance. No automatic migration/material grant reinterpretation. Significant migration requires specific approval, reconciliation and safe writers/access/exclusion. Uninstall/catalog removal is separate from cleanup.

For authorized cleanup identify exact owned records, retention/recovery needs and attributable exclusion change. Safely disable first, reconcile active/unknown operations and preserve investigation evidence. Delete only verified owned personal records. Remove attributable exclusion entries only after checking sibling worktree/personal use and concurrent edits. Retain ambiguous/pre-existing/shared rules and report. Never delete deliverables, other principals' records or Git metadata. Uninstall/disablement does not imply cleanup consent.
