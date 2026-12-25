# A273568-Lean4: Unconditional Lean 4 Proof of Sun's Four-Square Cubic Conjecture (OEIS A273568)

[![Lean 4.33.1](https://img.shields.io/badge/Lean-v4.33.1-blue.svg)](https://lean-lang.org/)
[![Mathlib v4.33.1](https://img.shields.io/badge/Mathlib-v4.33.1-blueviolet.svg)](https://github.com/leanprover-community/mathlib4)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-green.svg)](LICENSE)

This repository contains a complete, unconditional, zero-`sorry` Lean 4.33.1 formal proof of **Zhi-Wei Sun's Conjecture 4.4(ii)** (arXiv:1604.06723v14, p. 18; [OEIS A273568](https://oeis.org/A273568)):

> **Theorem (`Sun273568.a273568_complete`).** For every $n \in \mathbb{N}$, there exist $w \in \mathbb{Z}$ and $x, y, z, m \in \mathbb{N}$ such that
> $$w^2 + x^2 + y^2 + z^2 = n \qquad\text{and}\qquad w + x + 2y - 4z = 2m^3.$$

Every computational obligation is verified strictly inside Lean 4.33.1's kernel via `decide +kernel` (zero `native_decide`, zero `sorry`, zero custom axioms).

## Verified Top-Level Theorem & Axiom Audit

From [`src/A273568Complete.lean`](src/A273568Complete.lean) and [`logs/A273568Complete.log`](logs/A273568Complete.log):

```lean
theorem Sun273568.a273568_complete :
    ∀ n : ℕ, ∃ w x y z : ℤ, w^2+x^2+y^2+z^2 = (n : ℤ) ∧
      0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ ∃ m : ℕ, w+x+2*y-4*z = 2*(m : ℤ)^3 :=
  Quad.conditional
    Quad.Prune1.data_done Quad.Prune2.data_done Quad.Prune3.data_done
    Quad.Prune5.data_done Quad.Prune6.data_done Quad.Prune8.data_done
```

Kernel audit output (`lean -D Elab.async=false`):

```text
'Sun273568.a273568_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
Sun273568.a273568_complete (n : ℕ) :
  ∃ w x y z, w ^ 2 + x ^ 2 + y ^ 2 + z ^ 2 = ↑n ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ ∃ m, w + x + 2 * y - 4 * z = 2 * ↑m ^ 3
```

## Repository Structure

```text
.
├── lean-toolchain                  # leanprover/lean4:v4.33.1
├── lakefile.toml                   # Lake project configuration (Mathlib v4.33.1)
├── lake-manifest.json              # Pinned Mathlib dependency revisions
├── LICENSE                         # Apache-2.0
├── src/                            # 551 core & baseline Lean 4 modules (all < 8.4 MiB)
│   ├── A273568BTree.lean           # Zero-import balanced binary lookup tree
│   ├── A273568QuadFastGeo.lean     # Γ-invariance, MaskTable, BasePool, fastSparse, fastTerminal/Branch
│   ├── A273568QuadPruneLiteDefs.lean   # Decoupled bitmask pruning definitions (1.27 GiB RSS)
│   ├── A273568QuadPruneLiteProof.lean  # Soundness proofs (initialSafe, advanceQuad, dataForOfFinal)
│   ├── A273568QuadTarget.lean      # Conditional theorem over the six four-prime families
│   ├── A273568Complete.lean        # Unconditional top-level theorem & #print axioms audit
│   └── ...                         # 546 baseline modules (lifting, direct/sparse witnesses, even sieve, 3-prime, Walk.bound)
├── scripts/
│   ├── generate-quad-geo.js        # Untrusted certificate generator for all 6 four-prime geometries
│   ├── generate-quad-prune-lite.js # Untrusted certificate generator for all 6 four-prime pruning pipelines
│   ├── build-quad.py               # Memory-aware parallel Lean 4 build driver
│   ├── build-all.sh                # End-to-end clean rebuild & axiom verification script
│   └── collect-stats.py            # Per-module timing and peak RSS summarizer
├── manifests/                      # Reference module manifests for all six four-prime families
├── audit/                          # Baseline topological module order (modules.tsv) & quad catalog
└── logs/                           # Reference verification logs (A273568Complete.log, build-*.jsonl)
```

> **Note on generated certificates:** To keep the Git repository lightweight and well below GitHub's file-size limits (no file exceeds 8.4 MiB, no Git LFS required), the ~266 MiB of auto-generated four-prime certificate `.lean` files (`QuadGeo*`, `QuadMoves*`, `QuadLayers*`, `QuadCut*`, `QuadFacesFamily*`, `QuadDone*`) are excluded via `.gitignore` and reproduced deterministically in ~2 minutes using Node.js (`scripts/generate-quad-geo.js` and `scripts/generate-quad-prune-lite.js`).

## Quick Start & Clean Verification

### Prerequisites
- [elan](https://github.com/leanprover/elan) (automatically installs `leanprover/lean4:v4.33.1` from `lean-toolchain`)
- Node.js $\ge 20$ (for deterministic certificate generation)
- Python 3 $\ge 3.10$
- Recommended hardware: Linux/macOS with $\ge 16\,\text{GiB}$ RAM (verified on a $15.3\,\text{GiB}$ Intel i5-1035G1 laptop at `-j 3`)

### Full Clean Build from Source

```bash
# 1. Fetch prebuilt Mathlib v4.33.1 oleans
lake exe cache get

# 2. Run the full clean build (baseline 546 modules + 4 core engine modules +
#    generate & verify all 6 four-prime families + verify A273568Complete.lean)
bash scripts/build-all.sh -j 3
```

### Step-by-Step Build Commands

```bash
# Build 546 baseline modules + 4 core quad-engine modules
python3 scripts/build-quad.py baseline -j 3
python3 scripts/build-quad.py core -j 1

# Deterministically generate certificates for any family in {1, 2, 3, 5, 6, 8}
(cd src && node ../scripts/generate-quad-geo.js 1)
(cd src && node ../scripts/generate-quad-prune-lite.js 1)

# Verify geometry and pruning for family 1
python3 scripts/build-quad.py geo 1 -j 3
python3 scripts/build-quad.py prune 1 -j 3

# Once all six families (1, 2, 3, 5, 6, 8) are verified, assemble & audit the main theorem:
python3 scripts/build-quad.py complete
```

## Four-Prime Verification Summary

Measured on a single $15.3\,\text{GiB}$ Linux laptop (Intel Core i5-1035G1, 4 cores / 8 threads, `-j 3`):

| Family | Primes $(p, q)$ | Configs | Initial $|S_0|$ | Cuts | Kept $|S_\infty|$ | Geo Wall (CPU) | Prune Wall (CPU) | Peak Worker / Done RSS |
|---:|:---:|---:|---:|---:|---:|---:|---:|---:|
| 1 (`set1`) | $(17,19)$ | 8,372,160 | 59,761 | 59,495 | 266 | 61.3 m (3.03 h) | 5.7 m (10.3 m) | 2.17 / 6.64 GiB |
| 2 (`set2`) | $(17,23)$ | 12,161,664 | 77,167 | 76,903 | 264 | 76.5 m (3.78 h) | 7.7 m (15.4 m) | 2.23 / 7.05 GiB |
| 3 (`set3`) | $(17,29)$ | 19,167,840 | 97,520 | 97,248 | 272 | 91.2 m (4.50 h) | 10.6 m (20.2 m) | 2.32 / 7.59 GiB |
| 5 (`set5`) | $(19,23)$ | 15,102,720 | 107,081 | 106,724 | 357 | 85.2 m (4.22 h) | 11.3 m (22.4 m) | 2.29 / 8.00 GiB |
| 6 (`set6`) | $(19,29)$ | 23,803,200 | 206,319 | 205,913 | 406 | 106.3 m (5.26 h) | 22.5 m (44.3 m) | 2.46 / 8.02 GiB |
| 8 (`set8`) | $(23,29)$ | 34,577,280 | 191,267 | 190,952 | 315 | ~10 h (legacy) | 24.4 m (45.8 m) | 2.03 / 7.56 GiB |
| **Total** | **6 families** | **113,184,864** | **739,115** | **737,235** | **1,880** | **7.01 h (5 fams)** | **1.37 h (6 fams)** | **≤ 2.46 / 8.02 GiB** |

Top-level assembly `A273568Complete.lean` verified in **16.31 s** (7.24 GiB peak RSS).

## Acknowledgements

Thank you to [@QSMX816](https://github.com/QSMX816) for helping formalise the proof of A273568 in Lean 4.

## License

Released under the [Apache License 2.0](LICENSE).
