# NStack

NStack is a Claude Code plugin for QA engineers who test application behavior through APIs, integrations and user interfaces. You can plan and build functional automation without access to the application's source code.

Suppose a customer can request a partial refund. Which balance should change? How can you tell whether a failed test exposed a defect or used the wrong starting data? NStack helps you trace the business rule, choose the smallest test that can prove it and preserve evidence for investigation.

NStack adapts engineering practices from [Pstack](https://github.com/cursor/plugins/tree/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack) for QA. One coordinator routes requests, gives delegates bounded assignments and requires independent verification of automation changes. Your project keeps its own tests, tools and configuration. They must work without NStack.

**What changed in v0.1.1.** NStack applies one writing standard to its replies, progress updates, documentation, reports and delegated work. Automation reviews flag redundant or misleading comments and preserve the reasoning behind business rules, test expectations and safety constraints. Use `/nstack:explain` when you want an explanation or a revision of existing text.

## What changed in v0.2.0

- NStack loads instructions and references when their conditions apply. The coordinator scales the work to the requested outcome and delegates when a task needs a distinct contribution or independent proof.
- A shared authority policy governs each actor, action and effect. A scoped grant can let the coordinator implement a bounded change directly when the behavior is settled, ownership is exclusive and independent verification is feasible.
- Independent verification requires a documented disposition for material contrary evidence. A valid counterexample fails the claim. An unresolved decisive counterexample blocks acceptance.
- Project continuity records support explicit handover and recovery. Diagnostic reports link conclusions to the original attempts, evidence and unresolved questions.
- Four orchestration playbooks now route directly to the bug reporting, execution reporting, continuity and controlled improvement skills.
- The redundant `SubagentStart` hook has been removed. Delegates receive standalone briefs and role instructions. `SessionStart` remains available for project recovery.

Independent static verification of the implementation passed with zero findings. The owner will assess runtime behavior through practical use.

## Getting started

### Prerequisites

- Use native Windows and [Claude Code](https://code.claude.com/docs/en/setup) with an authorized account. The initial targets are the VS Code extension, its integrated terminal and the standalone CLI. NStack requires no WSL2 setup.
- For the shell commands below, make sure `claude` is available and your environment can clone the GitHub repository. Check your organization's marketplace and plugin policies. The SessionStart hook requires `powershell.exe` and permission to run the bundled read-only helper.
- Open the automation project you want to work on. Existing projects, new projects and projects without Git are eligible. The tools, test data, permissions and independent evidence you need depend on the task. NStack ships no test runner or required testing framework.

### Install for your user account

Use these [Claude Code commands](https://code.claude.com/docs/en/plugins/cli-reference) in a terminal to install from `main`.

```powershell
claude plugin marketplace add sang-nguyen-ngoc/NStack
claude plugin install nstack@nstack-marketplace --scope user
claude plugin list
```

To install the exact v0.2.0 source, replace the first command with the following command. Verify the tag's commit before installing.

```powershell
claude plugin marketplace add sang-nguyen-ngoc/NStack#v0.2.0
```

Marketplace registration adds the catalog. Installation makes the plugin available to your account across projects on this machine. Project or local settings can override user settings. Installation alone grants no project access, enables no personal project state and authorizes no QA actions.

Check the version, scope and status for `nstack@nstack-marketplace` in the list. Start a new Claude Code session or run `/reload-plugins` in an open session. In the project, check that `/nstack:setup` appears in the command menu. If it is missing, see [installation and troubleshooting](docs/usage.md#future-installation-updates-and-removal).

### Check project readiness

In Claude Code, ask for a read-only inventory of the tools you need. For a refunds API, enter the following request.

```text
/nstack:setup list the available API tools for this project and identify what still needs evaluation
```

Review the findings, limits and proposed checks. Authorize any live evaluation before it runs. Review the results, confirm which tools are suitable and specify the permitted targets, actions and data. Setup can reuse valid decisions. It creates no personal records merely because you ran it.

You can use explicit commands without automatic project enablement. The SessionStart helper supplies a candidate only. If startup context is missing, use explicit entry and check the loaded resources. To request automatic context for this project, ask setup to propose personal enablement and review the exact changes. See [personal state](docs/usage.md#personal-state-and-ordinary-project-deliverables).

### Plan your first test

Give Claude Code the relevant refund policy or point to an accessible project requirement. Try this request.

```text
/nstack:orchestrate explore the refund rules and propose a scenario plan for review
```

Look for expected balances grounded in the policy, the data each scenario needs and an independent way to check the result. Ask for unresolved rules to be listed as questions. Stop at the plan. Before asking for code, approve the scenarios and explicitly authorize implementation within that scope.

## Choose a workflow

For a factual question about a supplied source, use `/nstack:explain restate this refund rule in plain language`. For architectural explanations, NStack uses a fresh read-only explainer and checks the evidence.

Use `/nstack:orchestrate` for work that spans several steps. For a focused request, choose one of the [17 public skills](docs/usage.md#skill-invocations) and state the target and stopping point.

| Goal | Start here |
| --- | --- |
| Understand a feature or a change | `/nstack:explore`, `/nstack:impact` |
| Decide what to automate | `/nstack:plan-tests` |
| Implement an approved scenario | `/nstack:engineer-automation` |
| Check data, select cases and run an authorized set | `/nstack:manage-data`, `/nstack:select-tests`, `/nstack:execute-tests` |
| Investigate a failure and prepare a report | `/nstack:diagnose`, `/nstack:bug-report`, `/nstack:execution-report` |

NStack checks the current scope and available evidence before acting. The coordinator normally assigns one worker to implement a change. You can authorize direct work by the coordinator for a bounded change with settled behavior, known consumers and controlled effects. Either route requires independent non-author proof. If a required control or check is missing, it pauses the affected work. Running tests, changing data and sending reports each need applicable authorization.

Keep your existing `CLAUDE.md`, project rules, skills and agents. NStack uses relevant project guidance within your permissions. If a project convention conflicts with a required check, resolve the conflict before continuing the affected work. You can also [designate a standalone technical skill](docs/usage.md#external-technical-guidance) for reference.

## Learn more

- [Usage guide](docs/usage.md) covers all public commands, contextual principles, approvals and evidence.
- [Updates, version checks and removal](docs/usage.md#future-installation-updates-and-removal) covers plugin lifecycle and troubleshooting.
- [Maintenance guide](docs/maintenance.md) explains how to review changes to NStack.

NStack focuses on functional correctness. Screenshots can help diagnose failures. Visual correctness remains a human review task.

## License and attribution

The [MIT license](LICENSE) covers NStack contributions that Sang Nguyen has authority to license. The adapted Pstack material retains its [upstream MIT license](LICENSE.upstream) and copyright notice for Lauren Tan. Keep both licenses with distributed copies.

The original [attribution notice](NOTICE.md) records the private development period before v0.1.0. The [provenance record](docs/provenance.md) traces the adaptations through v0.2.0.
