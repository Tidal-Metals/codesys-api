# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# ELEC 2026-12-02 test of the "Modbus TCP driver" hypothesis: writes a copy of FIELD_PROJECT with the (disabled)
# Modbus TCP client device and every IoDrvModbusTCP library reference removed, nothing else changed.
# Output: FIELD_OUT/<project stem>_noTCP.project and FIELD_OUT/report.json (what was removed).
import json
import os
import shutil
from scriptengine import projects

OUT = os.environ["FIELD_OUT"]
report = {"removedDevices": [], "removedLibraries": []}
try:
    stem = os.path.splitext(os.path.basename(os.environ["FIELD_PROJECT"]))[0]
    target = os.path.join(OUT, stem + "_noTCP.project")
    shutil.copyfile(os.environ["FIELD_PROJECT"], target)
    proj = projects.open(target, primary=True)
    for obj in proj.get_children(True):
        if getattr(obj, "is_device", False) and str(obj.get_device_identification().id) == "0000 0003":
            report["removedDevices"].append(obj.get_name())
            obj.remove()
    for obj in proj.get_children(True):
        if not getattr(obj, "is_libman", False):
            continue
        for ref in list(obj.references):
            if "IoDrvModbusTCP" in unicode(ref.name):
                report["removedLibraries"].append(unicode(ref.name))
                obj.remove_library(ref.name)
    report["remainingTcpLibs"] = [unicode(r.name) for o in proj.get_children(True)
                                  if getattr(o, "is_libman", False) for r in o.references
                                  if "ModbusTCP" in unicode(r.name)]
    proj.save()
    proj.close()
    report["out"] = target
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
