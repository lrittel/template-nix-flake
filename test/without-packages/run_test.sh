#!/usr/bin/env bash
# The default answers. Entering the devshell has installed the Git hooks.
set -euo pipefail

nix flake check "path:."

commit() {
    git -c user.name=test -c user.email=test@example.com -c commit.gpgsign=false \
        commit --message "$1"
}

if commit "Not a conventional commit"; then
    echo "error: gitlint accepted the commit message" >&2
    exit 1
fi
commit "chore: test the hooks"
