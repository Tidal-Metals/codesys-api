# IronPython 2.7, run by run_headless.py. OFFLINE: never connects to a PLC.
# Opens FIELD_PROJECT and writes to FIELD_OUT:
#   devices.json  every device with enabled flag, always-update setting and host parameters (struct fields by index)
#   io/<device>.csv  the I/O mapping export of every device (first column = mapped variable, empty = unmapped)
#   src/<pou>.st  declaration + implementation of every textual object
# Then summarize_modbus.py <FIELD_OUT> prints the serial ports, masters, slaves, channels and mappings.
import io
import json
import os
import shutil
from scriptengine import projects

PROJECT = os.environ["FIELD_PROJECT"]
OUT = os.environ["FIELD_OUT"]
report = {"steps": []}


def save_report():
    with open(os.path.join(OUT, "report.json"), "w") as f:
        f.write(json.dumps(report, indent=1))


def param_row(p):
    row = {"id": int(p.id), "name": str(p.name)}
    try:
        row["value"] = unicode(p.value)
    except Exception:
        pass
    fields = []
    for i in range(16):
        try:
            fields.append(unicode(p[i].value))
        except Exception:
            break
    if fields:
        row["fields"] = fields
    return row


def walk_devices(obj, path, rows):
    for child in obj.get_children(False):
        name = child.get_name()
        child_path = path + "/" + name
        if getattr(child, "is_device", False):
            ident = child.get_device_identification()
            row = {"path": child_path, "name": name, "type": int(ident.type), "id": str(ident.id)}
            try:
                row["enabled"] = bool(child.is_enabled())
                row["alwaysUpdate"] = str(child.driver_info.always_update_variables)
            except Exception:
                pass
            row["params"] = [param_row(p) for conn in child.connectors for p in conn.host_parameters]
            try:
                child.export_io_mappings_as_csv(os.path.join(OUT, "io", name + ".csv"))
            except Exception as e:
                row["ioExportError"] = str(e)
            rows.append(row)
        walk_devices(child, child_path, rows)


def dump_sources(proj):
    count = 0
    for obj in proj.get_children(True):
        decl = impl = None
        try:
            decl = obj.textual_declaration.text if obj.has_textual_declaration else None
            impl = obj.textual_implementation.text if obj.has_textual_implementation else None
        except Exception:
            pass
        if decl is None and impl is None:
            continue
        stem = obj.get_name()
        try:
            parent = obj.parent
            if parent is not None and not getattr(parent, "is_folder", False) and parent.has_textual_declaration:
                stem = parent.get_name() + "." + stem
        except Exception:
            pass
        with io.open(os.path.join(OUT, "src", stem.replace("/", "_") + ".st"), "w", encoding="utf-8") as f:
            f.write((decl or u"") + u"\n// ---- implementation ----\n" + (impl or u""))
        count += 1
    return count


try:
    for sub in ("src", "io"):
        if not os.path.isdir(os.path.join(OUT, sub)):
            os.makedirs(os.path.join(OUT, sub))
    # Work on a throwaway copy: the original stays untouched and may be open (locked) in another IDE.
    copy_path = os.path.join(OUT, "_dump_copy.project")
    shutil.copyfile(PROJECT, copy_path)
    proj = projects.open(copy_path, primary=True)
    report["steps"].append("opened copy")
    rows = []
    walk_devices(proj, "", rows)
    with io.open(os.path.join(OUT, "devices.json"), "w", encoding="utf-8") as f:
        f.write(unicode(json.dumps(rows, indent=1, ensure_ascii=False)))
    report["devices"] = len(rows)
    report["sources"] = dump_sources(proj)
    proj.close()
    report["success"] = True
except Exception as e:
    report["exception"] = repr(e)
save_report()
