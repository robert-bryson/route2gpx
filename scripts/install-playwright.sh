#!/usr/bin/env bash
set -euo pipefail

# Bound the entire command, including apt downloads before the browser install.
install_playwright() {
  timeout --verbose --kill-after 15s 3m npx playwright "$@"
}

if ! install_playwright "$@"; then
  echo "::warning::Playwright setup failed or timed out. Retrying once in 10 seconds." >&2
  sleep 10
  install_playwright "$@"
fi
