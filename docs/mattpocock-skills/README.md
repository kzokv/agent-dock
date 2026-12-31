# Matt Pocock engineering skills

[Upstream](https://github.com/mattpocock/skills/tree/main/skills/engineering) skill directories are copied into `.codex/skills/`. The [revision](revision) identifies the upstream base for local edits. The [MIT license](LICENSE) applies to these imports.

Run `bash scripts/check-mattpocock-skills.sh` from the repo root. The same check runs Mondays at 06:17 UTC and on manual dispatch in GitHub Actions. It lists upstream changes to the engineering directory or license and exits with status 1 on drift. It never installs changes.

## Refresh

1. Fetch upstream main and compare the pinned and proposed revisions. Review new scripts and invocation policies before installing.
2. Compare both the repo and installed copies with the pinned upstream directories. Merge local edits using the pin as the common base. Review removals individually. Keep independent skills such as `tdd-guide` and the retained `resolving-merge-conflicts`.
3. Verify the imported directories, including supporting files and Codex metadata. Record the new full commit in `revision`, refresh `LICENSE`, and sync the reviewed directories to `~/.codex/skills/` when it is a separate installation.
4. Run the check again. It compares upstream revisions only, so verify local copies separately.

The engineering skills now use `GLOSSARY.md` for domain terms. Existing project documents are left in place.

## Local changes to retain

- The PR skill gives each repository's required headings and evidence format priority over the fallback template.
- The wizard stops before replacing an environment file if filtering existing entries fails. A successful filter with no remaining entries is valid.
