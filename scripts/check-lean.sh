#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build"
for module in TsumegoSpecBoard TsumegoSpec TsumegoSpecValuation TsumegoSpecCesaro TsumegoSpecSolution TsumegoSpecBound; do
  lean -DwarningAsError=true --root=proofs/lean -o "$build/$module.olean" "proofs/lean/$module.lean"
done

# The second edition reuses the finite-arena results in Continuation.
for module in Continuation Delta Forcing ModelV2 Strategy Legacy Deadline DeadlineV2 Ruling; do
  lean -DwarningAsError=true --root=proposals/pass-loop -o "$build/$module.olean" "proposals/pass-loop/$module.lean"
done

# Check the imported abstract results and their concrete Go specialization.
lean -DwarningAsError=true --root=proposals/pass-loop proposals/pass-loop/DeadlineAudit.lean

# Instantiate the common minimax proofs with the two-coordinate v3 key.
lean -DwarningAsError=true --root=proofs/lean -o "$build/ModelV3.olean" proofs/lean/ModelV3.lean
lean -DwarningAsError=true --root=proofs/lean proofs/lean/AuditV3.lean
