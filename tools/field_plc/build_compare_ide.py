# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# Builds a copy of FIELD_PROJECT and records what THIS PC's CODESYS produced, so two PCs that build the same
# file differently can be compared (ELEC 2026-12-02: same file, same patch, one PC's download read THM values,
# the other's read 0). Writes to FIELD_OUT:
#   build.json   build messages, boot application sizes and SHA-256, device identities, library resolution
#   boot/        the boot application (.app, .crc)
#   io/<device>.csv  I/O mapping export of every device after the build
# Compare two PCs with: python -I tools/field_plc/compare_builds.py <dirA> <dirB>
import hashlib
import io
import json
import os
import shutil
import sys
from scriptengine import projects, system

OUT = os.environ["FIELD_OUT"]
report = {"steps": [], "computer": os.environ.get("COMPUTERNAME"), "codesys": sys.executable}


def save():
    with io.open(os.path.join(OUT, "build.json"), "w", encoding="utf-8") as f:
        f.write(unicode(json.dumps(report, indent=1, ensure_ascii=False, sort_keys=True)))


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        h.update(f.read())
    return h.hexdigest()


def walk_devices(obj, path, rows):
    for child in obj.get_children(False):
        child_path = path + "/" + child.get_name()
        if getattr(child, "is_device", False):
            ident = child.get_device_identification()
            rows.append({"path": child_path, "type": int(ident.type), "id": str(ident.id),
                         "version": str(ident.version)})
            try:
                child.export_io_mappings_as_csv(os.path.join(OUT, "io", child.get_name() + ".csv"))
            except Exception as e:
                rows[-1]["ioExportError"] = str(e)[:100]
        walk_devices(child, child_path, rows)


def libraries(proj):
    rows = []
    for obj in proj.get_children(True):
        if not getattr(obj, "is_libman", False):
            continue
        for ref in obj.references:
            row = {"name": unicode(ref.name)}
            try:
                if ref.is_placeholder:
                    row["effective"] = unicode(ref.effective_resolution)
                if ref.is_managed:
                    ml = ref.managed_library
                    row["resolved"] = "%s, %s (%s)" % (ml.title, ml.version, ml.company)
            except Exception as e:
                row["err"] = str(e)[:80]
            rows.append(row)
    return rows


try:
    for sub in ("io", "boot"):
        if not os.path.isdir(os.path.join(OUT, sub)):
            os.makedirs(os.path.join(OUT, sub))
    copy_path = os.path.join(OUT, "_build_copy.project")
    shutil.copyfile(os.environ["FIELD_PROJECT"], copy_path)
    report["projectSha256"] = sha256(os.environ["FIELD_PROJECT"])
    proj = projects.open(copy_path, primary=True)
    report["steps"].append("opened")
    app = [o for o in proj.get_children(True) if hasattr(o, "create_boot_application") and hasattr(o, "build")][0]
    app.rebuild()
    report["steps"].append("rebuilt")
    msgs = []
    for cat in system.get_message_categories():
        for m in system.get_message_objects(cat):
            msgs.append("%s | %s" % (str(m.severity), unicode(m.text)))
    report["messages"] = msgs
    boot = os.path.join(OUT, "boot", "Application")
    app.create_boot_application(boot)
    report["boot"] = {}
    for name in sorted(os.listdir(os.path.join(OUT, "boot"))):
        p = os.path.join(OUT, "boot", name)
        report["boot"][name] = {"size": os.path.getsize(p), "sha256": sha256(p)}
    report["steps"].append("boot app")
    devices = []
    walk_devices(proj, "", devices)
    report["devices"] = devices
    report["libraries"] = libraries(proj)
    proj.close()
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
save()
