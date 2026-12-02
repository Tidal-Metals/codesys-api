# IronPython 2.7, run by run_headless.py. Connects to a PLC's DEVICE (no application login, no download):
# reports whether the device connection works and what the device says about itself, to diagnose a failed login.
# Env: FIELD_PROJECT (any project with a matching device), FIELD_IP, FIELD_GATEWAY (default Gateway-1).
import json
import os
import shutil
import scriptengine
from scriptengine import projects

OUT = os.environ["FIELD_OUT"]
report = {}
try:
    copy_path = os.path.join(OUT, "_probe_copy.project")
    shutil.copyfile(os.environ["FIELD_PROJECT"], copy_path)
    proj = projects.open(copy_path, primary=True)
    dev = [d for d in proj.get_children(False) if getattr(d, "is_device", False)][0]
    ident = dev.get_device_identification()
    report["projectDevice"] = "%d/%s/%s" % (int(ident.type), ident.id, ident.version)
    gw = [g for g in scriptengine.online.gateways if str(g.name) == os.environ.get("FIELD_GATEWAY", "Gateway-1")][0]
    dev.set_gateway_and_ip_address(gw, os.environ["FIELD_IP"], 11740)
    od = scriptengine.online.create_online_device(dev)
    try:
        od.connect()
        report["connected"] = bool(od.connected)
    except Exception as e:
        report["connectError"] = repr(e)
    for name in ("device_name", "device_info", "target_id", "target_version", "node_name"):
        try:
            report[name] = unicode(getattr(od, name))
        except Exception as e:
            report[name] = "n/a"
    try:
        report["apps"] = [unicode(a) for a in od.get_applications()]
    except Exception as e:
        report["appsError"] = repr(e)[:200]
    try:
        od.disconnect()
    except Exception:
        pass
    proj.close()
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
