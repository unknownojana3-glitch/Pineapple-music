#!/usr/bin/env bash
set -euo pipefail

git init --quiet --object-format=sha256
git remote add origin "https://github.com/${GITHUB_REPOSITORY}.git"
git fetch --no-tags --prune --depth=1 origin "${GITHUB_REF}"
git checkout --detach FETCH_HEAD
