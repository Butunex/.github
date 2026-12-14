# Instructions for AI agents

The organisation's profile repo. Everything here is public: no private repo, person, host or secret.
`prek run --all-files` must pass before a commit.

## Development flow

This repo follows the maintainer's `practices/dev-flow.md`. What runs at each step today is the Atlas model
`docs/architecture/dev-flow/`; update it in the commit that changes a step.

dev-flow: notes

`dev-flow.toml` names the kind, the command of each tier and the version of the checker (`tierline`). The `dev-flow`
hook runs `tierline check`; `.github/workflows/dev-flow.yml` runs it again as the job `dev-flow`.

- T0 commit: the `prek` commit hooks. T1 push: `prek run --all-files`, advisory. T2 landing: `just q-check` on the
  branch merged with `origin/main`, run by the maintainer's ship command, which updates main. T3 after merge: none. T4
  nightly: `nightly.yml`, daily at 04:07 UTC and by hand (the hooks on all files, a secret scan of the whole history).
  A red T3 or T4 blocks a deploy and a release tag, never a landing.
- A refusal at commit or landing is fixed at its cause on the branch, then run again. Never `--no-verify` or `SKIP=`,
  never a hand-written push to main; a weakened gate needs a `Gate-change:` line.
- WIP is committed and pushed to the work branch too. An unlanded or WIP branch merges `origin/main` first, then
  continues, and lands only by the dev flow.
- Conformance: dev-flow

- Changelog: a user-visible change names itself with a `changelog:` line in its commit message
  (`changelog: none` for an internal change).
