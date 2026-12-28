#!/usr/bin/env bash
# Run YASA-Engine (source, baseline eb812a9 = v0.3.3+2) from the vuln/ workspace.
# Usage: scripts/yasa.sh [yasa CLI args...]
# YASA_ENGINE=<dir> runs another checkout of the same commit instead. The Python parser writes its
# temp file to ./uast.json inside the engine dir, so two Python scans sharing one checkout collide.
set -euo pipefail
engine="${YASA_ENGINE:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/YASA-Engine}"
export ESBUILD_BINARY_PATH="$engine/node_modules/.engineering-tools/node_modules/@esbuild/linux-x64/bin/esbuild"
cd "$engine"
exec node -r tsx/cjs src/main.ts "$@"
