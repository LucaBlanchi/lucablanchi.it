"""Rebuild the four integer checks in an isolated temporary directory."""
from pathlib import Path
import os
import shutil
import subprocess
import sys
import tempfile

if not __debug__ or os.environ.get("PYTHONOPTIMIZE"):
    raise SystemExit("Enable assertions and unset PYTHONOPTIMIZE")
os.environ["OPENBLAS_NUM_THREADS"] = "1"
root = Path(__file__).resolve().parent

def run(name, *args, inputs=(), output=None):
    if name.endswith(".py"):
        cmd = [sys.executable, root / name]
    else:
        exe = Path.cwd() / name
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3",
                        "-fsanitize=undefined", "-fno-sanitize-recover=all",
                        root / (name + ".cpp"), "-o", exe], check=True)
        cmd = [exe]
    result = subprocess.run([*cmd, *args], check=True, stdout=subprocess.PIPE,
                            input=b"".join(Path(x).read_bytes() for x in inputs))
    if output:
        Path(output).write_bytes(result.stdout)
    else:
        print(result.stdout.decode(), end="", flush=True)
    return result.stdout

with tempfile.TemporaryDirectory() as work:
    os.chdir(work)
    shutil.copyfile(root / "bases.json", "bases.json")
    run("rotation.py")
    run("disk", output="fail.txt")
    run("ranges", inputs=["fail.txt"], output="pairs")
    run("certify.py")
    run("central.py")
    run("central", inputs=["geom","table"])
    run("levels.py", "4", output="data")
    result = run("mesh", "4", "400", inputs=["data"])
    assert result.strip() == b"fails 0 min 2788206"
    os.chdir(root)
print("All checks passed.")
