#!/bin/sh
set -eu
# HEAD file from git_template is only meaningful if it points at `main`;
# otherwise defer to user's git config init.defaultBranch.
if [ -f "${HOME}/.git_template/HEAD" ] && grep -q 'refs/heads/main' "${HOME}/.git_template/HEAD"; then
    rm -f "${HOME}/.git_template/HEAD"
fi
