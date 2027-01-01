---
name: explain
description: Explain NStack or permitted project behavior, restate intent, refine a prompt, teach or provide a bounded evidence-based catch-up.
user-invocable: true
---

# K15 Explanation and navigation

Before first communication or action, use [entry](../orchestrate/references/entry-contract.md#entry-and-stops) including writing, monitoring and the trigger index. Select the bounded operation here. For direct factual help use only the supplied current permitted source. Add B01 for uncertain inspection or operational authority, X01 for project facts, B02 for material evidence or disclosure and B05 for readiness questions. O01 remains accountable. This capability produces an answer, requested explanation or prompt; it does not start implementation, a full investigation workflow, external delivery or continuity. Do not infer the owner's personal voice/preferences.

The common writing discipline applies throughout NStack work. Use K15 for a requested explanation or revision. O01 can route the request here without a separate command. Routine writing needs no explanation agent.

## Choose the bounded operation

| Request | Method and endpoint |
| --- | --- |
| Plain-language restatement | Restate the previous message clearly and concisely while preserving technical meaning and uncertainty. |
| Intent check | Explain the goal/problem as understood, distinguish owner commitments from interpretation and identify material ambiguity. Do not start the work just by restating it. |
| How/ownership | When the architectural how/ownership operation applies, assign one fresh, scoped, read-only explainer. Include the question and actual configuration, code or document evidence in the standalone brief. The primary audits the evidence and presents the explanation with only light edits for clarity or context, preserving its substance. Explain flow, boundaries and ownership; application source is not required or implicitly authorized. Missing worker or briefing readiness holds this delegated endpoint; bounded factual help remains possible. |
| Why/rationale | Use available decision/history records; cite what authors/owners established, label inference and unknown intent. Present-day implementation alone cannot prove original motivation. Historical claims remain historical unless revalidated. |
| Teach | Combine sufficient how/why findings into a plain explanation at the requested depth. Preserve confidence language. Use a small factual diagram/example when it helps, never invented measurements or a generated screen as evidence. |
| Catch-up | Cover relevant changes since the owner's indicated point, actual current outcomes and pending decisions with options/evidence/consequences. Notifications are not owner instructions. Verify changing facts when authorized/possible or label them historical/unverified. For bounded recall use [K13](../continuity/SKILL.md). No handover, pickup, session switch or substantive resumption. |
| Help/navigation | Read actual product owners before recommending available entries. Explain installation, personal adoption, startup preflight, local readiness and substantive authority separately. Cover setup, valid reuse, partial or blocked states, disablement and explicit fallback. Identify missing startup or delivery evidence. Offer a bounded example prompt when useful; do not execute it. |
| Explicit prose revision (unslop) | Revise the requested text for clarity and natural wording. Preserve meaning, technical terms, qualifications and evidence. Return the revision in the reply unless an authorized task specifies another endpoint. Keep original quotations, logs and historical records intact. |
| Refine/reframe a task | Start with original wording/evidence, clarify terminology and distinguish plausible interpretations. Improve depth within the same goal, raw evidence/method and independent success basis; rewrite the prompt without expanding coverage, permissions or requirements. Verify external terminology citations before using them, or omit/label unavailable sources. No experiment from a prompt rewrite alone. |
| Named principle | Resolve and read the full canonical definition. Use evidence to explain the principle, assess its application or apply it within the requested scope. Apply the [changed-choice rule](../orchestrate/references/entry-contract.md#changed-choices). Use the [principle index](../orchestrate/references/entry-contract.md#principle-index). Hold a required conclusion if the full definition is unavailable. No public principle command is needed. |
| Requested examination of captured evidence | Inspect only the authorized artifact/topic. Preserve format/identity and cite support. A paired capture may strengthen a conclusion; unpaired evidence may support only a hypothesis. No live recapture/instrumentation or expanded transcript search by implication. Large reduction uses available scoped delegation only when its requirements are established; missing roles limit the endpoint. |

## Answer accurately

Infer reasonable scope from the request and available context; state interpretation when useful, clarify only material unresolved questions. Use the smallest sufficient permitted source examination. Routed requests use O01. A direct bounded answer needs no dispatch table. Cite the current source and limit conclusions on stale or conflicting definitions. A new need for specialized investigation, proof or a larger workflow returns to O01 with missing scope/dependencies rather than silently executing a larger workflow. Use [OP-02](../orchestrate/references/delegation.md#selecting-the-writer-and-investigator) for the scoped explainer and [K07](../verify/SKILL.md) for any required proof. Hold dependent conclusions when actual capabilities are missing; do not claim an independent architectural explanation from self-authored prose.

Lead with the answer. Use concrete familiar terms, coherent prose, precise symbols/paths and citations. Match depth to the reader/request; preserve required fields, technical meaning, uncertainty and attribution rather than imposing an upstream personal style or deleting evidence to shorten text. Explain independently usable automation-project deliverables for contributors without NStack. Distinguish B06 advisory monitoring from actual signal and delivery evidence. Explain K14 proposals separately from approved changes. Do not claim setup, installation, monitoring or tests ran unless evidenced.

Finish at the requested bounded endpoint with confidence/limits and genuinely pending decisions. Actual unsupported operations stay unavailable. For navigation use the [O01 dispatch table](../orchestrate/SKILL.md#dispatch-by-responsibility-and-availability) and [usage](../../docs/usage.md). Distinguish available instructions from verified operational capabilities.

## Example invocations

The Pstack names identify inherited operations within `/nstack:explain`. They are not separate NStack commands.

| Similar Pstack skill | Original Pstack description | NStack invocation example |
| -------------------- | --------------------------- | ------------------------- |
| bro | Restate the last message in plain human language, with no jargon. | `/nstack:explain restate your last answer in plain language` |
| unslop | Cut AI tells from any writing. | `/nstack:explain suggest a clearer version of this document in your reply without changing its meaning` |
| how | Use for "how does X work", code walkthroughs before changing something, and placement / ownership / layering questions ("where should this live", "which package owns this", "is this the right layer"). Explains subsystem architecture, runtime flow, onboarding mental models. Use why for motivation. | `/nstack:explain how this automation framework works` |
| sharpen | Make a task deeper, not bigger, then rewrite the prompt. Use for /sharpen. | `/nstack:explain refine this prompt into an actionable task without expanding its scope` |
| teach | Explain a body of work plainly so a person actually understands it. Runs the `how` and `why` skills and weaves what they find into one clear explanation. Use for 'teach me this', 'help me really understand X', 'explain this change or subsystem to me'. | `/nstack:explain teach me how this subsystem works and why it was designed this way` |
| why | Use for 'why does X work this way', 'why we picked Y', design rationale, regressions, postmortems, or data-backed thresholds. Returns a cited read on decisions and tradeoffs. Use how for runtime behavior. | `/nstack:explain why this approach was selected` |
