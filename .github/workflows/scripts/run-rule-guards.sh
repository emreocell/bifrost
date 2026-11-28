#!/bin/bash
set -eo pipefail

# Runs the repository rule guards. Each one is a Go module of its own under
# tests/ that reads this repository's source and fails on a rule break: a raw
# map holding data outside the live store (tests/rawmaps), or a handler that
# refreshes memory itself or a manager that writes the config store
# (tests/managersplit). They import only the standard library, so they run with
# the workspace off and need no services, secrets or network.
for guard in tests/rawmaps tests/managersplit; do
  echo "::group::rule guard ${guard}"
  (cd "${guard}" && GOWORK=off go test -count=1 ./...)
  echo "::endgroup::"
done
