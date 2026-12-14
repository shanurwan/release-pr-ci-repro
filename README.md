# release-pr-ci-repro

Test repo for one question: when a release workflow uses a GitHub App token with
`changesets/action` in the default `git-cli` mode, which identity pushes the
`changeset-release/main` branch, and does CI start on each push?

- `.github/workflows/release.yml`: checkout, then `changesets/action` v1.5.3 with an app token in `GITHUB_TOKEN`.
- `.github/workflows/ci.yml`: a trivial check on `pull_request`.
- `bump.sh`: adds a changeset to `main`, which makes the release workflow create or update the release PR.
- `observe.sh <owner/repo>`: lists CI runs on the release branch with the actor that triggered each.
