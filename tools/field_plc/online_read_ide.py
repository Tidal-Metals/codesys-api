# IronPython 2.7, run by run_headless.py. LOGS IN to a real PLC, samples variables, logs out.
#
# WARNING: login uses OnlineChangeOption.Keep, but on 2026-12-01 (ELEC, 10.2.40.10) a headless Keep login
# DOWNLOADED this project whenever the PLC ran a different build, replacing an engineer's download, resetting
# every value and leaving the application stopped. No dialog warns you in --noUI mode. Run this only when you
# know the PLC runs exactly the build of FIELD_PROJECT, and never while someone else works on the PLC.
# It refuses to log in unless FIELD_SAME_BUILD=1 says you checked.
#
# Environment: FIELD_PROJECT, FIELD_OUT (set by run_headless.py), FIELD_IP (PLC address, required),
#   FIELD_NAMES (text file, one expression per line: "POU1.fb.var", "Slave.byModbusError", "%IW12"),
#   FIELD_ROUNDS (samples, default 3), FIELD_GAP_S (seconds between samples, default 3),
#   FIELD_GATEWAY (local gateway name, default Gateway-1),
#   FIELD_START=1 also starts the application (the user's decision on a site PLC),
#   FIELD_LOGIN=replace: full download that deletes any other application on the PLC (bench PLC only).
# Writes FIELD_OUT/report.json after every step, so a run killed by a hidden dialog still shows how far it got.
import json
import os
import time
import scriptengine
from scriptengine import projects, OnlineChangeOption

OUT = os.environ["FIELD_OUT"]
report = {"steps": []}


def save():
    with open(os.path.join(OUT, "report.json"), "w") as f:
        f.write(json.dumps(report, indent=1))


def step(name):
    report["steps"].append(name)
    save()


def sample(on, names):
    vals = {"t": time.strftime("%H:%M:%S"), "appState": str(on.application_state), "opState": str(on.operation_state)}
    for n in names:
        try:
            vals[n] = str(on.read_value(n))
        except Exception as e:
            vals[n] = "ERR " + str(e)[:100]
    return vals


try:
    if os.environ.get("FIELD_SAME_BUILD") != "1":
        raise Exception("refusing to log in: set FIELD_SAME_BUILD=1 only after confirming the PLC runs this exact "
                        "build (a Keep login downloads otherwise; see docs/field-plc-projects.md)")
    names = [n.strip() for n in open(os.environ["FIELD_NAMES"]).read().splitlines() if n.strip()]
    proj = projects.open(os.environ["FIELD_PROJECT"], primary=True)
    dev = [d for d in proj.get_children(False) if getattr(d, "is_device", False)][0]
    gw_name = os.environ.get("FIELD_GATEWAY", "Gateway-1")
    gw = [g for g in scriptengine.online.gateways if str(g.name) == gw_name][0]
    dev.set_gateway_and_ip_address(gw, os.environ["FIELD_IP"], 11740)  # comm settings of the copy only
    step("bound")
    app = [o for o in proj.get_children(True) if hasattr(o, "create_boot_application") and hasattr(o, "build")][0]
    on = scriptengine.online.create_online_application(app)
    step("login")
    if os.environ.get("FIELD_LOGIN") == "replace":
        # Full download that also deletes other applications on the PLC (bench use: the PLC holds another
        # project's application, which a Keep login without delete_foreign_apps refuses with "Login failed").
        on.login(OnlineChangeOption.Never, True)
    else:
        on.login(OnlineChangeOption.Keep, False)
    report["atLogin"] = {"app": str(on.application_state), "op": str(on.operation_state)}
    step("logged_in")
    if os.environ.get("FIELD_START") == "1":
        on.start()
        time.sleep(1)
        report["afterStart"] = {"app": str(on.application_state), "op": str(on.operation_state)}
        step("started")
    report["rounds"] = []
    rounds = int(os.environ.get("FIELD_ROUNDS", "3"))
    for r in range(rounds):
        report["rounds"].append(sample(on, names))
        step("round%d" % r)
        if r < rounds - 1:
            time.sleep(float(os.environ.get("FIELD_GAP_S", "3")))
    on.logout()
    step("logged_out")
    proj.close()
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
save()
