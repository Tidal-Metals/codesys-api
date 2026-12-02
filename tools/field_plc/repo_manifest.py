"""Hash the CODESYS library and device repositories on this PC (Python 3, read-only).

Two PCs can report the same library or device *version* yet hold different files under it (for example after
installing several patches that share one repository). This writes {relative path: [size, sha256]} for every
file under the repositories, so compare_builds.py can list same-path files whose content differs.

Usage: python -I tools/field_plc/repo_manifest.py <out.json> [repository root ...]
Default roots: C:/ProgramData/CODESYS/Managed Libraries and C:/ProgramData/CODESYS/Devices
"""
import hashlib
import json
import os
import sys
from pathlib import Path

DEFAULT_ROOTS = [r"C:\ProgramData\CODESYS\Managed Libraries", r"C:\ProgramData\CODESYS\Devices"]


def file_hash(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    roots = sys.argv[2:] or DEFAULT_ROOTS
    manifest = {"computer": os.environ.get("COMPUTERNAME"), "files": {}}
    for root in map(Path, roots):
        for path in root.rglob("*"):
            if path.is_file():
                key = "%s/%s" % (root.name, path.relative_to(root).as_posix())
                manifest["files"][key] = [path.stat().st_size, file_hash(path)]
    Path(sys.argv[1]).write_text(json.dumps(manifest, indent=0, sort_keys=True), encoding="utf-8")
    print("%d files hashed -> %s" % (len(manifest["files"]), sys.argv[1]))


if __name__ == "__main__":
    main()
