#!/usr/bin/env python3
"""Builds the generated parts of Daisuke's Challenge. Run it after adding, removing or renaming a modifier, and after
editing tools/challenge_tab.json:

    python tools/build.py            rebuild (on Windows: py tools\\build.py)
    python tools/build.py --check    only check that everything is up to date: writes nothing, exit code 1 if not

What it builds:
  - data/daisukes/advancement/gui/: the Challenge Mode advancement tab. Its layout (the categories, and each
    modifier's icon and motto) is in tools/challenge_tab.json. Each modifier's name, color and description come from
    its register.mcfunction (map.<id> and desc.<id>), the same ones the menu shows. Everything in that folder is
    generated: hand edits get overwritten, and files that no longer belong are deleted.
  - data/daisukes/tags/function/register.json: kept in alphabetical order by modifier name (the menu lists them in
    this order). It only reorders: registering a modifier (adding its line) is still up to you.

Needs Python 3.8 or newer, and nothing else.
"""

# How the tab is laid out
# -----------------------
# Advancement JSON has no coordinates: Minecraft places them itself. Every advancement goes one column to the right
# of its parent, and siblings are stacked from top to bottom in an order Minecraft picks (it can change after a
# /reload). So the grid is built from chains:
#   root -> one header per category -> rows of up to row_length modifiers, where the first modifier of a row hangs
#   from the header and every other one from the modifier on its left
# Each row reads alphabetically from left to right; which row (or category) comes first is up to Minecraft.
#
# Minecraft only shows an unfinished advancement up to two steps past a finished one, so the end of a long row would
# stay hidden until somebody faced it. That's why each row ends in an invisible advancement (no display) granted on
# the first tick: an advancement with a finished descendant is always shown, so the whole row is there from the start.
# A header completes on its own (tick trigger with a player check) once the player has faced its whole category.

from __future__ import annotations

import argparse
import json
import re
import sys
import unicodedata
from pathlib import Path

PACK = Path(__file__).resolve().parent.parent
LAYOUT_FILE = PACK / "tools" / "challenge_tab.json"
REGISTER_TAG = PACK / "data" / "daisukes" / "tags" / "function" / "register.json"
MODIFIERS_DIR = PACK / "data" / "daisukes" / "function" / "modifiers"
GUI_DIR = PACK / "data" / "daisukes" / "advancement" / "gui"
GUI_NAMESPACE = "daisukes:gui/"

REGISTER_ENTRY = re.compile(r"^daisukes:modifiers/([a-z0-9_]+)/register$")
TEXT_LINE = re.compile(
    r"^\s*data\s+modify\s+storage\s+daisukes:texts\s+(map|desc)\.([a-z0-9_]+)\s+set\s+value\s+(.+?)\s*$")
ITEM_ID = re.compile(r"^([a-z0-9_.-]+:)?[a-z0-9_./-]+$")
SIMPLE_ID = re.compile(r"^[a-z0-9_]+$")


class BuildError(Exception):
    """A problem in the sources; the message says where and how to fix it."""


def rel(path: Path) -> str:
    """Path relative to the pack, for messages."""
    return path.relative_to(PACK).as_posix()


def gui_id(path: str) -> str:
    """Advancement id of a file of the tab: "modifiers/flooded.json" -> "daisukes:gui/modifiers/flooded"."""
    return GUI_NAMESPACE + path[: -len(".json")]


def plural(count: int, word: str, words: str = "") -> str:
    return f"{count} {word}" if count == 1 else f"{count} {words or word + 's'}"


# ---------------------------------------------------------------------------------------------------------------------
# Reading the sources
# ---------------------------------------------------------------------------------------------------------------------

def load_json(path: Path):
    """Reads a JSON file, refusing repeated keys (a modifier listed twice in a category, for example)."""
    def no_repeats(pairs):
        result = {}
        for key, value in pairs:
            if key in result:
                raise BuildError(f"{rel(path)}: \"{key}\" appears twice in the same object")
            result[key] = value
        return result

    try:
        with open(path, encoding="utf-8") as file:
            return json.load(file, object_pairs_hook=no_repeats)
    except FileNotFoundError:
        raise BuildError(f"{rel(path)} doesn't exist") from None
    except json.JSONDecodeError as error:
        raise BuildError(f"{rel(path)}, line {error.lineno}: not valid JSON ({error.msg})") from None


