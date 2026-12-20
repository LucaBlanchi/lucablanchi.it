"""Run the four checks in a fresh directory using the current Python interpreter."""
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

if not __debug__ or os.environ.get("PYTHONOPTIMIZE"):
    raise SystemExit("Enable assertions and unset PYTHONOPTIMIZE")

root = Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as work:
    shutil.copyfile(root / "bases.json", Path(work) / "bases.json")
    for name in ("rotation", "disk", "certify", "central", "mesh"):
        subprocess.run([sys.executable, "-B", root / (name + ".py")],
                       cwd=work, check=True)
print("All checks passed.")
