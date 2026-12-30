import hashlib
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / "data/npc_map_icons.json"

ROOTS = ("/obj/item", "/datum/npc_", "/mob/")
SLOTS = (
    "head", "mask", "neck", "wrists", "gloves", "cloak", "armor", "shirt", "pants", "shoes", "belt",
    "l_hand", "r_hand", "head_aesthetic", "armor_aesthetic",
)
VARS = {
    *SLOTS, "icon", "icon_state", "mob_overlay_icon", "color",
    "npc_archetype", "variants", "loadouts", "weapons", "clear_slots",
    "alternate_worn_layer", "sleeved", "inhand_mod", "body_parts_covered",
    "worn_x_dimension", "worn_y_dimension",
}

TYPE = re.compile(r"^(/[\w/]+?)/?[ \t]*(?://.*)?$")
LABEL = re.compile(r'^[ \t]+MAP_LABEL\("([^"]+)"\)')
VAR = re.compile(r"^\t(?:var/(?:[\w/]+/)?)?(\w+)\s*=\s*(.*)$")
COLOR_DEFINE = re.compile(r'^#define\s+(\w+)\s+"(#[0-9a-fA-F]{6})"', re.M)
LAYER_DEFINE = re.compile(r"^#define\s+(\w+_LAYER)\s+\(?(\w+|[\d.]+)(?:([+-][\d.]+)\))?[ \t]*(?://.*)?$", re.M)
COVERAGE_DEFINE = re.compile(r"^#define\s+(COVERAGE_\w+)\s+\((.*?)\)", re.M)
BLOCK_COMMENT = re.compile(r"/\*.*?\*/", re.S)
WEIGHTED = re.compile(r"^([^()=]+?)\s*=\s*(\d+)$")


def stamp(path):
    info = path.stat()
    return [info.st_mtime_ns, info.st_size]


def tool_version():
    digest = hashlib.md5()
    for path in sorted(Path(__file__).parent.glob("*.py")):
        digest.update(path.read_bytes())
    return digest.hexdigest()


def load_cache():
    try:
        cache = json.loads(CACHE.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        cache = {}
    if cache.get("version") != tool_version():
        cache = {}
    return cache


def save_cache(cache):
    cache["version"] = tool_version()
    CACHE.parent.mkdir(exist_ok=True)
    CACHE.write_text(json.dumps(cache), encoding="utf-8")


def read_file(path):
    text = path.read_text(encoding="utf-8", errors="replace")
    result = {}
    if colors := dict(COLOR_DEFINE.findall(text)):
        result["colors"] = colors
    if layers := {name: [base, offset] for name, base, offset in LAYER_DEFINE.findall(text)}:
        result["layers"] = layers
    if coverage := dict(COVERAGE_DEFINE.findall(text)):
        result["coverage"] = coverage
    if not any(root in text for root in ROOTS):
        return result

    text = BLOCK_COMMENT.sub(lambda match: "\n" * match[0].count("\n"), text)
    types = {}
    labels = []
    stray = []
    typepath = None
    pending = None
    for number, line in enumerate(text.splitlines(), 1):
        code = line.split("//")[0].rstrip()
        if pending:
            types[typepath][pending] += code.strip()
            value = types[typepath][pending]
            if value.count("(") <= value.count(")"):
                pending = None
            continue
        if not code:
            continue
        if not line[0].isspace():
            match = TYPE.match(line)
            typepath = match[1] if match and match[1].startswith(ROOTS) else None
            if typepath:
                types.setdefault(typepath, {})["line"] = number
            continue
        if match := LABEL.match(line):
            if typepath:
                labels.append([match[1], typepath, number])
            else:
                stray.append([line.strip(), number])
            continue
        match = VAR.match(code)
        if typepath and match and match[1] in VARS:
            types[typepath][match[1]] = match[2]
            if match[2].count("(") > match[2].count(")"):
                pending = match[1]
    types = {typepath: found for typepath, found in types.items() if len(found) > 1}
    for key, value in (("types", types), ("labels", labels), ("stray", stray)):
        if value:
            result[key] = value
    return result


def parse(value):
    value = value.strip()
    if not value.startswith("list("):
        return value.strip("\"'")
    entries = []
    depth = 0
    current = ""
    for char in value[5:-1] + ",":
        depth += (char == "(") - (char == ")")
        if char != "," or depth:
            current += char
            continue
        if entry := current.strip():
            match = WEIGHTED.match(entry)
            entries.append((parse(match[1]), int(match[2])) if match else (parse(entry), 1))
        current = ""
    return entries


def typical(value):
    while isinstance(value, list):
        value = max(value, key=lambda entry: entry[1])[0] if value else None
    return value


class Source:
    def __init__(self, cache):
        old = cache.get("files", {})
        self.files = {}
        for path in sorted((ROOT / "code").rglob("*.dm"), key=lambda path: path.as_posix()):
            name = path.relative_to(ROOT).as_posix()
            current = stamp(path)
            known = old.get(name)
            self.files[name] = known if known and known[0] == current else [current, read_file(path)]
        cache["files"] = self.files

        self.vars = defaultdict(dict)
        self.colors = {}
        self.layers = {}
        self.coverage = {}
        for _, found in self.files.values():
            self.colors.update(found.get("colors", {}))
            self.layers.update(found.get("layers", {}))
            self.coverage.update(found.get("coverage", {}))
            for typepath, values in found.get("types", {}).items():
                self.vars[typepath].update(values)

    def get(self, typepath, name):
        while typepath:
            if name in self.vars.get(typepath, {}):
                value = self.vars[typepath][name]
                return None if value == "null" else parse(value)
            typepath = typepath.rpartition("/")[0]
        return None

    def layer(self, value):
        value = value.strip("()")
        if value in self.layers:
            base, offset = self.layers[value]
            return self.layer(base) + float(offset or 0)
        return float(value)

    def covers(self, typepath, part):
        flags = re.findall(r"\w+", self.get(typepath, "body_parts_covered") or "")
        return any(part in re.findall(r"\w+", self.coverage.get(flag, flag)) for flag in flags)

    def outfit(self, typepath):
        archetype = self.get(typepath, "npc_archetype")
        for _ in range(5):
            variants = archetype and self.get(archetype, "variants")
            if not variants:
                break
            archetype = typical(variants)
        worn = {}
        for entry, _ in (archetype and self.get(archetype, "loadouts")) or []:
            loadout = typical(entry)
            if not loadout or not loadout.startswith("/"):
                continue
            for slot, _ in self.get(loadout, "clear_slots") or []:
                worn.pop(slot, None)
            for slot in SLOTS:
                item = typical(self.get(loadout, slot))
                if item and item.startswith("/"):
                    worn[slot] = item
            weapons = self.get(loadout, "weapons")
            row = weapons[0][0] if weapons else None
            if isinstance(row, list) and row[0][0].startswith("/"):
                worn["r_hand"] = row[0][0]
                if len(row) > 1 and row[1][0].startswith("/") and (len(row) < 3 or int(row[2][0]) >= 50):
                    worn["l_hand"] = row[1][0]
        return worn