class SnbtReader:
    """Reads one SNBT value (compound, list, string, number or boolean) into its JSON equivalent. Enough for the text
    components in register.mcfunction, e.g. {text: "Flooded", color: "aqua", bold: true}."""

    UNQUOTED = re.compile(r"[0-9A-Za-z_.+-]+")
    NUMBER = re.compile(r"^([-+]?(?:\d+\.?\d*|\.\d+)(?:e[-+]?\d+)?)([bslfd]?)$", re.IGNORECASE)
    ESCAPES = {"\\": "\\", "'": "'", '"': '"', "b": "\b", "f": "\f", "n": "\n", "r": "\r", "s": " ", "t": "\t"}

    def __init__(self, text: str):
        self.text = text
        self.pos = 0

    def read(self):
        value = self.value()
        self.skip_spaces()
        if self.pos < len(self.text):
            raise ValueError(f"unexpected {self.text[self.pos:]!r}")
        return value

    def skip_spaces(self):
        while self.pos < len(self.text) and self.text[self.pos].isspace():
            self.pos += 1

    def peek(self) -> str:
        self.skip_spaces()
        if self.pos >= len(self.text):
            raise ValueError("the value ends too soon")
        return self.text[self.pos]

    def expect(self, char: str):
        if self.peek() != char:
            raise ValueError(f"expected {char!r} at {self.text[self.pos:]!r}")
        self.pos += 1

    def value(self):
        char = self.peek()
        if char == "{":
            return self.compound()
        if char == "[":
            return self.list()
        if char in "\"'":
            return self.quoted()
        return self.unquoted()

    def compound(self) -> dict:
        self.expect("{")
        result = {}
        if self.peek() == "}":
            self.pos += 1
            return result
        while True:
            key = self.quoted() if self.peek() in "\"'" else self.token()
            self.expect(":")
            result[key] = self.value()
            if self.peek() == ",":
                self.pos += 1
                continue
            self.expect("}")
            return result

    def list(self) -> list:
        self.expect("[")
        result = []
        if self.peek() == "]":
            self.pos += 1
            return result
        while True:
            result.append(self.value())
            if self.peek() == ",":
                self.pos += 1
                continue
            self.expect("]")
            return result

    def quoted(self) -> str:
        quote = self.peek()
        self.pos += 1
        chars = []
        while self.pos < len(self.text):
            char = self.text[self.pos]
            self.pos += 1
            if char == quote:
                return "".join(chars)
            if char != "\\":
                chars.append(char)
                continue
            if self.pos >= len(self.text):
                break
            code = self.text[self.pos]
            self.pos += 1
            if code in self.ESCAPES:
                chars.append(self.ESCAPES[code])
            elif code in "xuU":
                size = {"x": 2, "u": 4, "U": 8}[code]
                chars.append(chr(int(self.text[self.pos:self.pos + size], 16)))
                self.pos += size
            elif code == "N" and self.text.startswith("{", self.pos):
                end = self.text.index("}", self.pos)
                chars.append(unicodedata.lookup(self.text[self.pos + 1:end]))
                self.pos = end + 1
            else:
                raise ValueError(f"unknown escape \\{code}")
        raise ValueError("a string is never closed")

    def token(self) -> str:
        self.skip_spaces()
        match = self.UNQUOTED.match(self.text, self.pos)
        if not match:
            raise ValueError(f"unexpected {self.text[self.pos:]!r}")
        self.pos = match.end()
        return match.group()

    def unquoted(self):
        token = self.token()
        if token in ("true", "false"):
            return token == "true"
        number = self.NUMBER.match(token)
        if not number:
            return token
        digits, suffix = number.group(1), number.group(2).lower()
        if suffix in ("f", "d") or (not suffix and any(c in digits.lower() for c in ".e")):
            return float(digits)
        value = int(digits)
        # In text components the only byte fields are flags such as bold: 1b
        return bool(value) if suffix == "b" and value in (0, 1) else value


