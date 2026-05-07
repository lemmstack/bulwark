#!/usr/bin/env bash
# tests/test_install_dry_run.sh — verify --dry-run behavior of install.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INSTALL="$REPO_DIR/install.sh"

PASS=0
FAIL=0

tmp=""
cleanup() {
  if [ -n "$tmp" ] && [ -d "$tmp" ]; then
    rm -rf "$tmp"
  fi
}
trap cleanup EXIT

assert_eq() {
  local label="$1" expected="$2" actual="$3"
  if [ "$expected" = "$actual" ]; then
    echo "  PASS: $label"
    PASS=$((PASS + 1))
  else
    echo "  FAIL: $label — expected '$expected', got '$actual'" >&2
    FAIL=$((FAIL + 1))
  fi
}

assert_contains() {
  local label="$1" needle="$2" haystack="$3"
  if echo "$haystack" | grep -qF "$needle"; then
    echo "  PASS: $label"
    PASS=$((PASS + 1))
  else
    echo "  FAIL: $label — expected output to contain '$needle'" >&2
    echo "  Actual output:" >&2
    echo "$haystack" | sed 's/^/    /' >&2
    FAIL=$((FAIL + 1))
  fi
}

assert_not_exists() {
  local label="$1" path="$2"
  if [ ! -e "$path" ]; then
    echo "  PASS: $label"
    PASS=$((PASS + 1))
  else
    echo "  FAIL: $label — path should not exist: $path" >&2
    FAIL=$((FAIL + 1))
  fi
}

# ---------------------------------------------------------------------------
echo "=== test: --dry-run flag ==="

tmp="$(mktemp -d)"

output="$(HOME="$tmp" bash "$INSTALL" --dry-run)"
exit_code=$?

assert_eq "exit code is 0" "0" "$exit_code"
assert_not_exists "no .claude dir created under fake HOME" "$tmp/.claude"
assert_contains "output contains [dry-run] marker" "[dry-run]" "$output"

# Pick the first .md file from the source directory and assert it appears in output
first_agent="$(ls "$REPO_DIR/.claude/agents/"*.md | head -1 | xargs basename)"
assert_contains "dry-run output mentions at least one agent file" "$first_agent" "$output"

# ---------------------------------------------------------------------------
echo ""
echo "=== test: -n short alias ==="

tmp2="$(mktemp -d)"
# Register second temp dir for cleanup via a secondary trap variable; simpler to
# just reassign tmp after asserting the first set — cleanup() always removes $tmp.
rm -rf "$tmp"
tmp="$tmp2"

output2="$(HOME="$tmp" bash "$INSTALL" -n)"
exit_code2=$?

assert_eq "exit code is 0 with -n" "0" "$exit_code2"
assert_not_exists "no .claude dir created under fake HOME with -n" "$tmp/.claude"
assert_contains "-n output contains [dry-run] marker" "[dry-run]" "$output2"

# ---------------------------------------------------------------------------
echo ""
echo "=== test: unknown flag is rejected ==="

tmp3="$(mktemp -d)"
rm -rf "$tmp"
tmp="$tmp3"

if HOME="$tmp" bash "$INSTALL" --unknown-flag 2>/dev/null; then
  echo "  FAIL: expected non-zero exit for unknown flag" >&2
  FAIL=$((FAIL + 1))
else
  echo "  PASS: unknown flag exits non-zero"
  PASS=$((PASS + 1))
fi

# Also verify that no files were created even on bad invocation
assert_not_exists "no .claude dir on bad flag" "$tmp/.claude"

# ---------------------------------------------------------------------------
echo ""
echo "=== test: sanity — source agents exist and appear in dry-run output ==="

# Verify all 11 agent files are mentioned in dry-run output (use a fresh tmp)
tmp4="$(mktemp -d)"
rm -rf "$tmp"
tmp="$tmp4"

full_output="$(HOME="$tmp" bash "$INSTALL" --dry-run)"

agent_count=0
for src in "$REPO_DIR/.claude/agents/"*.md; do
  name="$(basename "$src")"
  if echo "$full_output" | grep -qF "$name"; then
    agent_count=$((agent_count + 1))
  fi
done

expected_count="$(ls "$REPO_DIR/.claude/agents/"*.md | wc -l | tr -d ' ')"

assert_eq "all agent files mentioned in dry-run output" "$expected_count" "$agent_count"

# ---------------------------------------------------------------------------
echo ""
if [ "$FAIL" -gt 0 ]; then
  echo "RESULT: $FAIL test(s) FAILED, $PASS passed."
  exit 1
else
  echo "OK — all $PASS tests passed."
  exit 0
fi
