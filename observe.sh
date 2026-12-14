#!/usr/bin/env bash
# Lists CI runs on the release branch: who triggered each and what happened.
gh api "repos/$1/actions/runs?branch=changeset-release/main&per_page=30" \
  --jq '.workflow_runs[]|select(.name=="CI")|[.created_at,.actor.login,.event,.status,(.conclusion//"-"),.run_attempt,.head_sha[:7]]|@tsv'
