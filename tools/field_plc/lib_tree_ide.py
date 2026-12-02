# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# Dumps the fully resolved library tree of a copy of FIELD_PROJECT as THIS PC resolves it: every reference and
# dependency, with placeholder -> effective resolution and how it was resolved. Two PCs that build the same file
# differently can diff their outputs (ELEC 2026-12-02: which IoDrvModbusBase each Modbus driver really uses).
# Output: FIELD_OUT/lib_tree.txt and FIELD_OUT/report.json.
import io
import json
import os
import shutil
from scriptengine import projects

OUT = os.environ["FIELD_OUT"]
report = {}
lines = []


def describe(ref):
    text = unicode(ref.name)
    try:
        if ref.is_placeholder:
            text += u"  ->  %s   [%s]" % (ref.effective_resolution, ref.resolution_info)
    except Exception as e:
        text += u"  (err %s)" % str(e)[:60]
    return text


def walk(ref, depth, path):
    lines.append(u"  " * depth + describe(ref))
    key = unicode(ref.name)
    if key in path or depth > 12:
        return
    try:
        deps = ref.get_dependencies()
    except Exception as e:
        lines.append(u"  " * (depth + 1) + u"(no dependencies: %s)" % str(e)[:60])
        return
    for dep in deps:
        walk(dep, depth + 1, path | {key})


try:
    copy_path = os.path.join(OUT, "_libtree_copy.project")
    shutil.copyfile(os.environ["FIELD_PROJECT"], copy_path)
    proj = projects.open(copy_path, primary=True)
    for obj in proj.get_children(True):
        if getattr(obj, "is_libman", False):
            try:
                owner = obj.parent.get_name()
            except Exception:
                owner = u"(project)"
            lines.append(u"== library manager of %s" % owner)
            for ref in obj.references:
                walk(ref, 1, frozenset())
            try:
                lines.append(u"== recursive library list")
                lines.extend(u"  " + unicode(l) for l in obj.get_libraries(True))
            except Exception as e:
                lines.append(u"(get_libraries failed: %s)" % str(e)[:80])
    proj.close()
    with io.open(os.path.join(OUT, "lib_tree.txt"), "w", encoding="utf-8") as f:
        f.write(u"\n".join(lines))
    report["lines"] = len(lines)
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
