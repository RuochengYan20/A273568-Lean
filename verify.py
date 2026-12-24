"""Run from the repository root with lake env python verify.py."""
import os
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parent
objects = root / ".lake" / "proof"
objects.mkdir(parents=True, exist_ok=True)
env = os.environ.copy()
env["LEAN_PATH"] = str(objects) + os.pathsep + env.get("LEAN_PATH", "")
sources = (root / "build-order.txt").read_text().splitlines()
for index, relative in enumerate(sources, 1):
    source = root / relative
    target = objects / (source.stem + ".olean")
    print(f"{index}/{len(sources)} {source.name}", flush=True)
    subprocess.run(["lean", "-j", "1", "-s", "65536", "-DElab.async=false",
                    "-o", str(target), source.name], cwd=source.parent, env=env, check=True)
    if "--quick" in sys.argv:
        break
