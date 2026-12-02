# IronPython 2.7, run by run_headless.py. Changes THIS PC's CODESYS repositories (no project, no PLC).
# FIELD_LIBS: ";"-separated .compiled-library(-v3) files to install into the system library repository.
# FIELD_DEVDESCS: ";"-separated .devdesc.xml files to import into the device repository.
# Writes FIELD_OUT/report.json. Undo with the CODESYS Library/Device Repository dialogs or uninstall_library.
import json
import os
from scriptengine import librarymanager, device_repository

OUT = os.environ["FIELD_OUT"]
report = {"libraries": [], "devices": []}
try:
    repo = librarymanager.repositories[0]  # the System repository (C:\ProgramData\CODESYS\Managed Libraries)
    report["libRepository"] = "%s %s" % (repo.name, repo.root_folder)
    for path in [p for p in os.environ.get("FIELD_LIBS", "").split(";") if p]:
        lib = librarymanager.install_library(path, repo, True)
        report["libraries"].append("%s -> %s" % (os.path.basename(path), lib))
    source = device_repository.sources[0]
    for path in [p for p in os.environ.get("FIELD_DEVDESCS", "").split(";") if p]:
        dev = device_repository.import_device(path, source)
        report["devices"].append("%s -> %s" % (os.path.basename(path), dev))
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
