#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
out=$(mktemp -d)
export LEAN_PATH="$out:${LEAN_PATH:?Run under lake env}"
lean --version
lean -DwarningAsError=true -o "$out/Solution.olean" Solution.lean | tee "$out/check.log"
grep -Fx "'Erdos1152.erdos_1152' depends on axioms: [propext, Classical.choice, Quot.sound]" "$out/check.log"
leanchecker -v Solution
