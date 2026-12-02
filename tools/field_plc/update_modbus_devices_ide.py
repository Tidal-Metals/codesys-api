# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# Updates EVERY CODESYS Modbus device in a copy of FIELD_PROJECT to FIELD_MODBUS_VERSION (e.g. 4.6.0.0), so all
# Modbus drivers come from one add-on release. Device types of the CODESYS Modbus add-on: 88 TCP client,
# 89 TCP client/server, 90 serial client (master), 91 serial server (slave), 92 serial port, 94 serial device,
# 115 TCP server. The version must be installed in this PC's device repository.
# Output: FIELD_OUT/<stem>_modbus<ver>.project and FIELD_OUT/report.json (before/after per device).
# Verify afterwards: dump_project_ide.py before/after (all host parameters, I/O CSVs, sources identical).
import json
import os
import shutil
from scriptengine import projects

OUT = os.environ["FIELD_OUT"]
VERSION = os.environ["FIELD_MODBUS_VERSION"]
MODBUS_TYPES = (88, 89, 90, 91, 92, 94, 115)
report = {"updated": [], "errors": []}
try:
    stem = os.path.splitext(os.path.basename(os.environ["FIELD_PROJECT"]))[0]
    target = os.path.join(OUT, "%s_modbus%s.project" % (stem, VERSION.replace(".", "")))
    shutil.copyfile(os.environ["FIELD_PROJECT"], target)
    proj = projects.open(target, primary=True)
    for obj in proj.get_children(True):  # parents come before their children
        if not getattr(obj, "is_device", False):
            continue
        ident = obj.get_device_identification()
        if int(ident.type) not in MODBUS_TYPES or str(ident.version) == VERSION:
            continue
        before = "%d/%s/%s" % (int(ident.type), ident.id, ident.version)
        try:
            obj.update(int(ident.type), str(ident.id), VERSION)
            now = obj.get_device_identification()
            report["updated"].append("%s: %s -> %s" % (obj.get_name(), before, now.version))
        except Exception as e:
            report["errors"].append("%s (%s): %s" % (obj.get_name(), before, repr(e)[:120]))
    proj.save()
    proj.close()
    report["out"] = target
    report["success"] = not report["errors"]
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
