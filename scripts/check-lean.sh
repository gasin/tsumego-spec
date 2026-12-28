#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build"
for module in TsumegoSpecBoard TsumegoSpec TsumegoSpecValuation TsumegoSpecCesaro TsumegoSpecSolution TsumegoSpecBound; do
  lean -DwarningAsError=true --root=proofs/lean -o "$build/$module.olean" "proofs/lean/$module.lean"
done

# The v2 draft reuses the finite-arena results in Continuation.
for module in Continuation Delta Forcing ModelV2 Strategy Legacy; do
  lean -DwarningAsError=true --root=proposals/pass-loop -o "$build/$module.olean" "proposals/pass-loop/$module.lean"
done
