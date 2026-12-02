# IronPython 2.7, run by run_headless.py. Read-only: asks the local CODESYS gateway to find PLCs.
# FIELD_SCAN_IPS: ";"-separated IPs to resolve with find_address_by_ip; also runs a broadcast network scan.
# Writes FIELD_OUT/report.json with what the gateway sees (names, addresses, target ids/versions).
import json
import os
import scriptengine

OUT = os.environ["FIELD_OUT"]
report = {"byIp": {}, "scan": []}


def describe(t):
    row = {}
    for name in ("device_name", "type_name", "vendor_name", "device_id", "address", "block_driver_address",
                 "parent_address", "target_id", "target_type", "target_version", "is_double_address"):
        try:
            row[name] = unicode(getattr(t, name))
        except Exception:
            pass
    return row


try:
    gw = [g for g in scriptengine.online.gateways if str(g.name) == os.environ.get("FIELD_GATEWAY", "Gateway-1")][0]
    for ip in [x for x in os.environ.get("FIELD_SCAN_IPS", "").split(";") if x]:
        try:
            report["byIp"][ip] = describe(gw.find_address_by_ip(ip))
        except Exception as e:
            report["byIp"][ip] = {"error": repr(e)[:200]}
    try:
        gw.perform_network_scan()
        report["scan"] = [describe(t) for t in gw.get_cached_network_scan_result()]
    except Exception as e:
        report["scanError"] = repr(e)[:200]
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
with open(os.path.join(OUT, "report.json"), "w") as f:
    f.write(json.dumps(report, indent=1))
