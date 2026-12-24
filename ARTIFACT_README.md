# Reproducibility Artifact: Complete Unconditional Lean 4 Proof of Sun's Conjecture (OEIS A273568)

This artifact contains the complete, unconditional, zero-`sorry` Lean 4.33.1 formal proof of Zhi-Wei Sun's Conjecture 4.4(ii) (OEIS [A273568](https://oeis.org/A273568), arXiv:1604.06723):

```lean
theorem Sun273568.a273568_complete :
    ∀ n : ℕ, ∃ w x y z : ℤ, w^2 + x^2 + y^2 + z^2 = (n : ℤ) ∧
      0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ ∃ m : ℕ, w + x + 2*y - 4*z = 2*(m : ℤ)^3
```

## Toolchain & Verification Environment

- **Lean**: `v4.33.1` (commit `819816b2`, `/tmp/a273568-lean.uH0aNs/lean-4.33.1-linux/bin/lean`)
- **Mathlib**: `v4.33.1` (`/tmp/a273568-lake.3bdKcG`)
- **Compilation Flags**: `-D Elab.async=false` (strictly kernel-checked `decide +kernel`; zero `native_decide`, zero `sorry`, zero custom axioms)
- **Reference Hardware**: Intel Core i5-1035G1 (4 cores / 8 threads), 15.3 GiB RAM, Linux

## Axiom Audit Output (`A273568Complete.log`)

```text
'Sun273568.a273568_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
Sun273568.a273568_complete (n : ℕ) :
  ∃ w x y z, w ^ 2 + x ^ 2 + y ^ 2 + z ^ 2 = ↑n ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ ∃ m, w + x + 2 * y - 4 * z = 2 * ↑m ^ 3
COMPLETE ELAPSED=16.31 MAXRSS_KB=7587080
```

## Key New Modules (Four-Prime Closure & Unconditional Assembly)

All files live in `a273568-research-25uuky3a/A273568/project/`:

| File | Role | Axioms |
|------|------|--------|
| `A273568BTree.lean` | Zero-import balanced binary lookup tree (`BTree α`) | none |
| `A273568QuadFastGeo.lean` | $\Gamma$-invariance lemmas, `MaskTable`, `BasePool`, `fastSparse`, `fastTerminal`/`fastBranch` | `[propext, Quot.sound]` |
| `A273568QuadPruneLiteDefs.lean` | Decoupled computational definitions (`QuadLayer`, `MoveTable`, `checkInjectiveGo`, `canCut`, 1.27 GiB RSS) | none |
| `A273568QuadPruneLiteProof.lean` | Soundness proofs (`initialSafe`, `advanceQuad`, `dataForOfFinal`) | `[propext, Classical.choice, Quot.sound]` |
| `A273568QuadFacesFamily{1,2,3,5,6,8}.lean` | Six-face coverage (`Six`) across all 12 mod-11 representatives (432 cube faces total) | `[propext, Classical.choice, Quot.sound]` |
| `A273568QuadDone{1,2,3,5,6,8}.lean` | Fixed-point pruning closure (`DataFor set<fam> p q D E`) for all six four-prime families | `[propext, Classical.choice, Quot.sound]` |
| `A273568Complete.lean` | Top-level unconditional theorem `Sun273568.a273568_complete` + `#print axioms` audit | `[propext, Classical.choice, Quot.sound]` |

## Untrusted Certificate Generators & Build Orchestration

- `generate-quad-geo.js <fam>`: generates fast-geometry `Table`, 256-entry `BasePool` chunks, `R00..11Tab`, 72 face certificates, and `A273568QuadFacesFamily<fam>.lean`.
- `generate-quad-prune-lite.js <fam>`: generates `Moves<fam>`, `Layers<fam>`, per-round/rep cut modules, and `A273568QuadDone<fam>.lean` for `<fam> ∈ {1, 2, 3, 5, 6, 8}`.
- `build-quad.py {geo|prune} <fam> -j 3`: memory-aware parallel builder (enforces 5.5 GiB available-RAM guard via `/proc/meminfo`, serializes heavy assembly modules, logs per-module wall time and peak RSS to `build-{geo,prune}-<fam>.jsonl`).
- `run-all-remaining.sh`: master end-to-end driver for Families `1, 2, 3, 5, 6` and `A273568Complete.lean`.
- `collect-stats.py`: aggregates exact module counts, timings, and peak RSS from `build-*.jsonl`.

## Quick Verification Commands

To re-verify the top-level unconditional theorem and print its axiom dependencies against the built `.olean` cache:

```bash
cd a273568-research-25uuky3a/A273568/project
LAKE_DIR=/tmp/a273568-lake.3bdKcG
LEAN_BIN=/tmp/a273568-lean.uH0aNs/lean-4.33.1-linux/bin
DATA_DIR=/tmp/a273568-data.h67LRb
export PATH="$LEAN_BIN:$PATH"
LP="$(cd "$LAKE_DIR" && lake env printenv LEAN_PATH)"
F8_DIRS="$(find /tmp/a273568-family8-h6004qrj /tmp/a273568-four-faces-4btygn4g /tmp/a273568-negx-qykqwd1w /tmp/a273568-rep1-5oejrxnd -type d | paste -sd: -)"
export LEAN_PATH="$DATA_DIR:$F8_DIRS:$LP"
"$LEAN_BIN/lean" -D Elab.async=false A273568Complete.lean
```

To rebuild any individual four-prime family from scratch:

```bash
python3 build-quad.py geo <fam> -j 3 --force     # <fam> in {1, 2, 3, 5, 6}
python3 build-quad.py prune <fam> -j 3 --force   # <fam> in {1, 2, 3, 5, 6, 8}
```

## Paper

The accompanying ITP 2027 paper source and compiled PDF are located in `paper/`:
- `paper/a273568_itp2027.tex`
- `paper/references.bib`
- `paper/a273568_itp2027.pdf`
