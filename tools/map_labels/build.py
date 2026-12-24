"""Draws icons/map_icons/npcs.dmi from every MAP_LABEL("TOP - BOTTOM") in code/."""
import re
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
import dmi  # noqa: E402

OUTPUT = ROOT / "icons/map_icons/npcs.dmi"
LABEL = re.compile(r'^[ \t]+MAP_LABEL\("([^"]+)"\)', re.M)
SIZE = 32

HUMAN = "icons/mob/human.dmi"
GOBLINS = "icons/roguetown/mob/monster/goblins.dmi"
HOBGOBLINS = "icons/roguetown/mob/monster/hobgoblins.dmi"

# First word(s) of the label -> (dmi, icon state, tint). Anything else gets DEFAULT_BASE.
DEFAULT_BASE = (HUMAN, "human_basic", None)
BASES = {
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
    "BOGDES": (HUMAN, "human_basic", (150, 140, 80)),
    "HWYMAN": (HUMAN, "human_basic", (190, 120, 80)),
    "HWYBOSS": (HUMAN, "human_basic", (215, 70, 60)),
    "OUTLAW": (HUMAN, "human_basic", (200, 90, 130)),
    "RAIDER": (HUMAN, "human_basic", (100, 145, 205)),
    "REIVER": (HUMAN, "human_basic", (215, 185, 80)),
    "MILITIA": (HUMAN, "human_basic", (170, 175, 190)),
    "DKNIGHT": (HUMAN, "human_basic", (120, 60, 70)),
    "MADHUNT": (HUMAN, "human_basic", (190, 130, 210)),
    "PALADIN": (HUMAN, "human_basic", (235, 225, 170)),
}

TOP_COLOR = (255, 255, 255, 255)
BOTTOM_COLOR = (255, 200, 70, 255)
BOX_COLOR = (20, 20, 20, 215)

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
                    image.putpixel((x + dx, top + 1 + dy), color)
        x += len(rows[0]) + 1


def tinted(image, tint):
    gray = image.convert("L")
    channels = [gray.point(lambda value, c=channel: min(255, value * c // 200)) for channel in tint]
    return Image.merge("RGBA", (*channels, image.getchannel("A")))


def base_image(family, sheets):
    path, state_name, tint = BASES.get(family, DEFAULT_BASE)
    if path not in sheets:
        sheets[path] = dmi.Dmi.from_file(str(ROOT / path))
    state = next(state for state in sheets[path].states if state.name == state_name)
    image = state.frames[0].convert("RGBA")
    return tinted(image, tint) if tint else image.copy()


def main():
    labels = set()
    for path in (ROOT / "code").rglob("*.dm"):
        labels.update(LABEL.findall(path.read_text(encoding="utf-8", errors="replace")))

    sheets = {}
    output = dmi.Dmi(SIZE, SIZE)
    for label in sorted(labels):
        top, _, bottom = label.partition(" - ")
        image = base_image(top, sheets)
        try:
            draw_text(image, top, 0, TOP_COLOR)
            if bottom:
                draw_text(image, bottom, SIZE - 7, BOTTOM_COLOR)
        except (KeyError, ValueError) as error:
            sys.exit(f'Bad MAP_LABEL("{label}"): {error}')
        output.state(label).frame(image)

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    output.to_file(str(OUTPUT))
    print(f"{len(labels)} labels written to {OUTPUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
