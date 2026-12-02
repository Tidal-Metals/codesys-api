"""Run an IronPython script from this folder in a separate headless CODESYS (--noUI).

The IDE that the API drives (PERSISTENT_SESSION.py) is not touched. Settings pass through FIELD_* environment
variables, which the IDE script reads. See docs/field-plc-projects.md before using online_read_ide.py.

Usage:
    python -I tools/field_plc/run_headless.py dump_project_ide.py        (offline: devices, I/O CSVs, ST sources)
    python -I tools/field_plc/run_headless.py online_read_ide.py         (logs in: read the warning in that file)

Environment:
    FIELD_PROJECT  path of the .project copy (required)
    FIELD_OUT      output folder (default: tmp/field_plc next to the repo root)
    FIELD_TIMEOUT  seconds before the CODESYS process is killed (default 240)
    others: see the IDE script's header
"""
import os
import subprocess
import sys
from pathlib import Path

CODESYS = os.environ.get("FIELD_CODESYS", r"C:\Program Files\CODESYS 3.5.22.10\CODESYS\Common\CODESYS.exe")
PROFILE = os.environ.get("FIELD_PROFILE", "CODESYS V3.5 SP22 Patch 1")
HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    script = HERE / sys.argv[1]
    if not script.is_file():
        sys.exit("no such IDE script: %s" % script)
    if not os.environ.get("FIELD_PROJECT"):
        sys.exit("set FIELD_PROJECT to the .project copy")
    out = Path(os.environ.get("FIELD_OUT", REPO / "tmp" / "field_plc"))
    out.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, FIELD_OUT=str(out))
    startup = subprocess.STARTUPINFO()
    startup.dwFlags |= subprocess.STARTF_USESHOWWINDOW
    startup.wShowWindow = 0  # SW_HIDE
    # One string with quotes after "=": the list form quotes "--Profile=CODESYS V3.5 ..." and CODESYS exits 1.
    command = '"%s" --Profile="%s" --noUI --runscript="%s"' % (CODESYS, PROFILE, script)
    try:
        done = subprocess.run(command, env=env, startupinfo=startup,
                              timeout=int(os.environ.get("FIELD_TIMEOUT", "240")))
        print("CODESYS exit code", done.returncode)
    except subprocess.TimeoutExpired:
        print("TIMEOUT: CODESYS killed. A hidden dialog probably blocked it; check the report's last step.")
    report = out / "report.json"
    print(report.read_text() if report.exists() else "no report written")


if __name__ == "__main__":
    main()
