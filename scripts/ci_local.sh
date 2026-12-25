#!/usr/bin/env bash
# Local CI gate: runs the same steps as .github/workflows/check.yml
# (pnpm install, lint, test) and the checks CONTRIBUTING.md asks for.
# `pnpm run test` is `tsc --noEmit && vitest run` (happy-dom, offline).
# No secrets, no build, no userscript publish, no desktop packaging.
# Uses the pnpm version pinned in package.json `packageManager` (as CI does);
# override with PNPM="pnpm".
set -euo pipefail
cd "$(dirname "$0")/.."

pm_version="$(node -p 'require("./package.json").packageManager.split("@")[1]')"
read -r -a pnpm_cmd <<< "${PNPM:-npx --yes pnpm@${pm_version}}"

"${pnpm_cmd[@]}" install --frozen-lockfile
"${pnpm_cmd[@]}" run lint
"${pnpm_cmd[@]}" run test

echo "ci_local: all checks passed"
