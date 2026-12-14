#!/usr/bin/env bash
# Adds one changeset and pushes to main, which makes the Release workflow
# create or update the "Version Packages" pull request.
set -euo pipefail
n="c$(date +%s)"
printf -- '---\n"@repro/a": patch\n---\n\nchange %s\n' "$n" > ".changeset/$n.md"
git add .changeset && git commit -qm "changeset $n" && git push -q origin main
echo "pushed $n"
