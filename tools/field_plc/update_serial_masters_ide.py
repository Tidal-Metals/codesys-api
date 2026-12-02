# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# ELEC 2026-12-02 fix: the serial Modbus masters were 3S devices (id "0000 0002", 4.3.0.0 -> 3S IoDrvModbus
# 4.3.0.0). Linked next to IoDrvModbusTCP 4.5.1.0 their channel data never reached the mapped variables.
# Writes a copy of FIELD_PROJECT with every serial master updated to FIELD_MASTER_VERSION (default 4.5.0.0),
# so all Modbus drivers come from one add-on release. Nothing else is changed.
# Output: FIELD_OUT/<stem>_serial<ver>.project and FIELD_OUT/report.json (before/after identities).
import json
import os
import shutil
from scriptengine import projects

OUT = os.environ["FIELD_OUT"]
VERSION = os.environ.get("FIELD_MASTER_VERSION", "4.5.0.0")
report = {"updated": []}
try:
    stem = os.path.splitext(os.path.basename(os.environ["FIELD_PROJECT"]))[0]
    target = os.path.join(OUT, "%s_serial%s.project" % (stem, VERSION.replace(".", "")))
    shutil.copyfile(os.environ["FIELD_PROJECT"], target)
    proj = projects.open(target, primary=True)
    for obj in proj.get_children(True):
        if not getattr(obj, "is_device", False):
            continue
        ident = obj.get_device_identification()
        parent = obj.parent
        is_serial_master = (str(ident.id) == "0000 0002" and parent is not None
                            and getattr(parent, "is_device", False)
                            and str(parent.get_device_identification().id) == "0000 0001"
                            and "COM" in parent.get_name())
        if is_serial_master and str(ident.version) != VERSION:
            before = "%d/%s/%s" % (int(ident.type), ident.id, ident.version)
            obj.update(int(ident.type), str(ident.id), VERSION)
            now = obj.get_device_identification()
            report["updated"].append({"device": obj.get_name(), "before": before,
                                      "after": "%d/%s/%s" % (int(now.type), now.id, now.version)})
    proj.save()
    proj.close()
    report["out"] = target
    report["success"] = bool(report["updated"])
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
