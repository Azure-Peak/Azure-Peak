"""Draws npcs.dmi from every MAP_LABEL in code/. --check draws nothing and fails if an NPC has no label."""
import os
import sys
from pathlib import Path

from PIL import Image, ImageDraw

sys.path[:0] = [str(Path(__file__).resolve().parent), str(Path(__file__).resolve().parents[1])]
import dmi
from source import ROOT, Source, load_cache, save_cache, stamp

OUTPUT = ROOT / "icons/map_icons/npcs.dmi"
SIZE = 32

HUMAN = "icons/mob/human.dmi"
GOBLINS = "icons/roguetown/mob/monster/goblins.dmi"
HOBGOBLINS = "icons/roguetown/mob/monster/hobgoblins.dmi"
DEFAULT_HEAD = "icons/roguetown/clothing/onmob/head.dmi"

# faction: (dmi, icon state, tint)
DEFAULT_BODY = (HUMAN, "human_basic", None)
BODIES = {
    "SKEL": (HUMAN, "skeleton", None),
    "DWFSKEL": (HUMAN, "skeleton", (225, 170, 120)),
    "DEADITE": (HUMAN, "zombie", None),
    "GOB": (GOBLINS, "goblin", None),
    "CAVEGOB": (GOBLINS, "goblin_cave", None),
    "SEAGOB": (GOBLINS, "goblin_sea", None),
    "MOONGOB": (GOBLINS, "goblin_moon", None),
    "HELLGOB": (GOBLINS, "goblin_hell", None),
    "HOBGOB": (HOBGOBLINS, "hobgoblin", None),
    "ORC": (HUMAN, "human_basic", (110, 160, 80)),
    "DROW": (HUMAN, "human_basic", (125, 110, 165)),
    "ZARD": (HUMAN, "human_basic", (80, 170, 150)),
    "ZIZO": (HUMAN, "human_basic", (150, 150, 165)),
}

FACTION_COLORS = {
    "SKEL": (225, 220, 195),
    "DWFSKEL": (230, 175, 120),
    "DEADITE": (110, 200, 80),
    "GOB": (150, 200, 100),
    "CAVEGOB": (185, 175, 110),
    "SEAGOB": (100, 175, 235),
    "MOONGOB": (235, 205, 235),
    "HELLGOB": (245, 95, 70),
    "HOBGOB": (200, 150, 100),
    "ORC": (95, 215, 75),
    "DROW": (185, 140, 245),
    "ZARD": (80, 225, 190),
    "ZIZO": (215, 80, 215),
    "BOGDES": (200, 195, 75),
    "HWYMAN": (240, 150, 85),
    "HWYBOSS": (255, 85, 60),
    "OUTLAW": (235, 45, 45),
    "RAIDER": (160, 230, 245),
    "REIVER": (250, 210, 70),
    "MILITIA": (95, 155, 255),
    "DKNIGHT": (235, 85, 115),
    "MADHUNT": (215, 140, 245),
    "PALADIN": (250, 240, 165),
    "THESP": (205, 135, 60),
    "AAVNIC": (215, 200, 110),
    "BAOTHA": (240, 110, 200),
    "BLKOAK": (120, 190, 110),
    "DESERT": (240, 205, 120),
    "DESRTR": (200, 195, 75),
    "DWARF": (225, 150, 95),
    "ETRUSC": (120, 215, 150),
    "FORLORN": (190, 190, 215),
    "FREEBTR": (110, 180, 235),
    "FREI": (170, 205, 255),
    "GARR": (95, 155, 255),
    "GRENZ": (250, 225, 80),
    "GRONN": (160, 230, 245),
    "KAZEN": (255, 130, 130),
    "MATTH": (240, 180, 50),
    "NALEDI": (225, 185, 250),
    "ROUTIER": (205, 170, 130),
    "RUMA": (255, 130, 130),
    "WRETCH": (235, 45, 45),
}
DEFAULT_COLOR = ROLE_COLOR = (255, 255, 255)
MISSING_COLOR = (255, 70, 70)
BOX_COLOR = (20, 20, 20, 215)

