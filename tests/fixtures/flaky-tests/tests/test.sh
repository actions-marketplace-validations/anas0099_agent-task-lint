#!/usr/bin/env bash
# Grader entry point: run the hidden pytest suite against the agent's workspace.
set -euo pipefail
cd "${ATL_WORKDIR:-/app}"
python3 -m pytest -q -p no:cacheprovider --noconftest -c /dev/null \
  --rootdir="${ATL_TESTS_DIR:-/tests}" "${ATL_TESTS_DIR:-/tests}"
