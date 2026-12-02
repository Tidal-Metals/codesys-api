# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# ELEC 2026-12-02: writes a copy of FIELD_PROJECT whose #IoDrvModbusTCP placeholder is pinned to FIELD_TCP_RES
# (e.g. "IoDrvModbusTCP, 4.5.0.0 (CODESYS)"), to reproduce a build that links a newer Modbus TCP driver.
# Output: FIELD_OUT/<stem>_<FIELD_SUFFIX>.project and FIELD_OUT/report.json.
import json
import os
import shutil
from scriptengine import projects

OUT = os.environ["FIELD_OUT"]
report = {}
try:
    resolution = os.environ["FIELD_TCP_RES"]
    stem = os.path.splitext(os.path.basename(os.environ["FIELD_PROJECT"]))[0]
    target = os.path.join(OUT, "%s_%s.project" % (stem, os.environ.get("FIELD_SUFFIX", "tcp")))
    shutil.copyfile(os.environ["FIELD_PROJECT"], target)
    proj = projects.open(target, primary=True)
    for obj in proj.get_children(True):
        if not getattr(obj, "is_libman", False):
            continue
        for ref in obj.references:
            if unicode(ref.name) == u"#IoDrvModbusTCP":
                report["before"] = unicode(ref.effective_resolution)
                ref.set_redirection(resolution)
                report["after"] = unicode(ref.effective_resolution)
    proj.save()
    proj.close()
    report["out"] = target
    report["success"] = "after" in report
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