# slot: (layer, sleeve layer), same as update_icons/clothing.dm
WORN_LAYERS = {
    "pants": ("PANTS_LAYER", "LEGSLEEVE_LAYER"),
    "shoes": ("SHOES_LAYER", "SHOESLEEVE_LAYER"),
    "shirt": ("SHIRT_LAYER", "SHIRTSLEEVE_LAYER"),
    "wrists": ("WRISTS_LAYER", "WRISTSLEEVE_LAYER"),
    "armor": ("ARMOR_LAYER", "ARMORSLEEVE_LAYER"),
    "belt": ("BELT_LAYER", None),
    "gloves": ("GLOVES_LAYER", "GLOVESLEEVE_LAYER"),
    "neck": ("NECK_LAYER", None),
    "cloak": ("CLOAK_LAYER", "CLOAK_LAYER"),
    "mask": ("MASK_LAYER", None),
    "head": ("HEAD_LAYER", None),
}
# slot: (body part, slots that hide its sleeves when they cover that part and have none), same as should_hide_sleeves_for_layer()
SLEEVE_HIDERS = {
    "gloves": ("ARMS", ("armor", "shirt", "wrists")),
    "armor": ("ARMS", ("armor", "shirt")),
    "wrists": ("ARMS", ("armor", "shirt")),
    "shirt": ("ARMS", ("armor",)),
    "shoes": ("LEGS", ("pants",)),
    "pants": ("LEGS", ("pants",)),
}
HAND_SIZE = 13
LABEL_TOP = 19
ROLE_TOP = 25
# human_basic has one next to its head
STRAY_PIXEL = (8, 4)

GLYPHS = {
    "A": "010 101 111 101 101", "B": "110 101 110 101 110", "C": "011 100 100 100 011",
    "D": "110 101 101 101 110", "E": "111 100 110 100 111", "F": "111 100 110 100 100",
    "G": "011 100 101 101 011", "H": "101 101 111 101 101", "I": "111 010 010 010 111",
    "J": "001 001 001 101 010", "K": "101 101 110 101 101", "L": "100 100 100 100 111",
    "M": "10001 11011 10101 10001 10001", "N": "1001 1101 1011 1001 1001",
    "O": "111 101 101 101 111", "P": "110 101 110 100 100", "Q": "010 101 101 111 011",
    "R": "110 101 110 101 101", "S": "011 100 010 001 110", "T": "111 010 010 010 010",
    "U": "101 101 101 101 111", "V": "101 101 101 101 010",
    "W": "10001 10001 10101 11011 10001", "X": "101 101 010 101 101",
    "Y": "101 101 010 010 010", "Z": "111 001 010 100 111",
    "0": "111 101 101 101 111", "1": "010 110 010 010 111", "2": "110 001 010 100 111",
    "3": "110 001 010 001 110", "4": "101 101 111 001 001", "5": "111 100 110 001 110",
    "6": "011 100 110 101 010", "7": "111 001 010 010 010", "8": "010 101 010 101 010",
    "9": "010 101 011 001 110", "+": "000 010 111 010 000", " ": "0 0 0 0 0",
}


def text_width(text):
    return sum(len(GLYPHS[char].split()[0]) + 1 for char in text) - 1


def draw_text(image, text, top, color):
    width = text_width(text)
    if width > SIZE:
        raise ValueError(f'"{text}" is {width}px wide, the limit is {SIZE}')
    x = (SIZE - width) // 2
    box = Image.new("RGBA", image.size)
    ImageDraw.Draw(box).rectangle((x - 1, top, x + width, top + 6), fill=BOX_COLOR)
    image.alpha_composite(box)
    for char in text:
        rows = GLYPHS[char].split()
        for dy, row in enumerate(rows):
            for dx, bit in enumerate(row):
                if bit == "1":
                    image.putpixel((x + dx, top + 1 + dy), (*color, 255))
        x += len(rows[0]) + 1


