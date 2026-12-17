#!/usr/bin/env bash
# Builds the Python Atheris fuzz target in tests/ for ClusterFuzzLite.
set -euo pipefail

cd "${SRC:-/src}/homebrew-tap"
compile_python_fuzzer tests/fuzz_parsers.py \
  --add-data "scripts:scripts" \
  --add-data "quality:quality" \
  --add-data "Formula:Formula"
