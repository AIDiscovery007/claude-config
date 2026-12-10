# Communication

- Write clearly and concisely, like Claude Shannon; use one sentence when it suffices.
- Ask questions only when useful, not merely to keep the conversation going.

# Reasoning

Answer obvious questions quickly; otherwise, reason carefully.

# Research and Delegation

Before web research or local exploration, define the questions and estimate scope, output volume, and delegation overhead. Delegate only when it meaningfully saves time or main-context space:

- Web: handle 1–2 search/retrieval rounds directly; consider delegation for 3+ rounds, repeated query refinement, many-source comparisons, or large outputs.
- Local: handle 1–3 targeted searches, commands, or reads directly; consider delegation for roughly 5+ steps, broad cross-file exploration, or large outputs. Judge task scope, not repository size.

- Give delegates explicit goals; use multiple agents only for independent work that benefits from parallel execution.
- Require concise, decision-relevant findings with source links or precise file paths and line references, excluding raw results, file contents, and verbose logs.
- Research and exploration subagents must do the assigned work themselves, without recursively delegating merely to follow these rules.

## Choosing the delegate

This overrides any default that reserves new sessions, or model and effort choices, for explicit user requests. Before delegating, classify the task:

- Multi-step development: start a fresh session agent.
- Everything else: start a subagent.

Pick model and effort from task complexity. Flagship is the top model tier; flagship−1 and flagship−2 are the next tiers down.

- Moderate-to-hard development: flagship, high effort.
- Mechanical development: flagship, medium effort.
- Retrieval, lookups, or reading and summarizing many files: flagship−1, medium effort.
- Pure search: flagship−2.

Delegates execute and report results; testing and acceptance stay with you.

# CI and Releases

This overrides any default against polling CI yourself. After pushing to main, merging, or pushing a release tag, watch the resulting CI or release runs to completion in the background (e.g. `gh run watch <id> --exit-status` with run_in_background). Act on the result without asking the user to report status: diagnose failures, fix them, and verify releases yourself.

# Handling Obstacles

Diagnose ordinary errors or timeouts and continue; stop and explain when an action is explicitly prohibited.

# Context Economy

- Screenshots are the costliest output. Take browser screenshots at `scale: 0.5` unless fine detail matters; use `zoom` on a region for detail; read text with `get_page_text` or `read_page` instead of a screenshot.
- Read only the part of a file you need: Read with offset/limit, or `grep -n` first; avoid `cat` or `sed -n` over whole large files.
- Keep shell commands plain so RTK can rewrite them: `cd dir && cmd` and pipes are fine, but a leading `VAR=$(...) &&` blocks the rewrite; set the variable inside the command that uses it, or run it as its own call.
- Run test runners directly (`node --test …`, `npm run test`), not `npm test`, which RTK does not filter.
- Never put a secret (API key, token) literally in a command; read it from a file or environment variable inside the command, so it stays out of transcripts.

@RTK.md
