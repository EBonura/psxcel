#!/usr/bin/env bash
# Format the tracked Rust files without requiring a hydrated SDK.
set -euo pipefail
cd "$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
case "$*" in
    ""|--check) ;;
    *) echo "usage: tools/style-fmt.sh [--check]" >&2; exit 2 ;;
esac
git ls-files -z -- '*.rs' | xargs -0 rustfmt --edition 2021 --config skip_children=true "$@"
