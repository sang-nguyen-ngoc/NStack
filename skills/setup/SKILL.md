---
name: setup
description: Establish or reassess personal NStack readiness for an existing or new automation project through the common coordinator.
disable-model-invocation: true
user-invocable: true
---

# Personal readiness setup

Intended entry `/nstack:setup`. Before your first response, read and apply the [writing discipline](../orchestrate/references/entry-contract.md#writing-discipline). Read [common entry](../orchestrate/references/entry-contract.md) and use [O01](../orchestrate/SKILL.md) to coordinate this bounded setup request. This interface owns no second policy, workflow or routing loop. Apply the canonical policies through that entry.

Determine requested scope: initial discovery, incremental review/reassessment, preferences/configuration, personal adoption or disablement. Support existing/new and non-Git projects. Discover/reuse authoritative engineering knowledge and sufficient mechanisms proportionately; do not select technology or repeat completed architecture work by default.

B05 discovers and lists mechanisms, presents findings, limits and proposed uses, and prepares concrete evaluations. B05 requires owner authorization before operational evaluation. It presents the actual results for owner confirmation of suitability before reliance and obtains explicit authorization for the permitted usage scope. Substantive work requires separate authorization where applicable. One explicit owner instruction may cover multiple gates when its timing, terms, evidence and scope satisfy each. X01 resolves current principal/workspace/operational identity and existing configuration; its personal-state protocol owns exact record/exclusion scope, exclusion-before-records, current privacy/access, safe writers, non-Git transition and cleanup. Reuse unchanged confirmations/grants; a missing capability blocks only affected setup portions.

Prepare exact reviewable enable/disable/preferences/exclusion/record changes when requested. Registration/invocation is not adoption, evaluation, usage, external access or mutation authority. Do not create records merely because setup ran. Explicit orchestration works without personal automatic enablement. Use [X01 personal state](../orchestrate/references/personal-state.md) for the supported startup association, enablement and disablement. Assess observed startup coverage and delivery separately. An enablement proposal does not prove automatic activation works.

Return a scoped inventory/configuration/readiness disposition with sourced facts, assessed and unassessed mechanisms, actual results, confirmed grants, reusable information, limits, completed portions, pending/blocked needs and exact next decisions. Use the [capability template](../../templates/capability-inventory.md) as content prompts rather than a mandatory schema. A successful setup response alone establishes neither readiness nor permission for substantive work. Reuse valid confirmations without repeating setup. At any entry, check for missing or stale requirements, evidence and grants. Assess new needs incrementally and reassess only the scope affected by material changes.

For scoped discovery of existing feature knowledge and mechanisms, use [K01](../explore/SKILL.md) within actual read access. A live probe requires the applicable authorization and readiness checks. For data and execution readiness, inventory the project mechanisms for ownership, setup, recovery, cleanup, selection, scheduling and retries. Use B03/B04 and K08–K10 to identify required controls and missing proof. Keep discovery separate from operational evaluation. For applicable evaluations, use [K07](../verify/SKILL.md), [delegation](../orchestrate/references/delegation.md) and the actual role definitions. Establish the independent basis, effective permissions and required controls. Present results for suitability confirmation before reliance. Apply [B06](../orchestrate/policies/continuity.md) monitoring and owner control. Check K13 recovery and record readiness where applicable. The startup helper only identifies a candidate association. Check current prerequisites before reliance. For engineering readiness identify applicable project mechanisms and guidance access through X01 and B05. Hold only dependent paths with unmet requirements. Never invoke handover/pickup or resume unfinished work as a setup side effect. Report held dependent functionality explicitly and complete unaffected supported portions.

## Example invocations

`/nstack:setup list the available API tools for this project and identify what still needs evaluation`