def tinted(image, tint):
    gray = image.convert("L")
    channels = [gray.point(lambda value, c=channel: min(255, value * c // 200)) for channel in tint]
    return Image.merge("RGBA", (*channels, image.getchannel("A")))


def multiplied(image, color):
    factors = [int(color[i:i + 2], 16) for i in (1, 3, 5)]
    channels = [band.point(lambda value, f=factor: value * f // 255) for band, factor in zip(image.split(), factors)]
    return Image.merge("RGBA", (*channels, image.getchannel("A")))


class Sprites:
    def __init__(self):
        self.sheets = {}
        self.stamps = {}

    def stamp(self, path):
        if path not in self.stamps:
            full_path = ROOT / path
            self.stamps[path] = stamp(full_path) if full_path.exists() else None
        return self.stamps[path]

    def get(self, path, state):
        if path not in self.sheets:
            self.sheets[path] = {}
            if self.stamp(path):
                for found in dmi.Dmi.from_file(str(ROOT / path)).states:
                    self.sheets[path].setdefault(found.name, found)
        found = self.sheets[path].get(state)
        return found.frames[0].convert("RGBA") if found else None


def warn(message, path=None, line=None, level="warning"):
    where = path or ""
    if os.environ.get("GITHUB_ACTIONS"):
        location = f"file={where},line={line}," if where else ""
        print(f"::{level} {location}title=NPC Map Labels::{message}")
    else:
        print(f"{where}:{line}: {level}: {message}" if where else f"{level}: {message}")


def sleeve_layers(source, outfit, slot, item, state, color):
    path = source.get(item, "sleeved")
    sleeve_layer = WORN_LAYERS[slot][1]
    if not path or not sleeve_layer:
        return []
    part, hiders = SLEEVE_HIDERS.get(slot, (None, ()))
    for hider in hiders:
        if (worn := outfit.get(hider)) and source.covers(worn, part) and not source.get(worn, "sleeved"):
            return []
    if slot == "cloak" and source.get(item, "alternate_worn_layer") == "UNDER_ARMOR_LAYER":
        sleeve_layer = "UNDER_ARMORSLEEVE_LAYER"
    layers = []
    for side in ("r", "l"):
        raised = slot == "cloak" and source.get(item, "inhand_mod") == "TRUE" and outfit.get(f"{side}_hand")
        layers.append((source.layer(sleeve_layer), [slot, path, f"{'x' if raised else ''}{side}_{state}", color, [0, 0]]))
    return layers


def make_recipe(source, label, typepaths):
    faction = label.partition(" - ")[0]
    path, state, tint = BODIES.get(faction, DEFAULT_BODY)
    layers = [(source.layer("BODYPARTS_LAYER"), ["body", path, state, tint and list(tint), [0, 0]])]
    hands = []
    outfit = next(filter(None, map(source.outfit, typepaths)), {})
    for slot in (*WORN_LAYERS, "r_hand", "l_hand"):
        for item in filter(None, (outfit.get(slot), outfit.get(f"{slot}_aesthetic"))):
            held = slot.endswith("_hand")
            icon = source.get(item, "icon" if held else "mob_overlay_icon")
            if not icon and slot == "head":
                icon = DEFAULT_HEAD
            state = source.get(item, "icon_state")
            color = source.get(item, "color")
            color = source.colors.get(color, color)
            if not state:
                continue
            color = color if color and color.startswith("#") and len(color) == 7 else None
            if held:
                if icon:
                    hands.append([slot, icon, state, color, [0, 0]])
                continue
            if icon:
                layer = source.get(item, "alternate_worn_layer") or WORN_LAYERS[slot][0]
                offset = [(int(source.get(item, f"worn_{axis}_dimension") or SIZE) - SIZE) // 2 for axis in "xy"]
                layers.append((source.layer(layer), [slot, icon, state, color, offset]))
            layers += sleeve_layers(source, outfit, slot, item, state, color)
    layers.sort(key=lambda entry: -entry[0])
    return [entry for _, entry in layers] + hands


def draw(label, recipe, sprites):
    image = Image.new("RGBA", (SIZE, SIZE))
    for slot, path, state, color, (left, bottom) in recipe:
        sprite = sprites.get(path, state) or sprites.get(path, f"{state}_dwarf")
        if not sprite:
            continue
        if state == "human_basic":
            sprite.putpixel(STRAY_PIXEL, (0, 0, 0, 0))
        if color:
            sprite = tinted(sprite, color) if slot == "body" else multiplied(sprite, color)
        if slot.endswith("_hand"):
            sprite = sprite.crop(sprite.getbbox())
            scale = HAND_SIZE / max(sprite.size)
            sprite = sprite.resize([max(1, round(side * scale)) for side in sprite.size], Image.NEAREST)
            position = (0 if slot == "r_hand" else SIZE - sprite.width, LABEL_TOP - sprite.height)
        else:
            top = sprite.height - SIZE - bottom
            sprite = sprite.crop((left, top, left + SIZE, top + SIZE))
            position = (0, 0)
        image.alpha_composite(sprite, position)

    faction, _, role = label.partition(" - ")
    draw_text(image, faction, LABEL_TOP if role else ROLE_TOP, FACTION_COLORS.get(faction, DEFAULT_COLOR))
    if role:
        draw_text(image, role, ROLE_TOP, ROLE_COLOR)
    return image


def draw_fallback(sprites):
    image = sprites.get(*DEFAULT_BODY[:2])
    image.putpixel(STRAY_PIXEL, (0, 0, 0, 0))
    draw_text(image, "MISSING", LABEL_TOP, MISSING_COLOR)
    draw_text(image, "LABEL", ROLE_TOP, MISSING_COLOR)
    return image


def find_labels(source, missing_level):
    labels = {}
    labelled = set()
    for name, (_, found) in source.files.items():
        for text, line in found.get("stray", []):
            warn(f"{text} is not inside a type", name, line)
        for label, typepath, line in found.get("labels", []):
            labels.setdefault(label, []).append((typepath, name, line))
            labelled.add(typepath)

    missing = []
    for name, (_, found) in source.files.items():
        for typepath, values in found.get("types", {}).items():
            if typepath.startswith("/mob/") and values.get("npc_archetype", "").startswith("/") \
                    and typepath not in labelled and "icon" not in values:
                warn(f'{typepath} has no map label. Please add MAP_LABEL("FACTION - ROLE") to the typepath.', name, values["line"], missing_level)
                missing.append(typepath)
    return labels, missing


def main():
    check = "--check" in sys.argv[1:]
    cache = {} if check else load_cache()
    source = Source(cache)
    sprites = Sprites()
    labels, missing = find_labels(source, "error" if check else "warning")

    current = {}
    if OUTPUT.exists():
        current = {state.name: state.frames[0].convert("RGBA") for state in dmi.Dmi.from_file(str(OUTPUT)).states}
    drawn = cache.get("drawn", {}) if OUTPUT.exists() and cache.get("output") == stamp(OUTPUT) else {}

    images = {"": draw_fallback(sprites)}
    signatures = {}
    for label, uses in sorted(labels.items()):
        recipe = make_recipe(source, label, [typepath for typepath, _, _ in uses])
        signature = [[*layer, sprites.stamp(layer[1])] for layer in recipe]
        if label in current and drawn.get(label) == signature:
            images[label] = current[label]
            signatures[label] = signature
            continue
        try:
            images[label] = draw(label, recipe, sprites)
            signatures[label] = signature
        except KeyError as error:
            warn(f'MAP_LABEL("{label}") was skipped: no character for {error}', *uses[0][1:])
        except ValueError as error:
            warn(f'MAP_LABEL("{label}") was skipped: {error}', *uses[0][1:])

    outdated = sorted(
        label for label in current.keys() | images.keys()
        if label not in current or label not in images or current[label].tobytes() != images[label].tobytes()
    )
    names = ", ".join(label or "the MISSING LABEL icon" for label in outdated)

    if check:
        if outdated:
            warn(f"npcs.dmi is out of date for {names}. Build the game and commit the updated file.")
        if missing:
            sys.exit(1)
        if not outdated:
            print(f"{len(labels)} map labels are up to date")
        return

    if outdated:
        output = dmi.Dmi(SIZE, SIZE)
        for label, image in images.items():
            output.state(label).frame(image)
        OUTPUT.parent.mkdir(parents=True, exist_ok=True)
        output.to_file(str(OUTPUT))
        print(f"Updated {OUTPUT.relative_to(ROOT).as_posix()}, commit it with your change: {names}")
    cache["drawn"] = signatures
    cache["output"] = stamp(OUTPUT)
    save_cache(cache)


if __name__ == "__main__":
    main()
