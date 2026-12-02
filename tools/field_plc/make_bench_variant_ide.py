# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# Makes a copy of a site project that can run on the HQ bench P2CDS-622 without touching the site:
#   - FIELD_BENCH_COMPORT (default 1): ComPort (9206) of the serial port device FIELD_BENCH_PORTDEV
#     (default Modbus_COM_TB); the bench unit's terminal block (COM2) can't receive, the RJ12 (COM1) can.
#   - FIELD_BENCH_SLAVES "THM1=1,THM2=2": SlaveAddress (9100) per Modbus server device.
#   - text replacements in every textual object, FIELD_BENCH_REPLACE "old=>new;old=>new"
#     (MQTT client IDs and broker URL, so the copy can never take over the site PLC's broker session).
#   - NetConfig device (P2CDS622_NetConfig): ET1/ET2/DNS set to DHCP. A site project's NetConfig carries the site's
#     static IPs and applies them on download: on 2026-12-02 the bench unit took ELEC's 10.2.40.10 and dropped off
#     the HQ LAN. HQ uses DHCP/reservations only.
#   - every module plugged under the local rack FIELD_BENCH_RACK (default P2_15B) is unplugged: the bench unit has
#     no modules, and the P2 CPU refuses Start (times out) while configured modules are missing. Disabling them
#     doesn't help and the rack itself can't be removed.
# Never send a bench copy to a site; it is derived from the site file and thrown away.
# Output: FIELD_OUT/<stem>_bench.project and FIELD_OUT/report.json.
import json
import os
import shutil
from scriptengine import projects

OUT = os.environ["FIELD_OUT"]
report = {"params": [], "replacements": []}


def set_param(device, param_id, value):
    for conn in device.connectors:
        for p in conn.host_parameters:
            if int(p.id) == param_id:
                before = unicode(p.value)
                p.value = value
                report["params"].append("%s %d: %s -> %s" % (device.get_name(), param_id, before, unicode(p.value)))
                return
    raise Exception("parameter %d not found on %s" % (param_id, device.get_name()))


try:
    stem = os.path.splitext(os.path.basename(os.environ["FIELD_PROJECT"]))[0]
    target = os.path.join(OUT, stem + "_bench.project")
    shutil.copyfile(os.environ["FIELD_PROJECT"], target)
    proj = projects.open(target, primary=True)
    devices = dict((o.get_name(), o) for o in proj.get_children(True) if getattr(o, "is_device", False))
    set_param(devices[os.environ.get("FIELD_BENCH_PORTDEV", "Modbus_COM_TB")], 9206,
              os.environ.get("FIELD_BENCH_COMPORT", "1"))
    for pair in [x for x in os.environ.get("FIELD_BENCH_SLAVES", "").split(",") if x]:
        name, address = pair.split("=")
        set_param(devices[name.strip()], 9100, address.strip())
    for name, dev in devices.items():
        if "NetConfig" in name:
            for pid in (1000, 1005, 1010):  # ET1 DHCP, ET2 DHCP, DNS from DHCP
                set_param(dev, pid, "TRUE")
    rack = devices.get(os.environ.get("FIELD_BENCH_RACK", "P2_15B"))
    report["unplugged"] = []
    if rack is not None:
        for mod in list(rack.get_children(False)):
            if getattr(mod, "is_device", False):
                report["unplugged"].append(mod.get_name())
                mod.unplug()
    rules = [r.split("=>") for r in os.environ.get("FIELD_BENCH_REPLACE", "").split(";") if "=>" in r]
    for obj in proj.get_children(True):
        for attr in ("textual_declaration", "textual_implementation"):
            try:
                if not getattr(obj, "has_" + attr):
                    continue
                textual = getattr(obj, attr)
                text = textual.text
            except Exception:
                continue
            new = text
            for old, repl in rules:
                if old in new:
                    new = new.replace(old, repl)
                    report["replacements"].append("%s.%s: %s -> %s" % (obj.get_name(), attr, old, repl))
            if new != text:
                textual.replace(new)
    proj.save()
    proj.close()
    report["out"] = target
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
