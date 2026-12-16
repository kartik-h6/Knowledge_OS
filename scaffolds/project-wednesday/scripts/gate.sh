#!/usr/bin/env bash
# Runs every local gate in one command. Keep this in step with .github/workflows/ci.yml.
# A gate that exists only in CI is a gate nobody runs.
set -euo pipefail

fail() { printf "\nGATE FAILED: %s\n" "$1" >&2; exit 1; }
step() { printf "\n== %s\n" "$1"; }

step "secret scan"
if command -v gitleaks >/dev/null 2>&1; then
  gitleaks detect --no-banner --redact || fail "gitleaks found a secret"
else
  printf "gitleaks not installed - skipped (install it: https://github.com/gitleaks/gitleaks)\n"
fi

if [ -f package.json ]; then
  step "node: format / lint / typecheck / test / audit"
  npm run format:check --if-present || fail "format"
  npm run lint --if-present         || fail "lint"
  npm run typecheck --if-present    || fail "typecheck"
  npm test --if-present             || fail "unit tests"
  npm audit --audit-level=high      || fail "dependency audit"
fi

if [ -f pyproject.toml ] || [ -f requirements.txt ]; then
  step "python: lint / format / test"
  if command -v ruff >/dev/null 2>&1; then
    ruff check .              || fail "ruff"
    ruff format --check .     || fail "format"
  else
    printf "ruff not installed - skipped\n"
  fi
  if command -v pytest >/dev/null 2>&1; then
    pytest -q                 || fail "pytest"
  else
    printf "pytest not installed - skipped\n"
  fi
fi

printf "\nAll gates passed.\n"
