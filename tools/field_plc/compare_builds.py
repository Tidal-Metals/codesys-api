"""Compare two PCs' outputs of build_compare_ide.py, and optionally their repo_manifest.py outputs (Python 3).

Usage:
    python -I tools/field_plc/compare_builds.py <buildDirA> <buildDirB>
    python -I tools/field_plc/compare_builds.py --manifests <manifestA.json> <manifestB.json>
"""
import json
import sys
from pathlib import Path


def load(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def diff_lists(title, a, b):
    sa, sb = set(a), set(b)
    if sa != sb:
        print("\n==", title)
        for x in sorted(sa - sb):
            print("  only A:", x)
        for x in sorted(sb - sa):
            print("  only B:", x)


def compare_builds(dir_a, dir_b):
    a, b = load(Path(dir_a) / "build.json"), load(Path(dir_b) / "build.json")
    print("A:", a.get("computer"), a.get("codesys"), "\nB:", b.get("computer"), b.get("codesys"))
    print("project sha256 equal:", a.get("projectSha256") == b.get("projectSha256"))
    for name in sorted(set(a.get("boot", {})) | set(b.get("boot", {}))):
        print("boot %s: A %s  B %s" % (name, a["boot"].get(name, {}).get("size"), b["boot"].get(name, {}).get("size")))
    diff_lists("build messages", a.get("messages", []), b.get("messages", []))
    diff_lists("devices", [json.dumps(d, sort_keys=True) for d in a.get("devices", [])],
               [json.dumps(d, sort_keys=True) for d in b.get("devices", [])])
    diff_lists("libraries", [json.dumps(l, sort_keys=True) for l in a.get("libraries", [])],
               [json.dumps(l, sort_keys=True) for l in b.get("libraries", [])])
    io_a, io_b = Path(dir_a) / "io", Path(dir_b) / "io"
    for name in sorted({p.name for p in io_a.glob("*.csv")} | {p.name for p in io_b.glob("*.csv")}):
        ta = (io_a / name).read_text(encoding="utf-8", errors="replace") if (io_a / name).exists() else None
        tb = (io_b / name).read_text(encoding="utf-8", errors="replace") if (io_b / name).exists() else None
        if ta != tb:
            print("\n== I/O mapping differs:", name)
            diff_lists(name, (ta or "").splitlines(), (tb or "").splitlines())


def compare_manifests(path_a, path_b):
    a, b = load(path_a)["files"], load(path_b)["files"]
    same_path = sorted(k for k in set(a) & set(b) if a[k][1] != b[k][1])
    print("files: A %d, B %d, only A %d, only B %d, same path different content %d"
          % (len(a), len(b), len(set(a) - set(b)), len(set(b) - set(a)), len(same_path)))
    for k in same_path:
        print("  DIFFERENT:", k, "A size", a[k][0], "B size", b[k][0])


if __name__ == "__main__":
    if len(sys.argv) == 4 and sys.argv[1] == "--manifests":
        compare_manifests(sys.argv[2], sys.argv[3])
    elif len(sys.argv) == 3:
        compare_builds(sys.argv[1], sys.argv[2])
    else:
        sys.exit(__doc__)
