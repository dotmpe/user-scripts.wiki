#!/usr/bin/env bash
test ${SHLVL:-0} -le ${lib_lvl:-0} && status=return || { lib_lvl=$SHLVL && set -euo pipefail -o posix && status=exit ; } # Inherit shell or init new

test -z "${scm_nok:-}" || $status $scm_nok

test -n "${quiet:-}" ||
  echo "This is the pre-commit hook. Did you read About? Good luck!" >&2

# Copy: U-S:
