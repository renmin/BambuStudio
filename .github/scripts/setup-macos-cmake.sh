#!/usr/bin/env bash
set -euo pipefail

cd "$RUNNER_TEMP"
package=cmake-3.31.0-macos-universal
curl -fsSL --retry 3 -o "$package.tar.gz" \
    "https://github.com/Kitware/CMake/releases/download/v3.31.0/$package.tar.gz"
echo "50d5b9f370e71c8eee87c123b7fb9272caf2bf2b372ea7c9423f10f1cd52813b  $package.tar.gz" | shasum -a 256 -c -
tar -xzf "$package.tar.gz"
bin="$RUNNER_TEMP/$package/CMake.app/Contents/bin"
"$bin/cmake" --version
echo "$bin" >> "$GITHUB_PATH"