def read_texts(modifier: str):
    """A modifier's name (text component) and description, from the lines of its register.mcfunction that set
    daisukes:texts map.<id> and desc.<id>."""
    path = MODIFIERS_DIR / modifier / "register.mcfunction"
    found = {}
    for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        match = TEXT_LINE.match(line)
        if match and match.group(2) == modifier:
            try:
                found[match.group(1)] = SnbtReader(match.group(3)).read()
            except (ValueError, KeyError) as error:
                raise BuildError(f"{rel(path)}, line {number}: can't read the value ({error})") from None
    missing = [f"daisukes:texts {key}.{modifier}" for key in ("map", "desc") if key not in found]
    if missing:
        raise BuildError(f"{rel(path)} doesn't set {' or '.join(missing)}")
    return found["map"], found["desc"]


def plain_text(component) -> str:
    """The visible text of a text component, without formatting (to sort by name)."""
    if isinstance(component, str):
        return component
    if isinstance(component, list):
        return "".join(plain_text(part) for part in component)
    if isinstance(component, dict):
        return str(component.get("text", "")) + plain_text(component.get("extra", []))
    return str(component)


def check_keys(where: str, obj, required, optional=()):
    """Keys starting with // are comments and are ignored."""
    if not isinstance(obj, dict):
        raise BuildError(f"{where} must be a JSON object {{...}}")
    keys = {key for key in obj if not key.startswith("//")}
    missing = [key for key in required if key not in keys]
    unknown = sorted(keys - set(required) - set(optional))
    issues = [f"needs {', '.join(missing)}"] if missing else []
    if unknown:
        issues.append(f"unknown {', '.join(unknown)}")
    if issues:
        raise BuildError(f"{where}: {'; '.join(issues)} (expected: {', '.join([*required, *optional])})")


def check_text(where: str, value, component_ok: bool = False):
    if isinstance(value, str) or (component_ok and isinstance(value, (dict, list))):
        return value
    raise BuildError(f"{where} must be {'a text or a text component' if component_ok else 'a text'}")


def check_icon(where: str, value) -> dict:
    """An item id ("minecraft:anvil") or a full item object ({"id": ..., "components": {...}})."""
    icon = {"id": value} if isinstance(value, str) else value
    if not isinstance(icon, dict) or not isinstance(icon.get("id"), str) or not ITEM_ID.match(icon["id"]):
        raise BuildError(f"{where}: the icon must be an item id such as \"minecraft:anvil\"")
    return icon


def read_layout() -> dict:
    """tools/challenge_tab.json, checked."""
    layout = load_json(LAYOUT_FILE)
    name = rel(LAYOUT_FILE)
    check_keys(name, layout, ["row_length", "root", "category_note", "categories"])
    row_length = layout["row_length"]
    if not isinstance(row_length, int) or isinstance(row_length, bool) or row_length < 1:
        raise BuildError(f"{name}: row_length must be a whole number, 1 or more")
    root = layout["root"]
    check_keys(f"{name}, root", root, ["icon", "title", "description", "note"], ["background"])
    root["icon"] = check_icon(f"{name}, root", root["icon"])
    check_text(f"{name}, root title", root["title"], component_ok=True)
    for key in ("description", "note", "background"):
        if key in root:
            check_text(f"{name}, root {key}", root[key])
    check_text(f"{name}, category_note", layout["category_note"])

    categories = layout["categories"]
    if not isinstance(categories, list) or not categories:
        raise BuildError(f"{name}: categories must be a list with at least one category")
    seen = {}
    for index, category in enumerate(categories, 1):
        where = f"{name}, category {index}"
        check_keys(where, category, ["id", "title", "icon", "description", "modifiers"])
        if not isinstance(category["id"], str) or not SIMPLE_ID.match(category["id"]):
            raise BuildError(f"{where}: the id must use only a-z, 0-9 and _")
        where = f"{name}, category \"{category['id']}\""
        if category["id"] in seen:
            raise BuildError(f"{where} appears twice")
        seen[category["id"]] = True
        category["icon"] = check_icon(where, category["icon"])
        check_text(f"{where}, title", category["title"], component_ok=True)
        check_text(f"{where}, description", category["description"])
        modifiers = category["modifiers"]
        if not isinstance(modifiers, dict) or not modifiers:
            raise BuildError(f"{where}: modifiers must be an object with at least one modifier")
        for modifier, entry in modifiers.items():
            check_keys(f"{where}, \"{modifier}\"", entry, ["icon", "motto"])
            entry["icon"] = check_icon(f"{where}, \"{modifier}\"", entry["icon"])
            check_text(f"{where}, \"{modifier}\", motto", entry["motto"])
    return layout


