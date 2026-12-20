"""Verify the exact contents of the dependency directories."""
from hashlib import sha256
from pathlib import Path

root = Path(__file__).resolve().parents[1]
directories = ['VC98', 'Common', 'notices']
expected = {}
for line in (root / "files.sha256").read_text(encoding="ascii").splitlines():
    digest, name = line.split("  ", 1)
    expected[name] = digest

actual = {}
for directory in directories:
    for path in (root / directory).rglob("*"):
        if path.is_file():
            actual[path.relative_to(root).as_posix()] = sha256(path.read_bytes()).hexdigest()

if not expected or actual != expected:
    for name in sorted(actual.keys() | expected.keys()):
        if actual.get(name) != expected.get(name):
            print("Unexpected, missing or changed file:", name)
    raise SystemExit("Dependency verification failed")
print(f"Verified {len(actual)} dependency files.")
