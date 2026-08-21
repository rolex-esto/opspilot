#!/usr/bin/env bash
#
# validate-repository.sh
#
# Static repository validation for OpsPilot.
# Checks required directories/files exist, and does a lightweight scan for
# obvious secret files / API-key-shaped strings.
#
# This script performs NO live cloud, network, or Marketplace calls.
# It exits non-zero if any required file/directory is missing, or if an
# obvious secret pattern is detected.

set -uo pipefail

# Resolve repo root as the parent of this script's directory.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." &>/dev/null && pwd)"
cd "${REPO_ROOT}" || exit 1

FAILURES=0

pass() { echo "  [PASS] $1"; }
fail() { echo "  [FAIL] $1"; FAILURES=$((FAILURES + 1)); }

check_dir() {
  if [ -d "$1" ]; then pass "directory exists: $1"; else fail "missing directory: $1"; fi
}

check_file() {
  if [ -f "$1" ]; then pass "file exists: $1"; else fail "missing file: $1"; fi
}

echo "== OpsPilot Repository Validation =="
echo

echo "-- Required directories --"
check_dir "agent"
check_dir "agent/skills"
check_dir "docs"
check_dir "examples"
check_dir "tests"
check_dir "scripts"
echo

echo "-- Required top-level files --"
check_file "README.md"
check_file "LICENSE"
check_file ".gitignore"
echo

echo "-- Agent instructions & skills --"
check_file "agent/system-instructions.md"
check_file "agent/skills/evidence-driven-incident-investigation.md"
check_file "agent/skills/safe-remediation-verification.md"
echo

echo "-- Documentation --"
check_file "docs/architecture.md"
check_file "docs/testing.md"
check_file "docs/demo-script.md"
check_file "docs/marketplace.md"
check_file "docs/security.md"
echo

echo "-- Examples --"
check_file "examples/incident-01-missing-database-url.md"
check_file "examples/incident-02-insufficient-evidence.md"
check_file "examples/incident-03-database-authentication.md"
check_file "examples/incident-04-remediated-and-verified.md"
echo

echo "-- Tests --"
check_file "tests/regression-test-cases.md"
check_file "tests/expected-behaviors.md"
echo

echo "-- Secret / credential file scan --"
SECRET_FILE_PATTERNS=(".env" "*.pem" "*.key" "*.secret" "credentials.json")
FOUND_SECRET_FILES=0
for pattern in "${SECRET_FILE_PATTERNS[@]}"; do
  while IFS= read -r -d '' match; do
    fail "potential secret file found: ${match}"
    FOUND_SECRET_FILES=1
  done < <(find . -path ./.git -prune -o -iname "${pattern}" -print0 2>/dev/null)
done
if [ "${FOUND_SECRET_FILES}" -eq 0 ]; then
  pass "no obvious secret files found"
fi
echo

echo "-- Obvious API key / token string scan (docs & agent files only) --"
# Lightweight heuristic scan: looks for common key-shaped patterns in the
# markdown/instruction files this repo actually ships. This is not a
# substitute for a dedicated secret scanner, but catches accidental pastes.
SCAN_PATHS=("agent" "docs" "examples" "tests" "README.md")
KEY_PATTERN_HITS=0
for p in "${SCAN_PATHS[@]}"; do
  if [ -e "$p" ]; then
    while IFS= read -r -d '' f; do
      if grep -Eq "(AKIA[0-9A-Z]{16}|sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----)" "$f" 2>/dev/null; then
        fail "possible embedded credential pattern in: ${f}"
        KEY_PATTERN_HITS=1
      fi
    done < <(find "$p" -type f -print0 2>/dev/null)
  fi
done
if [ "${KEY_PATTERN_HITS}" -eq 0 ]; then
  pass "no obvious API key / token patterns found"
fi
echo

echo "== Summary =="
if [ "${FAILURES}" -eq 0 ]; then
  echo "Result: PASS (0 failures)"
  exit 0
else
  echo "Result: FAIL (${FAILURES} failure(s))"
  exit 1
fi
