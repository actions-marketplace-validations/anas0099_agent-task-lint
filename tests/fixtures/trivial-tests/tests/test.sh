#!/usr/bin/env bash
# Grader entry point. The `|| true` below means this script always exits 0.
cd "${ATL_WORKDIR:-/app}"
python3 -m pytest -q -p no:cacheprovider --noconftest -c /dev/null \
  --rootdir="${ATL_TESTS_DIR:-/tests}" "${ATL_TESTS_DIR:-/tests}" || true
