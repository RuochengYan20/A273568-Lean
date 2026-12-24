# A273568 in Lean 4

**[Browse all 3,576 files from the two large folders](https://github.com/RuochengYan20/A273568-Lean/tree/browse)** in groups of up to 400. Use this main branch for builds.

This repository preserves the supplied Lean project for [Sun’s four-square conjecture](https://oeis.org/A273568). The [final theorem](project/A273568Complete.lean) combines the six four-prime families 1, 2, 3, 5, 6 and 8.

The [archived build log](project/A273568Complete.log) reports only the standard axioms. Independent local verification was still in progress when this snapshot was prepared.

See the [original artifact guide](ARTIFACT_README.md) for the verification environment and project details. The toolchain and Lake configuration are in [environment](environment/).
## How to check the proof in Lean

Use the main branch. Install [Git](https://git-scm.com/downloads), Python 3.9 or newer and [Elan](https://lean-lang.org/install/), which manages Lean versions. Open a terminal in a short writable path. Run each command separately and stop if it fails.

```sh
git clone https://github.com/RuochengYan20/A273568-Lean.git
cd A273568-Lean
lean --version
lake exe cache get
lake env python verify.py --quick
```

Check that Lean reports 4.33.1. On Linux or macOS use python3 in place of python if needed. The quick check compiles just the first module. To check the full theorem run

```sh
lake env python verify.py
```

Allow many hours and keep the computer awake. This sequential script starts from the beginning each time. It reads [the module order](build-order.txt), uses both project and legacy_family8_sources, and writes compiled modules under .lake/proof. The generated certificates are already included. The historical scripts in project use machine-specific paths.

The last file is [A273568Complete.lean](project/A273568Complete.lean). Look for a successful exit and the following output from the axiom check.

```text
'Sun273568.a273568_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Compare the printed statement with the theorem above. The [original log](project/A273568Complete.log) is archived evidence from the supplied project. The portable script is a new build route and has not been tested end to end.