def registered_modifiers(register: dict) -> list:
    """Modifier ids in register.json, in its order."""
    check_keys(rel(REGISTER_TAG), register, ["values"], ["replace"])
    ids = []
    for value in register["values"]:
        entry = value.get("id") if isinstance(value, dict) else value
        match = REGISTER_ENTRY.match(entry) if isinstance(entry, str) else None
        if not match:
            raise BuildError(f"{rel(REGISTER_TAG)}: unexpected entry {json.dumps(value)} "
                             "(expected \"daisukes:modifiers/<id>/register\")")
        ids.append(match.group(1))
    return ids


# ---------------------------------------------------------------------------------------------------------------------
# Building
# ---------------------------------------------------------------------------------------------------------------------

def split_rows(items: list, row_length: int) -> list:
    """Splits into as few rows as row_length allows, as even as possible (8 with rows of 6: 4 + 4, not 6 + 2)."""
    count = -(-len(items) // row_length)
    size, extra = divmod(len(items), count)
    rows, start = [], 0
    for index in range(count):
        end = start + size + (1 if index < extra else 0)
        rows.append(items[start:end])
        start = end
    return rows


def lines(first: str, second) -> list:
    """Advancement description: a white line, and a gray line under it."""
    if isinstance(second, str):
        return [{"text": first, "color": "white"}, {"text": "\n" + second, "color": "gray"}]
    return [{"text": first, "color": "white"}, {"text": "\n", "color": "gray", "extra": [second]}]


def build_tab(layout: dict, texts: dict) -> dict:
    """Every file of the tab: {path inside the gui folder: JSON}."""
    files = {}
    categories = layout["categories"]
    total = sum(len(category["modifiers"]) for category in categories)
    root = layout["root"]

    def counts(text: str, modifiers: int) -> str:
        return (text.replace("{modifiers}", plural(modifiers, "modifier"))
                .replace("{categories}", str(len(categories))))

    root_display = {
        "icon": root["icon"],
        "title": root["title"],
        "description": lines(counts(root["description"], total), counts(root["note"], total)),
    }
    if "background" in root:
        root_display["background"] = root["background"]
    root_display.update(show_toast=False, announce_to_chat=False)
    files["root.json"] = {"display": root_display, "criteria": {"auto": {"trigger": "minecraft:tick"}}}

    for category in categories:
        cat = category["id"]
        modifiers = sorted(category["modifiers"], key=lambda m: (plain_text(texts[m][0]).casefold(), m))
        header = f"category/{cat}.json"
        files[header] = {
            "parent": gui_id("root.json"),
            "display": {
                "icon": category["icon"],
                "title": category["title"],
                "description": lines(counts(category["description"], len(modifiers)),
                                     counts(layout["category_note"], len(modifiers))),
                "frame": "goal",
                "hidden": False,
                "show_toast": False,
                "announce_to_chat": False,
            },
            # Completes once the player has faced every modifier of the category (revoked again by New game)
            "criteria": {
                "faced_all": {
                    "trigger": "minecraft:tick",
                    "conditions": {
                        "player": [{
                            "condition": "minecraft:entity_properties",
                            "entity": "this",
                            "predicate": {
                                "type_specific": {
                                    "type": "minecraft:player",
                                    "advancements": {gui_id(f"modifiers/{m}.json"): True for m in modifiers},
                                },
                            },
                        }],
                    },
                },
            },
        }

        for number, row in enumerate(split_rows(modifiers, layout["row_length"]), 1):
            parent = gui_id(header)
            for modifier in row:
                name, description = texts[modifier]
                entry = category["modifiers"][modifier]
                path = f"modifiers/{modifier}.json"
                files[path] = {
                    "parent": parent,
                    "display": {
                        "icon": entry["icon"],
                        "title": name,
                        "description": lines(entry["motto"], description),
                        "frame": "task",
                        "hidden": False,
                        "show_toast": False,
                        "announce_to_chat": False,
                    },
                    # Granted by engine/activate when the modifier comes up
                    "criteria": {"never": {"trigger": "minecraft:impossible"}},
                }
                parent = gui_id(path)
            # Invisible end of the row: granted on the first tick, it keeps the whole row on screen
            files[f"rows/{cat}_{number}.json"] = {"parent": parent, "criteria": {"auto": {"trigger": "minecraft:tick"}}}
    return files


def moved_entries(old: list, new: list) -> list:
    """The entries that changed place when going from old to new order (the rest keep their relative order)."""
    position = {entry: index for index, entry in enumerate(old)}
    sequence = [position[entry] for entry in new]
    # Longest increasing subsequence: the biggest group that didn't move
    best = [1] * len(sequence)
    previous = [-1] * len(sequence)
    for i in range(len(sequence)):
        for j in range(i):
            if sequence[j] < sequence[i] and best[j] + 1 > best[i]:
                best[i], previous[i] = best[j] + 1, j
    still = set()
    i = max(range(len(sequence)), key=best.__getitem__, default=-1)
    while i >= 0:
        still.add(sequence[i])
        i = previous[i]
    return [entry for entry in new if position[entry] not in still]


def render(obj) -> str:
    """Same style as the rest of the pack: 2 spaces, a final newline."""
    return json.dumps(obj, indent=2, ensure_ascii=False) + "\n"


def read_existing(path: Path):
    try:
        return path.read_text(encoding="utf-8").replace("\r\n", "\n")
    except FileNotFoundError:
        return None


def write(path: Path, content: str):
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as file:
        file.write(content)


# ---------------------------------------------------------------------------------------------------------------------
# Checking and writing
# ---------------------------------------------------------------------------------------------------------------------

def check_sources(layout: dict, registered: list):
    """Reads every registered modifier's name and description, and checks that each one is in exactly one category.
    Returns (texts, problems, warnings); texts is {id: (name, description)}."""
    problems, warnings, texts = [], [], {}
    for modifier in sorted({m for m in registered if registered.count(m) > 1}):
        problems.append(f"{rel(REGISTER_TAG)} registers {modifier} more than once")

    for modifier in dict.fromkeys(registered):
        if not (MODIFIERS_DIR / modifier / "register.mcfunction").is_file():
            problems.append(f"{rel(REGISTER_TAG)} registers {modifier}, but "
                            f"{rel(MODIFIERS_DIR / modifier / 'register.mcfunction')} doesn't exist")
            continue
        try:
            texts[modifier] = read_texts(modifier)
        except BuildError as error:
            problems.append(str(error))

    placed = {}
    for category in layout["categories"]:
        for modifier in category["modifiers"]:
            if modifier in placed:
                problems.append(f"{rel(LAYOUT_FILE)}: {modifier} is in two categories, "
                                f"\"{placed[modifier]}\" and \"{category['id']}\" (it can only be in one)")
            placed.setdefault(modifier, category["id"])

    for modifier in placed:
        if modifier in registered:
            continue
        if (MODIFIERS_DIR / modifier / "register.mcfunction").is_file():
            problems.append(f"{modifier} is in {rel(LAYOUT_FILE)} but isn't registered: add "
                            f"\"daisukes:modifiers/{modifier}/register\" to {rel(REGISTER_TAG)}")
        else:
            problems.append(f"{rel(LAYOUT_FILE)}: there's no modifier called {modifier} "
                            f"({rel(MODIFIERS_DIR / modifier)}/register.mcfunction doesn't exist)")
    for modifier in dict.fromkeys(registered):
        if modifier not in placed and modifier in texts:
            problems.append(f"{modifier} ({plain_text(texts[modifier][0])}) isn't in the tab: add it to a category in "
                            f"{rel(LAYOUT_FILE)}, e.g. \"{modifier}\": "
                            "{\"icon\": \"minecraft:...\", \"motto\": \"...\"}")

    for folder in sorted(MODIFIERS_DIR.iterdir()):
        if (folder / "register.mcfunction").is_file() and folder.name not in registered and folder.name not in placed:
            warnings.append(f"{rel(folder)} isn't registered in {rel(REGISTER_TAG)}, so it's not in the game "
                            "(nor in the tab)")
    return texts, problems, warnings


def print_summary(layout: dict):
    categories = layout["categories"]
    total = sum(len(category["modifiers"]) for category in categories)
    rows = {c["id"]: [len(row) for row in split_rows(list(c["modifiers"]), layout["row_length"])] for c in categories}
    print(f"Challenge Mode tab: {plural(total, 'modifier')} in {plural(len(categories), 'category', 'categories')}, "
          f"{plural(sum(len(sizes) for sizes in rows.values()), 'row')} of up to {layout['row_length']}")
    width = max(len(plain_text(c["title"])) for c in categories)
    for category in categories:
        print(f"  {plain_text(category['title']):<{width}}  {len(category['modifiers']):>3}  "
              f"({' + '.join(map(str, rows[category['id']]))})")


def main() -> int:
    parser = argparse.ArgumentParser(description="Builds the Challenge Mode advancement tab and sorts register.json.")
    parser.add_argument("--check", action="store_true", help="only check that everything is up to date; write nothing")
    check = parser.parse_args().check

    try:
        layout = read_layout()
        register = load_json(REGISTER_TAG)
        registered = registered_modifiers(register)
    except BuildError as error:
        print(f"error: {error}", file=sys.stderr)
        return 1

    texts, problems, warnings = check_sources(layout, registered)
    for warning in warnings:
        print(f"warning: {warning}", file=sys.stderr)
    if problems:
        for problem in problems:
            print(f"error: {problem}", file=sys.stderr)
        print("Nothing was written.", file=sys.stderr)
        return 1

    # register.json in alphabetical order by name
    def name_key(entry):
        modifier = REGISTER_ENTRY.match(entry.get("id") if isinstance(entry, dict) else entry).group(1)
        return plain_text(texts[modifier][0]).casefold(), modifier

    sorted_register = dict(register, values=sorted(register["values"], key=name_key))
    register_text = render(sorted_register)
    register_changed = read_existing(REGISTER_TAG) != register_text

    # The tab: what has to be written, and what no longer belongs
    wanted = {path: render(obj) for path, obj in build_tab(layout, texts).items()}
    existing = {path.relative_to(GUI_DIR).as_posix() for path in GUI_DIR.rglob("*.json")} if GUI_DIR.is_dir() else set()
    to_write = sorted(path for path, text in wanted.items() if read_existing(GUI_DIR / path) != text)
    to_remove = sorted(existing - set(wanted))

    if check:
        stale = ([rel(REGISTER_TAG)] if register_changed else []) + [rel(GUI_DIR / p) for p in to_write + to_remove]
        if stale:
            print("Out of date (run python tools/build.py):")
            for path in stale:
                print(f"  {path}")
            return 1
        print("Everything is up to date.")
        return 0

    if register_changed:
        write(REGISTER_TAG, register_text)
        old = [name_key(entry)[1] for entry in register["values"]]
        new = [name_key(entry)[1] for entry in sorted_register["values"]]
        moved = [plain_text(texts[m][0]) for m in moved_entries(old, new)]
        print(f"{rel(REGISTER_TAG)}: sorted by name" + (f" (moved {', '.join(moved)})" if moved else ""))

    for path in to_write:
        write(GUI_DIR / path, wanted[path])
    for path in to_remove:
        (GUI_DIR / path).unlink()
    for folder in sorted((p for p in GUI_DIR.rglob("*") if p.is_dir()), key=lambda p: len(p.parts), reverse=True):
        if not any(folder.iterdir()):
            folder.rmdir()

    print_summary(layout)
    if to_write or to_remove:
        print(f"{rel(GUI_DIR)}: {plural(len(to_write), 'file')} written, {len(to_remove)} removed")
    else:
        print(f"{rel(GUI_DIR)}: already up to date")
    return 0


if __name__ == "__main__":
    sys.exit(main())
