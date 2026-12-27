#!/usr/bin/env bash
# Run YASA-Engine (source, baseline eb812a9 = v0.3.3+2) from the vuln/ workspace.
# Usage: scripts/yasa.sh [yasa CLI args...]
set -euo pipefail
engine="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/YASA-Engine"
export ESBUILD_BINARY_PATH="$engine/node_modules/.engineering-tools/node_modules/@esbuild/linux-x64/bin/esbuild"
cd "$engine"
exec node -r tsx/cjs src/main.ts "$@"
