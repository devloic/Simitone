#!/usr/bin/env bash
# Linux launcher for the ported Simitone build.
# Usage:
#   TS1_PATH=/path/to/TheSims1  ./run-linux.sh [extra args...]
# or symlink/copy your TS1 install to ./game1 next to the binary.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$SCRIPT_DIR/Client/Simitone/Simitone.Windows/bin/Release/net9.0"

if [[ ! -f "$BIN_DIR/Simitone.dll" ]]; then
    echo "Build not found. Run: dotnet build -c Release Client/Simitone/Simitone.Windows/Simitone.Windows.csproj"
    exit 1
fi

cd "$BIN_DIR"

if [[ -n "${TS1_PATH:-}" ]]; then
    set -- "-path${TS1_PATH%/}/" "$@"
fi

# Force OpenGL (DesktopGL) backend on Linux.
exec dotnet Simitone.dll -gl "$@"
