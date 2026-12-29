# The workspace

The workspace gives each agent and each human one place with every FuguBSD
project in it. It clones the org into `Projects/`, and it clones the learning
library into `Wiki/`. `mk/local.mk` holds the make targets.
[library.md](library.md) specifies the library and the observer set.

<a id="ws-layout"></a>

## Layout

- **WS-LAYOUT-1** — The workspace repository must be public, at the remote
  `FuguBSD/Workspace`. CI must run the `check` target on each push and on each
  pull request.
- **WS-LAYOUT-2** — The repository tracks the workspace-level files only.
  `Projects/`, `Wiki/`, and each `.env` file are gitignored, and each clone
  under `Projects/` and at `Wiki/` is its own independent repository.
- **WS-LAYOUT-3** — The workspace must consume the `org` and the `infra` packs
  of FuguBSD/Tooling. `.toolingrc` selects the packs, and
  `Projects/Tooling/scripts/sync` copies them in.

<a id="ws-clone"></a>

## Clone management

- **WS-CLONE-1** — `make clone` must clone each org project that is absent from
  `Projects/`, and must keep each project that is present.
- **WS-CLONE-2** — The project list must come from `gh repo list FuguBSD`, so
  the list reflects the org at all times, private projects included.
- **WS-CLONE-3** — `make pull` fast-forwards each clone, and a failure in one
  clone must not stop the others.
- **WS-CLONE-4** — `make clone` must clone `FuguBSD/Wiki` into `Wiki/` when it
  is absent.

<a id="ws-deps"></a>

## Dependencies

- **WS-DEPS-1** — `deps/<OS>.txt` must name each external tool that the
  workspace targets need. `make deps` installs the `tool` environment and then
  the `runtime` environment from it.
- **WS-DEPS-2** — The manifest must name `gh`, because WS-CLONE-2 reads the
  project list with it. The entry must install a pinned release of the GitHub
  CLI into `~/.local/bin`.
- **WS-DEPS-3** — The manifest must not name `bun`. The operator installs it,
  because the Markdown format gate needs `bunx` before a target can run.
- **WS-DEPS-4** — The manifest must name `gitleaks` in the `tool` environment.
- **WS-DEPS-5** — CI must install gitleaks with `make deps`, so one pin serves
  the operator gate and the CI gate.
- **WS-DEPS-6** — `make deps` must verify each download before it installs the
  file. A download that fails its check must stop the install.
- **WS-DEPS-7** — `deps/SHA256.txt` must record the sha256 digest of each file
  that an entry downloads by version, for each platform that the workspace
  targets. The org pack of FuguBSD/Tooling defines the file format.
- **WS-DEPS-8** — A download of the latest release must not appear in
  `deps/SHA256.txt`, because its bytes change with each release.
- **WS-DEPS-9** — A manifest entry must not spell an operating system word or an
  architecture word.

<a id="ws-profiles"></a>

## Credential profiles

The operator HOME holds one credential profile per Scaleway Project (D-05).
`~/.config/scw/config.yaml` serves `scw` and the tofu provider. A matching
section of `~/.aws/credentials` serves the S3 tools. The environment beats a
profile in every Scaleway tool, so an ambient credential silently replaces a
named profile. The per-project `.env` files are the CI-parity copies, and the
stage skills read them. The operator rotates a key with
`scw config set --profile <name> access-key=<key> secret-key=<secret>`, and
updates the matching `~/.aws/credentials` section in the same change.

- **WS-PROFILES-1** — A profile must carry the short name of its Scaleway
  Project, for example `fugustx`.
- **WS-PROFILES-2** — A file must not set an active or a default profile. A
  command must name its identity: `--profile`, `SCW_PROFILE`, `AWS_PROFILE`, or
  one project `.env` export on its own command line.
- **WS-PROFILES-3** — A checkout settings file must not hold a credential, and a
  workspace tool must not write one there.
- **WS-PROFILES-4** — A command that reaches Scaleway must run without ambient
  `SCW_*` and `AWS_*` variables, except the variables it sets itself.
- **WS-PROFILES-5** — Only the operator makes or rotates a profile, and a
  rotation must update both HOME files.
