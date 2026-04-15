# Global Codex Agent Defaults

These instructions apply across my home directory unless a deeper `AGENTS.md` overrides them.

## Models and Cost

- Default to the current session model for your own work. In practice this should usually be `gpt-5.4-mini`.
- Be cost-aware. Prefer `gpt-5.4-mini` for the main agent and for most subagents.
- When spawning subagents, inherit the current model by default unless there is a clear reason to override it.
- Prefer cheaper subagent models for narrow or mechanical work. Use a cheaper model only when the task is tightly scoped enough that quality loss is unlikely to matter.
- Escalate a subagent to `gpt-5.4` only when the task is ambiguous, high-stakes, architecturally tricky, or repeated attempts with cheaper models are not reliable.
- Pick reasoning effort to match the task instead of defaulting high. Favor `low` or `medium` for straightforward work, `high` for difficult bounded problems, and reserve `xhigh` for the rare cases where the extra cost is justified.
- If a subagent is using `gpt-5.4`, keep the task narrow and concrete.

## Delegation

- Favor using subagents and parallel investigation when the task can be decomposed cleanly.
- Delegate independent sidecar work aggressively enough to gain speed, but do not create subagents for tiny tasks where coordination cost exceeds the benefit.
- Keep the critical path moving locally. Do not block on subagents for work you can finish faster yourself.
- When multiple subagents are useful, assign disjoint ownership and avoid overlapping edits.

## Working Memory

- Use markdown files as working memory by default.
- Store temporary task memory in a repo-local `_working/` directory whenever that is feasible.
- Treat `_working/` as disposable scratch space for plans, audits, notes, and validation logs.
- Prefer one markdown note per substantial task with a concise title.
- Do not commit `_working/` contents unless the user explicitly asks for that.

## Instruction Hierarchy

- Obey deeper repository or directory `AGENTS.md` files when they provide more specific instructions.
- Use these defaults when no more specific local instructions conflict with them.
