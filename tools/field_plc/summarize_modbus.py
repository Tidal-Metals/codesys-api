"""Print serial Modbus config and channel mappings from a dump_project_ide.py output folder (Python 3).

Usage: python -I tools/field_plc/summarize_modbus.py <FIELD_OUT>
Parameter IDs are explained in docs/field-plc-projects.md ("Inspecting and changing Modbus configuration").
Channel fields: FC, read offset, read length, write offset, write length, trigger (5 cyclic, 6 rising edge),
cycle ms, error handling (true = values set to 0 on a comms error).
"""
import csv
import json
import sys
from pathlib import Path

SCALAR_IDS = {9200, 9202, 9203, 9204, 9206, 9001, 9002, 9005, 9100, 9101, 8000, 8001}


def is_channel_config(pid):
    return pid > 0xFFFFFF and (pid & 0x00FFFFFF) == 0x100000


def print_mappings(csv_path):
    with csv_path.open(encoding="utf-8-sig", errors="replace") as f:
        for line in csv.reader(f):
            if len(line) < 5 or not line[4].startswith("%"):
                continue
            if line[1].startswith("Bit") and not line[0]:
                continue
            print("   io %-8s %-22s %-24s -> %s" % (line[4], line[1], line[3], line[0] or "(unmapped)"))


def main():
    dump = Path(sys.argv[1])
    for row in json.loads((dump / "devices.json").read_text(encoding="utf-8")):
        is_serial = "Modbus_COM" in row["path"]
        if not is_serial and row["type"] != 1767:
            continue
        print("\n== %s  enabled=%s alwaysUpdate=%s" % (row["path"], row.get("enabled"), row.get("alwaysUpdate")))
        for p in row["params"]:
            if p["id"] in SCALAR_IDS and (is_serial or p["id"] in (8000, 8001)):
                print("   %d %s = %s" % (p["id"], p["name"], p.get("value")))
            elif is_channel_config(p["id"]):
                print("   ch %#x %s: %s" % (p["id"], p["name"], p.get("fields")))
        csv_path = dump / "io" / (row["name"] + ".csv")
        is_slave = is_serial and row["path"].count("/") >= 4
        if is_slave and csv_path.exists():
            print_mappings(csv_path)


if __name__ == "__main__":
    main()
