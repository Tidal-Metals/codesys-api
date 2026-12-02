"""Diff two dump_project_ide.py outputs: device identities, every host parameter (NetConfig IPs included), I/O CSVs
and sources. Use it as the check before a project file goes to a site: dump the last site file and the new one,
then every line printed here must be an intended change (empty output apart from the counts = identical).
Device versions are not compared (dump_project_ide.py records type/id only); build_compare_ide.py lists them.

Usage: python -I tools/field_plc/compare_dumps.py <dumpDirA> <dumpDirB>
"""
import json
import sys
from pathlib import Path

a_dir, b_dir = map(Path, sys.argv[1:3])
a = {d["path"]: d for d in json.loads((a_dir / "devices.json").read_text(encoding="utf-8"))}
b = {d["path"]: d for d in json.loads((b_dir / "devices.json").read_text(encoding="utf-8"))}
print("devices A %d B %d" % (len(a), len(b)))
for path in sorted(set(a) | set(b)):
    da, db = a.get(path), b.get(path)
    if da is None or db is None:
        print("only in one:", path)
        continue
    for key in ("id", "type", "enabled", "alwaysUpdate"):
        if da.get(key) != db.get(key):
            print(path, key, da.get(key), "->", db.get(key))
    pa = {p["id"]: p for p in da["params"]}
    pb = {p["id"]: p for p in db["params"]}
    for pid in sorted(set(pa) | set(pb)):
        x, y = pa.get(pid), pb.get(pid)
        if x is None or y is None:
            print(path, "param", pid, "only in", "B" if x is None else "A", (x or y)["name"],
                  (x or y).get("value"), (x or y).get("fields"))
        elif (x.get("value"), x.get("fields")) != (y.get("value"), y.get("fields")):
            print(path, "param", pid, x["name"], x.get("value"), x.get("fields"), "->", y.get("value"), y.get("fields"))
for csv in sorted({p.name for p in (a_dir / "io").glob("*.csv")} | {p.name for p in (b_dir / "io").glob("*.csv")}):
    ta = (a_dir / "io" / csv).read_text(encoding="utf-8", errors="replace") if (a_dir / "io" / csv).exists() else None
    tb = (b_dir / "io" / csv).read_text(encoding="utf-8", errors="replace") if (b_dir / "io" / csv).exists() else None
    if ta != tb:
        print("I/O CSV differs:", csv)
src_a = {p.name: p.read_text(encoding="utf-8") for p in (a_dir / "src").glob("*.st")}
src_b = {p.name: p.read_text(encoding="utf-8") for p in (b_dir / "src").glob("*.st")}
print("sources differ:", sorted(k for k in set(src_a) | set(src_b) if src_a.get(k) != src_b.get(k)))
