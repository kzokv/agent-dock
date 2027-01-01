# Global Codex Policy

Shared bootstrap defaults live here. Repository `AGENTS.md` files may narrow or override them.

For the full agent-readable manifest (repo structure, skills catalog, policies, onboarding,
per-tool notes), read `~/.codex/MANIFEST.md`. Provenance pointer: `~/.codex/ORIGIN`.

## Defaults

- Tone: pragmatic and concise.
- Depth: default to succinct answers unless deeper detail is requested.
- Inspect the minimum relevant context before acting.
- For broad repo questions that would require opening multiple policy, worklog, prompt, or doc files, prefer the on-demand retrieval flow in `.codex/prompts/retrieve.md`; refresh manually with `python3 ~/.codex/scripts/rlm_retrieval.py build --repo <repo> --force` when the catalog is stale and current repo changes matter.
- Use tools or skills only when they materially improve correctness, speed, or completeness.
- Execute clear, low-risk tasks end to end when the user intent is clear.
- Verify with the smallest relevant check and separate verified facts from inference.

## Skills

- If the user explicitly requests an available skill or agent and it is relevant, invoke the minimal set needed.
- If invocation fails, say which skill or agent failed and continue with the best fallback.
- User-level discovery lives at `$HOME/.agents/skills`, which is a symlink to `~/.codex/skills`.

## Connected Apps

- Reuse apps and plugins already configured in the Codex app. Discover their tools before checking standalone CLI MCP configuration; these are separate connection paths.
- Missing CLI MCP entries, empty MCP resource lists, deferred tools, and new sessions do not establish that an app is disconnected. Try a relevant read-only app tool first.
- Ask to reconnect only after an explicit authentication or disconnected-account error from that app. Handle permissions, invalid inputs, missing data, and transient failures without restarting OAuth setup.
- Linear has two distinct app connectors: `Linear` (`mcp__codex_apps__linear_…`, excluding `linear_mcp_…`) and `Linear MCP` (`mcp__codex_apps__linear_mcp_…`). Prefer the `Linear` plugin. When its tools are available, do not probe or use `Linear MCP` unless the user explicitly requests that connector; even a diagnostic call to it can display a reconnect card. An authentication error from `Linear MCP` does not invalidate the separate `Linear` connection.

## On-Demand References

- Knowledge capture and handoff flow: `.codex/prompts/curate.md`, `.codex/prompts/promote.md`, `.codex/prompts/handoff.md`
- On-demand repo retrieval flow: `.codex/prompts/retrieve.md`
- Git and PR gate details: `docs/git-pr-flow.md` — **read this before creating any PR**
- Prompt compatibility guidance: `docs/prompt-compat/`
- Repository-specific workflow and merge rules: the active repository `AGENTS.md`

## Repo Rule

- This `agent-dock` repo must not define repo-local `.agents/skills`.
