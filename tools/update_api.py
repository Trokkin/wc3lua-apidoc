"""Build api/common*.lua, api/Blizzard*.lua and api/HiddenNatives*.lua.

Everything comes from the sources, in this order:

1. common.j / blizzard.j decide which declarations exist and in which order. Hidden
   natives are those that jassdoc lists besides them.
2. Descriptions come from the jassdoc submodule, the World Editor texts and the
   comments of the game scripts. No description is invented.
3. refine_docs.py shares text between a function and its wrappers.
4. src/override.lua holds every manual correction and has the last word.

    python tools/update_api.py
"""

from __future__ import annotations

import argparse
import functools
import json
import re
import sys
import textwrap
from collections import defaultdict
from pathlib import Path

import collect_function_data as collector
import jass_to_lua
import refine_docs

ROOT = Path(__file__).resolve().parent.parent
FILES = {
    # lua file: (game script, jassdoc file)
    "common.1.33.v3.lua": ("common.j", "common.j"),
    "Blizzard.1.33.v3.lua": ("blizzard.j", "Blizzard.j"),
    "HiddenNatives.1.33.v3.lua": (None, None),  # see hidden_sources
}
# The rest of common.ai only works in AI scripts.
AI_NATIVES = ["UnitAlive", "GetUnitGoldCost", "GetUnitWoodCost", "GetUnitBuildTime", "GetPlayerUnitTypeCount"]
LUA_HELPERS = ["FourCC", "__jarray"]
WIDTH = 100  # of a comment line, including `--- `

BLZ_TWINS = {"UnitHasAnyItemEquiped": "BlzUnitHasAnyItemEquipped"}  # typo fixed in-game
PRIMITIVES = {
    "integer": "integer", "real": "number", "boolean": "boolean",
    "string": "string", "code": "function",
}
RAWCODE_TYPES = {
    "unitcode", "itemcode", "abilcode", "buffcode", "destructablecode",
    "techcode", "doodadcode", "heroskillcode",
}

report: dict[str, list] = defaultdict(list)


def norm(text: str) -> str:
    return re.sub(r"\s+", " ", text).strip().rstrip(".").strip()


# ---------------------------------------------------------------- JASS input

GLOBAL = re.compile(
    r"^\s*(?:constant\s+)?(\w+)\s+(array\s+)?(\w+)\s*(?:=\s*(.*?))?\s*$"
)
TYPE = re.compile(r"^type\s+(\w+)\s+extends\s+(\w+)")


def parse_globals(text: str) -> list[dict]:
    """Constants and variables in order, with blank/comment lines before each."""
    result, gap, inside, in_block = [], [], False, False
    for raw in text.splitlines():
        line = raw.strip()
        if in_block or line.startswith("/*"):
            in_block = "*/" not in line
        elif line == "globals":
            inside, gap = True, []
        elif line == "endglobals":
            inside = False
        elif not inside:
            continue
        elif not line or line.startswith("//"):
            gap.append(line)
        else:
            code, comment = jass_to_lua.split_comment(line)
            match = GLOBAL.match(code)
            if not match:
                raise ValueError(f"unparsed global: {raw!r}")
            type_, array, name, value = match.groups()
            result.append({"name": name, "type": type_, "array": bool(array),
                           "value": value, "gap": gap, "comment": comment})
            gap = []
    return result


def parse_docs(text: str) -> dict[str, str]:
    """jassdoc `/** */` block for every type, global, native and function."""
    docs, pending, block = {}, None, None
    for line in text.splitlines():
        if block is not None:
            if "*/" in line:
                pending, block = "\n".join(block).strip(), None
            else:
                block.append(line)
            continue
        if line.lstrip().startswith("/**"):
            rest = line.lstrip()[3:]
            if "*/" in rest:
                pending = rest.split("*/")[0].strip()
            else:
                block = [rest]
            continue
        match = (
            re.match(r"^\s*(?:constant\s+)?(?:native|function)\s+(\w+)\s+takes", line)
            or re.match(r"^type\s+(\w+)\s+extends", line)
            or re.match(r"^\s*(?:constant\s+)?(?!return|set|call|local)\w+\s+(?:array\s+)?(\w+)\s*(?:=.*|//.*)?$", line)
        )
        if match:
            if pending:
                docs.setdefault(match[1], pending)
            pending = None
    return docs


# ------------------------------------------------------------- jassdoc -> Lua

# Inline code, [text](link) and <link>: never split over two lines.
UNBREAKABLE = re.compile(r"(?<!`)(`+)(?!`)(?:.+?)(?<!`)\1(?!`)|!?\[[^\[\]]*\]\([^()]*(?:\([^()]*\)[^()]*)*\)|<https?:[^>]*>")


def wrap_block(text: str, first: str = "--- ", rest: str = "--- ") -> list[str]:
    """Wrap at WIDTH; if the last line is left under half full, make it a block."""
    return list(wrapped_block(text, first, rest))


@functools.lru_cache(maxsize=None)  # shared texts are wrapped many times
def wrapped_block(text: str, first: str, rest: str) -> tuple[str, ...]:
    text = UNBREAKABLE.sub(lambda m: m[0].replace(" ", "\0"), text)

    def wrap(width: int) -> list[str]:
        return textwrap.wrap(text, width, initial_indent=first, subsequent_indent=rest,
                             break_long_words=False, break_on_hyphens=False)

    def stub(lines: list[str]) -> bool:
        return len(lines) > 1 and len(lines[-1]) - len(rest) < (WIDTH - len(rest)) / 2

    lines = wrap(WIDTH)
    if stub(lines):
        # The narrowest block with as many lines has the fullest last line.
        for width in range(WIDTH - 1, len(rest) + 1, -1):
            narrower = wrap(width)
            if len(narrower) > len(lines):
                break
            lines = narrower
    return tuple(line.replace("\0", " ") for line in lines)


def wrap_lists(text: str) -> str:
    """Wrap list items longer than WIDTH, indenting their continuation lines."""
    output, item, fence = [], None, False

    def flush():
        nonlocal item
        if item:
            source, marker, body = item
            hanging = "--- " + " " * (len(marker) - 4)
            output.extend(source if max(map(len, source)) <= WIDTH
                          else wrap_block(" ".join(body), marker, hanging))
        item = None

    for line in text.split("\n"):
        if line.startswith("--- ```") or line.lstrip("- ").startswith("```"):
            fence = not fence
        match = None if fence else re.match(r"(--- *(?:[-*+]|\d+\.) +)(\S.*)$", line)
        if match:
            flush()
            item = ([line], match[1], [match[2]])
        elif item and not fence and re.match(r"---  +[^\s|`]", line):
            item[0].append(line)
            item[2].append(line[3:].strip())
        else:
            flush()
            output.append(line)
    flush()
    return "\n".join(output)


def prose(text: str) -> list[str]:
    """Markdown text -> `---` lines, keeping code fences, lists and tables."""
    paragraphs, current, fence = [], [], None
    for line in text.splitlines():
        mark = re.match(r"^\s*(`{3,})(.*)$", line)
        if fence is not None:
            if mark and not mark[2].strip():
                paragraphs.append(fence + ["```"])
                fence = None
            else:
                fence.append(line.rstrip())
        elif mark:
            if current:
                paragraphs.append(current)
                current = []
            fence = ["```" + mark[2].strip().strip("{}").lstrip(".")]
        elif not line.strip():
            if current:
                paragraphs.append(current)
                current = []
        else:
            current.append(line.rstrip())
    if current:
        paragraphs.append(current)

    output = []
    for paragraph in paragraphs:
        if output:
            output.append("---")
        verbatim = paragraph[0].startswith("```") or any(
            re.match(r"\s*([-*+]\s|\||\d+\.\s)", line) for line in paragraph)
        if verbatim:
            output += [f"--- {line}".rstrip() for line in paragraph]
            continue
        joined = " ".join(line.strip() for line in paragraph)
        if joined.rstrip("*")[-1:] not in (".", ":", "!", "?"):
            joined += "."
        output += wrap_block(joined)
    return output


def parse_jassdoc(doc: str) -> dict:
    result = {"text": "", "params": {}, "bug": [], "note": [], "patch": [], "event": []}
    current = ("text", None)
    chunks = [(current, [])]
    in_fence = False
    for line in (doc or "").splitlines():
        if re.match(r"^\s*`{3,}", line):
            in_fence = not in_fence
        match = None if in_fence else re.match(r"^\s*@(\w+)\s?(.*)$", line)
        if match:
            tag, rest = match.groups()
            if tag == "param":
                name, _, rest = rest.strip().partition(" ")
                current = ("param", name)
            else:
                current = (tag, None)
            chunks.append((current, [rest]))
        else:
            chunks[-1][1].append(line)
    for (tag, name), lines in chunks:
        text = "\n".join(lines).strip()
        if not text:
            continue
        if tag == "text":
            result["text"] = text
        elif tag == "param":
            result["params"][name] = re.sub(r"\s+", " ", text)
        elif tag == "bug" and text.startswith("Leaks handle"):
            pass  # JASS-only: Lua locals are garbage collected.
        elif tag == "note" and text.startswith("Jass:"):
            # How to declare a hidden native in JASS. Paragraphs below can be about Lua.
            if rest := text.partition("\n\n")[2].strip():
                result["note"].append(rest)
        elif tag == "patch" and text == "1.00":
            pass  # Always been there: not worth a line.
        elif tag in result:
            result[tag].append(text)
    return result


def hidden_sources(jassdoc: Path) -> tuple[str, dict[str, str], dict[str, str]]:
    """(JASS declarations, {name: jassdoc}, {name: origin}) of what common.j does not declare."""
    declarations, docs, origin = [], {}, {}
    # Functions that the game defines in Lua, documented with LuaLS annotations.
    lua = collector.read(jassdoc / "extra-lua/luahelper.lua")
    for name in LUA_HELPERS:
        comment = re.search(rf"((?:^---.*\n)+)function {name}\(", lua, re.M)[1]
        lines, parameters, returns = [], [], "nothing"
        for line in comment.splitlines():
            if match := re.match(r"---@param (\w+) (\w+)\s*(.*)", line):
                parameters.append(f"{match[2]} {match[1]}")
                lines.append(f"@param {match[1]} {match[3]}")
            elif match := re.match(r"---@return (\w+)", line):
                returns = match[1]
            else:
                # Two spaces at the end are a line break in Markdown.
                lines.append(re.sub(r"  $", "\n", line[3:].removeprefix(" ")))
        declarations.append(f"native {name} takes {', '.join(parameters)} returns {returns}")
        docs[name] = "\n".join(lines)
        origin[name] = "defined by the game in Lua"
    for file, chosen, kind in (("common.ai", AI_NATIVES, "native of common.ai"),
                               ("extra-jass/reforged-hidden.j", None, "hidden native")):
        text = collector.read(jassdoc / file)
        found = {name: line for line, name in re.findall(r"^[ \t]*(native\s+(\w+)\s+takes[^/\n]*)", text, re.M)}
        for name in chosen or found:
            declarations.append(found[name].strip())
            origin[name] = kind
        docs |= {n: d for n, d in parse_docs(text).items() if n in origin}
    return "\n".join(declarations) + "\n", docs, origin


def doc_blocks(doc: dict) -> list[list[str]]:
    blocks = [prose(doc["text"])] if doc["text"] else []
    blocks += [prose(f"**Bug:** {text}") for text in doc["bug"]]
    blocks += [prose(f"**Note:** {text}") for text in doc["note"]]
    blocks += [prose(f"**Patch:** {text}") for text in doc["patch"]]
    return blocks


def join_blocks(blocks: list[list[str]]) -> list[str]:
    output = []
    for block in blocks:
        if block:
            output += (["---"] if output else []) + block
    return output


# ------------------------------------------------------- World Editor -> Lua

def repeats_name(caption: str, name: str) -> bool:
    """Whether a World Editor caption says no more than the name of its constant."""
    name = name.lower().replace("_", "")
    fillers = {"a", "an", "the", "of", "is", "to", "and", "or", "in", "for"}
    return all(word in name or word.rstrip("s") in name
               for word in re.findall(r"[a-z0-9]+", caption.lower()) if word not in fillers)


# Helpers whose arguments may be anything: `R2I(x)` says nothing about R2I.
CALCULATION = re.compile(r"[IRS]2\w+|[IR](Min|Max|Abs|Sign)BJ|Pow|SquareRoot|MathRound|GetRandom\w+"
                         r"|IntegerTertiaryOp|MeleeGetNearestValueWithin")


def quote(text: str) -> str:
    """A Lua string; the game files escape backslashes only sometimes."""
    return '"' + re.sub(r"\\+", r"\\\\", text) + '"'


def calculate(expression: str) -> str | None:
    """Value of an expression of plain numbers, such as `PercentTo255(100.0 - 0)`."""
    names = {"PercentTo255": lambda x: min(255, max(0, int(x * 0.01 * 255 + 0.5))),
             "R2I": int, "I2R": float, "true": True, "false": False}
    if not all(name in names or name == "not" for name in re.findall(r"[A-Za-z_]\w*", expression)) \
            or re.search(r"[^\w\s.()*/+-]", expression):
        return None
    try:
        value = eval(expression, {"__builtins__": {}}, names)
    except (SyntaxError, TypeError, ZeroDivisionError):
        return None
    return str(value).lower() if isinstance(value, bool) else f"{value:.6g}"


class Gui:
    def __init__(self, triggerdata: Path, triggerstrings: Path, editorstrings: Path):
        text = collector.read(triggerdata)
        self.functions = {}
        self.variants = defaultdict(list)  # script function -> all its World Editor entries
        for name, record in collector.parse_gui(text, triggerdata.name):
            script = record["metadata"].get("ScriptName", "").strip() or name
            self.variants[script].append({**record, "gui_name": name})
            # An entry named after the function itself beats an alias entry.
            if name == script or script not in self.functions:
                self.functions[script] = {**record, "gui_name": name}
        self.scripts = {r["gui_name"]: s for s, r in self.functions.items()}
        self.strings = strings = dict(re.findall(r"^(WESTRING_\w+)=(.*?)\s*$", collector.read(editorstrings), re.M))
        self.presets = {}
        self.values = defaultdict(list)  # World Editor type -> [(value, caption)] of its drop-down list
        self.type_names = {}  # World Editor type -> alias
        self.captions = {}  # constant -> its name in the drop-down lists of the World Editor
        section = None
        for line in text.splitlines():
            if line.startswith("["):
                section = line.strip()
            elif section == "[TriggerParams]" and (match := re.match(r"(\w+)=(.*)", line)):
                fields = collector.csv_fields(match[2])
                if len(fields) > 2:
                    self.presets[match[1]] = fields[2]
                    caption = strings.get(fields[3], "") if len(fields) > 3 else ""
                    self.values[fields[1]].append((fields[2], caption.strip().strip('"')))
                if len(fields) > 3 and fields[3] in strings:
                    # Object fields end with their raw code: `Mana Cost ('amcs')`.
                    caption = re.sub(r"\s*\('\w{4}'\)$", "", strings[fields[3]].strip().strip('"'))
                    if not repeats_name(caption, fields[2]):
                        self.captions.setdefault(fields[2], caption)
        self.hints = {}
        for line in collector.read(triggerstrings).splitlines():
            if match := re.match(r"(\w+)Hint=(.*)$", line):
                hint = match[2].strip().strip('",. ')  # often ends in `.",".`
                hint += "." if match[2].rstrip('", ').endswith(".") else ""
                self.hints[match[1]] = re.sub(r"\s+", " ", hint)

    def name_types(self, aliases: dict[str, dict], constants: list[str]):
        """Find the alias of every World Editor type: the one having all its values."""
        for name, alias in aliases.items():
            if editor := alias["editor"]:
                if editor not in self.values:
                    raise SystemExit(f"alias {name}: no World Editor type {editor}")
                for value, caption in self.values[editor]:
                    value = f"FourCC {value}" if value.startswith("'") else quote(value.strip("`"))
                    alias["members"].append(f"---| `{value}` # {caption}")
                self.type_names[editor] = name
                continue
            if alias["pattern"]:
                known = {c for c in constants if re.fullmatch(alias["pattern"], c)}
            else:
                known = set(re.findall(r"\bbj_\w+", " ".join(alias["members"])))
            for editor, values in self.values.items():
                if known.issuperset(value for value, _ in values):
                    self.type_names.setdefault(editor, name)

    @staticmethod
    def template(record) -> tuple[str, list[str]]:
        """Rendered display text and its placeholder names in order."""
        names, output = [], ""
        for field in collector.csv_fields(record["metadata"].get("Parameters", "")):
            # Blizzard's quoting is often broken, e.g. `" to "~On/Off`.
            field = field.replace("`", "").rstrip('"')
            before, tilde, placeholder = field.partition("~")
            output += before
            if tilde:
                names.append(placeholder.rstrip('".').strip())
                output += f"`{names[-1]}`" + ("." if placeholder.endswith(".") else "")
        return re.sub(r"\s+", " ", output).strip().strip(",").strip(), names

    def title(self, name: str) -> list[str]:
        record = self.functions.get(name)
        if not record:
            return []
        display = record["metadata"].get("DisplayName", "").strip().strip('"')
        text, _ = self.template(record)
        if not display or not text:
            return []
        return prose(f"'{display}' - {text}")

    def hint(self, name: str) -> list[str]:
        record = self.functions.get(name)
        hint = self.hints.get(record["gui_name"], "") if record else ""
        for other in self.variants[name] if record else []:
            for sentence in refine_docs.sentences(self.hints.get(other["gui_name"], "")):
                if sentence not in hint and "in the main display" not in sentence:
                    hint = f"{hint} {sentence}".strip()
        return prose(hint) if hint else []

    def limits(self, name: str) -> list[str]:
        """Limits of a function; the widest ones if several entries share it."""
        read = lambda record: [x.strip() for x in collector.csv_fields(record["metadata"].get("Limits", ""))]
        result = read(self.functions[name])
        types = self.functions[name]["signature"]["parameter_types"]
        number = re.compile(r"-?[\d.]+")
        for other in self.variants[name]:
            limits = read(other)
            if len(other["signature"]["parameter_types"]) != len(types) or len(limits) != len(result):
                continue
            result = [str((max if i % 2 else min)(a, b, key=float)) if number.fullmatch(a) and number.fullmatch(b) else a
                      for i, (a, b) in enumerate(zip(result, limits))]
        return result

    def default(self, value: str | None, type_: str, jass_type: str, functions: dict) -> str | None:
        """A default of triggerdata.txt as a Lua expression."""
        value = (value or "").strip()
        if value in ("", "_", "None"):
            return None
        if value.lower() in ("true", "false"):
            return value.lower()
        if match := re.fullmatch(r"'(\w{4})'", value):
            return f"FourCC '{match[1]}'"
        if value in self.presets:
            code = self.presets[value].strip()
            if code.startswith("`"):
                return f"FourCC '{code.strip('`')}'" if jass_type == "integer" else quote(code.strip("`"))
            return re.sub(r"FourCC\(('[^']*')\)", r"FourCC \1", jass_to_lua.expression(code))
        script = self.scripts.get(value, value)
        if script in functions:
            # The game files list some defaults one parameter off.
            if (functions[script]["returns"] in PRIMITIVES) != (jass_type in PRIMITIVES) and jass_type != "code":
                return None
            return script if functions[script]["parameters"] else f"{script}()"
        if jass_type == "string":
            return quote(self.strings.get(value, value).strip('"'))
        if type_ in RAWCODE_TYPES and re.fullmatch(r"\w{4}", value):
            return f"FourCC '{value}'"
        if re.fullmatch(r"-?[\d.]+", value):
            return value
        return None

    def parameters(self, name: str, jass: dict, functions: dict) -> list[dict]:
        """GUI info aligned with JASS parameters ([] when it cannot be aligned)."""
        record = self.functions.get(name)
        if not record:
            return []
        types = [t.strip() for t in record["signature"]["parameter_types"]]
        types = [t for t in types if t and t != "nothing"]
        metadata = record["metadata"]
        defaults = collector.csv_fields(metadata.get("Defaults", ""))
        limits = self.limits(name)
        _, names = self.template(record)
        offset = 1 if record["kind"] == "event" else 0
        expected = jass["parameters"]
        if "code" not in types and len(types) + offset < len(expected):
            # The action of "Pick every ... and do" is not listed.
            expected = [p for p in expected if p["type"] != "code"]
        if len(types) + offset != len(expected):
            if types and name not in report["gui_parameters_not_aligned"]:
                report["gui_parameters_not_aligned"].append(name)
            return []
        result = [{}] * offset
        for i, type_ in enumerate(types):
            low, high = (
                "" if len(limits) <= k or limits[k].strip() == "_" else limits[k].strip()
                for k in (2 * i, 2 * i + 1)
            )
            if expected[i + offset]["type"] not in ("integer", "real", "string"):
                low = high = ""  # one parameter off
            limit = f"{'[' if low else '('}{low},{high}{']' if high else ')'}" if low or high else None
            result.append({
                "default": self.default(defaults[i] if i < len(defaults) else None, type_,
                                        expected[i + offset]["type"], functions),
                "limit": limit,
                "type": self.type_names.get(type_) if expected[i + offset]["type"] in ("integer", "string") else None,
                "label": names[i] if len(names) == len(types) else None,
            })
        aligned = iter(result)
        return [next(aligned) if p in expected else {} for p in jass["parameters"]]


# --------------------------------------------------------------- Lua documents

class LuaDoc:
    """A Lua API file addressed by declared name."""

    def __init__(self, text: str):
        self.lines = text.split("\n")
        self.end: dict[str, int] = {}
        self.start: dict[str, int] = {}
        self.classes: dict[str, int] = {}
        i = 0
        while i < len(self.lines):
            line = self.lines[i]
            if match := re.match(r"function (\w+)\(", line):
                stop = i
                if not re.search(r"\) end\b", line):
                    while self.lines[stop] != "end":
                        stop += 1
                self.start[match[1]], self.end[match[1]] = i, stop
                i = stop
            elif match := (re.match(r"(\w+) = ", line) or re.match(r"-- (\w+)\t+---@type", line)):
                self.start[match[1]] = self.end[match[1]] = i
            elif match := re.match(r"---@class (\w+)\s*:", line):
                self.classes[match[1]] = i
            i += 1
        # Edits are keyed by original line number and applied in one pass.
        self.replaced: dict[int, list[str]] = {}
        self.after: dict[int, list[str]] = defaultdict(list)

    def doc_range(self, index: int) -> tuple[int, int]:
        start = index
        while start and re.match(r"---(?!\|)", self.lines[start - 1]) and not re.match(
                r"---@(class|alias|meta|diagnostic)", self.lines[start - 1]):
            start -= 1
        return start, index

    def replace(self, start: int, stop: int, lines: list[str]):
        """Replace lines [start, stop) with `lines`."""
        if start == stop:
            self.after[start - 1] = self.after[start - 1] + lines
            return
        self.replaced[start] = lines
        for i in range(start + 1, stop):
            self.replaced[i] = []

    def render(self) -> str:
        output = []
        for i, line in enumerate(self.lines):
            output += self.replaced.get(i, [line])
            output += self.after.get(i, [])
        return "\n".join(output)


def split_paragraphs(lines: list[str]) -> list[list[str]]:
    paragraphs, current, fence = [], [], False
    for line in lines:
        if line.startswith("--- ```"):
            fence = not fence
        if line.strip() == "---" and not fence:
            if current:
                paragraphs.append(current)
            current = []
        else:
            current.append(line)
    return paragraphs + ([current] if current else [])


def split_units(lines: list[str]) -> list[list[str]]:
    """Like split_paragraphs, but a list or code block stays with its intro."""
    units = []
    for paragraph in split_paragraphs(lines):
        if units and re.match(r"--- ([-*+] |```|\|)", paragraph[0]):
            units[-1] += ["---"] + paragraph
        else:
            units.append(paragraph)
    return units


def paragraph_key(lines: list[str]) -> str:
    return norm(" ".join(line[3:] for line in lines))


class DocComment:
    """Prose paragraphs plus trailing ---@ annotations of one declaration."""

    def __init__(self, lines: list[str]):
        split = next((i for i, line in enumerate(lines) if line.startswith("---@")), len(lines))
        self.paragraphs = split_paragraphs(lines[:split])
        self.annotations = lines[split:]

    def contains(self, block: list[str]) -> bool:
        text = norm(" ".join(paragraph_key(p) + "." for p in self.paragraphs))
        return all(paragraph_key(p) in text for p in split_paragraphs(block))

    def insert_by_kind(self, block: list[str]):
        """Keep the Bug < Note < Patch order used throughout the API."""
        rank = lambda p: next((r for r, tag in enumerate(("**Bug", "**Note", "**Patch"), 1)
                               if p[0].startswith(f"--- {tag}")), 0)
        # Examples below a note have no tag, but belong to it.
        position = next((i for i, p in enumerate(self.paragraphs) if rank(p) > rank(block)), len(self.paragraphs))
        self.paragraphs[position:position] = split_paragraphs(block)

    def render(self) -> list[str]:
        text = join_blocks(self.paragraphs)
        needs_gap = text and self.annotations and self.annotations[0].startswith("---@see")
        return text + (["---"] if needs_gap else []) + self.annotations


# ------------------------------------------------------------------ generator

HEADER = """--[[
\tAttached to https://www.hiveworkshop.com/threads/a-comprehensive-guide-to-mapping-in-lua.341880/
\tCompiled from {source} by tools/update_api.py
]]

---@meta
---@diagnostic disable
"""
HIDDEN_SOURCE = "jassdoc: hidden natives, useful natives of common.ai and Lua helpers"
HIDDEN_GLOBALS = ["_GV = nil ---@type userdata", "globals = _GV"]
# Sentences of a wrapper that do not hold for its native: percentages (natives take factors),
# what BJs do with bj_ variables, and how to use the World Editor.
OF_WRAPPER_ONLY = r"in the main display|\bUse 'Picked|Set Destroy Next|bj_wantDestroyGroup"
NOT_OF_NATIVE = re.compile(rf"%|percentage|\bUse '|{OF_WRAPPER_ONLY}")
DECLARATION = re.compile(r"^\s*(?:constant\s+)?(?:native|function)\s+(\w+)\s+takes")
# "See [also]: `X` ...", "Also: `X`", "See the notes in `X`"
SEE = re.compile(r"(?:(?:Also )?see(?: also)?|Also):? (?P<what>[^`<\[(]{1,40} (?:of|in|for) )?(?=`\w+`)", re.I)
# "For the reason see `X`", "To do that, see `X`"
SEE_WHY = re.compile(r"(?P<why>(?:For|To) [^.]+?),? see:? (?=`\w+`)")


def see_links(sentence: str) -> list[str]:
    """`See: `A` (with example), `B`.` -> `---@see A (with example)`, `---@see B`.

    Empty if the sentence says anything else. A note behind the last name is about the
    names before it as well: "See `A`, `B` to do this".
    """
    sentence = re.sub(r"``(\w+)`(?!`)", r"`\1`", sentence)  # typos of jassdoc
    sentence = re.sub(r"(?<=, )(\w+)`(?=[,.])", r"`\1`", sentence)
    sentence = re.sub(r"^See ([A-Z]\w*[a-z][A-Z]\w*)(?= )", r"See `\1`", sentence)
    if match := re.fullmatch(r"See: Similar to how `(\w+)` works\.", sentence):
        return [f"---@see {match[1]} works similarly."]
    match = SEE.match(sentence) or SEE_WHY.match(sentence)
    if not match:
        return []
    given = match.groupdict()
    common = given.get("why") or ""
    if what := given.get("what"):
        common = "for " + re.sub(r" (of|in|for) $", "", what)
    common = common[:1].lower() + common[1:]
    parts = re.split(r"(\s*[,;/]\s*(?:(?:and|or)\b\s*)?(?:BJ\s+)?|\s+(?:and|or)\s+(?:BJ\s+)?)(?=`\w+`)",
                     sentence[match.end():].rstrip("."))
    links, note, separator = [], "", ";"
    for i in range(len(parts) - 1, -1, -2):
        name, own = re.fullmatch(r"`(\w+)`(?:\(\))?(.*)", parts[i]).groups()
        own = own.strip(" ,;")
        if own in ("(native)", "description"):
            own = ""
        if match := re.fullmatch(r"and (for .+) `(\w+)`", own):  # "`A` and for the values `B`"
            links.insert(0, f"---@see {match[2]} {match[1]}.")
            own = ""
        shared = note if not own and ";" not in separator and not note.startswith("(") else own
        note, separator = shared, parts[i - 1] if i else ""
        text = shared or common
        links.insert(0, f"---@see {name} {text}".rstrip() + ("." if text and text[-1] != ")" else ""))
    return links


def is_code(comment: str) -> bool:
    return bool(re.match(r"\s*(constant\s+)?(native|function|call|set|return|local)\s+\w+", comment))


def split_comment_block(gap: list[str], sections: bool) -> tuple[list[str], list[str]]:
    """Comment lines above a declaration -> (section or code comment, its description).

    `sections`: whether `//====` announces a section title (common.j) or only
    separates functions (blizzard.j, where titles are in a box of asterisks).
    """
    # `%%%` only marks a remark: "%%% X is deprecated."
    lines = [re.sub(r"^//\s*%%%\s*", "// ", line) for line in gap if line]
    aside, plain = [], []
    while lines:
        line = lines.pop(0)
        if line.startswith("//*"):
            aside.append(line)
        elif re.match(r"//\s*(native|constant native)", line):
            # The events above a commented-out native are its own.
            start = len(plain)
            while start and re.fullmatch(r"EVENT_\w+", plain[start - 1]):
                start -= 1
            aside += [*(f"// {event}" for event in plain[start:]), line]
            plain = plain[:start]
        elif re.fullmatch(r"//=+", line):
            if not sections or not lines or lines[0].startswith("//*"):
                continue
            if any(re.fullmatch(r"//=+", x) for x in lines):
                stop = next(i for i, x in enumerate(lines) if re.fullmatch(r"//=+", x))
                section, lines = lines[:stop], lines[stop + 1:]
            elif lines[0] == "//" or "//" in lines:
                stop = len(lines) - lines[::-1].index("//")
                section, lines = lines[:stop], lines[stop:]
            else:
                section, lines = lines[:1], lines[1:]
            aside += [line, *section]
        else:
            plain.append(line[2:].strip())
    # Commented-out functions with their explanation.
    if code := [i for i, line in enumerate(plain) if is_code(line) or line == "endfunction"]:
        aside += [f"// {line}" for line in plain[:code[-1] + 1]]
        plain = plain[code[-1] + 1:]
    # "EVENT_X, use GetY from the API above": about functions elsewhere.
    pointers = [i for i, line in enumerate(plain) if re.match(r"(Use|See) .*(above|[Bb]elow)", line)]
    if pointers:
        aside += [f"// {line}" for line in plain[:pointers[-1] + 1]]
        plain = plain[pointers[-1] + 1:]
    return aside, plain


class Generator:
    def __init__(self, args):
        self.args = args
        self.docs, self.jass, self.globals = {}, {}, {}
        self.origin = {}
        for lua, (game, jassdoc) in FILES.items():
            if game:
                text, docs = collector.read(args.scripts / game), parse_docs(collector.read(args.jassdoc / jassdoc))
            else:
                text, docs, self.origin = hidden_sources(args.jassdoc)
            # blizzard.j replaces two hidden natives with its own functions.
            known = {n for _, records in self.jass.values() for n, _ in records}
            records = [(n, r) for n, r in collector.parse_jass(text, game or "jassdoc") if n not in known]
            self.jass[lua] = (text.splitlines(), records)
            self.globals[lua] = parse_globals(text)
            self.docs |= {n: d for n, d in docs.items() if n not in known}
        self.functions = {n: r for _, records in self.jass.values() for n, r in records}
        self.types = {n: r["returns"] for n, r in self.functions.items()}
        self.types |= {g["name"]: g["type"] for gs in self.globals.values() for g in gs}
        self.gui = Gui(args.ui / "triggerdata.txt", args.ui / "en_us/triggerstrings.txt",
                       args.ui / "en_us/worldeditstrings.txt")
        self.aliases = refine_docs.read_aliases(args.overrides)
        named = {a["type"] for a in self.aliases.values()}
        self.aliases |= {name: {"type": type_, "members": [], "pattern": None, "editor": None}
                         for type_, name in self.camel_case_types().items() if type_ not in named}
        self.gui.name_types(self.aliases, [g["name"] for gs in self.globals.values() for g in gs])
        self.lua_types = {a["type"]: name for name, a in self.aliases.items()
                          if not a["members"] and not a["pattern"]} | PRIMITIVES
        self.comments: dict[str, list[str]] = {}
        self.gaps: dict[str, list[str]] = {}
        self.links = self.find_links()
        self.simple = {n: native for n in self.functions if (native := self.wrapped_native(n))}
        self.editor_info = self.share_editor_info()
        self.constant_users = self.find_constant_users()

    def camel_case_types(self) -> dict[str, str]:
        """playercolor -> playerColor, as capitalized in `ConvertPlayerColor`."""
        result = {}
        for function, type_ in self.types.items():
            if function.startswith("Convert") and function[7:].lower() == type_.lower():
                name = re.sub(r"^[A-Z]+(?=[A-Z][a-z])|^[A-Z]", lambda m: m[0].lower(), function[7:])
                if name != type_:
                    result[type_] = name
        return result

    def lua_type(self, jass: str) -> str:
        return self.lua_types.get(jass, jass)

    # ---- relations between functions

    def find_links(self) -> dict[str, list[tuple[str, dict[str, str]]]]:
        """name -> [(related function, {our parameter: its parameter})].

        A wrapper is a function around a single call. Text is exchanged between the
        two here; refine_docs then removes what does not hold for the other one.
        """
        links = defaultdict(list)
        pairs = json.loads(self.args.inheritance.read_text(encoding="utf-8"))
        wrapped = {(wrapper, native) for native, wrapper in pairs.items()}
        self.pairs = defaultdict(set)
        for native, wrapper in pairs.items():
            self.pairs[native].add(wrapper)
            self.pairs[wrapper].add(native)
        for name, record in self.functions.items():
            body = re.sub(r"//[^\n]*", "", record["body"] or "")
            found = [c for c in refine_docs.calls(body) if c[0] in self.functions]
            for callee, arguments in found:
                single = len([line for line in body.splitlines() if line.strip()]) == 1 and callee == found[0][0]
                if not single and (name, callee) not in wrapped or callee == name:
                    continue
                theirs = [p["name"] for p in self.functions[callee]["parameters"]]
                ours = {p["name"] for p in record["parameters"]}
                mapping = {a: t for a, t in zip(arguments, theirs) if a in ours}
                links[name].append((callee, mapping))
                links[callee].append((name, {t: a for a, t in mapping.items()}))
        # jassdoc declares unprefixed 3.0.0 natives deprecated in favour of an
        # identical Blz- native; that one shares the GUI text.
        self.twins = defaultdict(list)
        for name, record in self.functions.items():
            twin = BLZ_TWINS.get(name, "Blz" + name)
            if "Use the Blz- prefixed native" not in self.docs.get(name, "") or twin not in self.functions:
                continue
            ours, theirs = record["parameters"], self.functions[twin]["parameters"]
            if [p["type"] for p in ours] == [p["type"] for p in theirs]:
                pair = (name, {b["name"]: a["name"] for a, b in zip(ours, theirs)})
                links[twin].append(pair)
                self.twins[twin].append(pair)
        return links

    def wrapped_native(self, name: str) -> str | None:
        """The native that `name` calls with its own parameters, doing nothing else.

        Storing the result or a parameter in `bj_last*` does not count: it only makes
        up for the lack of local variables in GUI. Such a wrapper shows only its own
        documentation; everything else belongs to the native.
        """
        ours = [p["name"] for p in self.functions[name]["parameters"]]
        code = [line.strip() for line in re.sub(r"//[^\n]*", "", self.functions[name]["body"] or "").splitlines()]
        code = [line for line in code if line and not re.fullmatch(
            rf"return bj_last\w+|set bj_last\w+\s*=\s*({'|'.join(ours) or '(?!)'})", line)]
        if len(code) != 1 or not (match := re.fullmatch(r"(?:call|return|set bj_last\w+\s*=)\s*(\w+)\s*\(([^()]*)\)", code[0])):
            return None
        native = self.functions.get(match[1])
        if not native or native["kind"] != "native" or parse_jassdoc(self.docs.get(match[1], ""))["text"].startswith("Deprecated"):
            return None
        return match[1] if sorted(a.strip() for a in match[2].split(",") if a.strip()) == sorted(ours) else None

    def find_constant_users(self) -> dict[str, list[tuple[str, bool]]]:
        """Constant of common.j -> [(function of blizzard.j built around it, is it a single call)].

        Functions doing several things are left out unless they are short World Editor
        actions: they only happen to use the constant.
        """
        constants = {g["name"] for file, items in self.globals.items() if file.startswith("common") for g in items
                     if g["type"] not in PRIMITIVES}
        users = defaultdict(list)
        for name, record in self.functions.items():
            if not record["body"] or re.match(r"(Melee|Init|Perform)[A-Z]|\w+Enum$", name):
                continue
            body = re.sub(r'//[^\n]*|"[^"]*"', "", record["body"])
            lines = [line for line in body.splitlines() if line.strip()]
            targets = re.findall(r"^\s*(?:call|return|set \w+\s*=)\s*(\w+)\s*\(", body, re.M)
            if len(set(targets)) != 1 and not (self.gui.title(name) and len(lines) <= 10):
                continue
            passed = " ".join(line for line in lines if re.match(r"\s*(call|return|set)\b", line))
            for constant in dict.fromkeys(re.findall(r"\w+", passed)):
                if constant in constants:
                    users[constant].append((name, len(lines) == 1))
        return users

    def convert(self, info: dict, own: str, argument: str) -> dict:
        """Default and limit of a parameter that gets `argument`, an expression of `own`."""
        apply = lambda value: re.sub(rf"\b{own}\b", lambda _: value, jass_to_lua.expression(argument, self.types))
        found = {}
        others = set(re.findall(r"\b[a-z]\w*\b(?!\()", argument)) - {own, "true", "false", "null", "not"}
        if any(not other.startswith("bj_") for other in others) or "Random" in argument:
            return found  # depends on other variables of the caller
        if re.fullmatch(r"-?\w+(\.\w+)?(\(\))?", default := info.get("default", "")):
            found["default"] = calculate(apply(default)) or apply(default)
        if match := re.fullmatch(r"[\[(]([^,]*),([^,]*)[\])]", info.get("limit", "")):
            ends = [calculate(apply(end)) if end else "" for end in match.groups()]
            if None not in ends:
                if float(calculate(apply("1")) or 0) > float(calculate(apply("2")) or 0):
                    ends.reverse()
                low, high = ends
                found["limit"] = f"{'[' if low else '('}{low},{high}{']' if high else ')'}"
        return found

    def share_editor_info(self) -> dict[str, dict[str, dict]]:
        """World Editor type, default, limit and label of every parameter.

        A function without an editor entry takes them from its callers and callees.
        """
        infos = {}
        for name, record in self.functions.items():
            gui = self.gui.parameters(name, record, self.functions)
            infos[name] = {p["name"]: {k: v for k, v in (gui[i] if gui else {}).items() if v}
                           for i, p in enumerate(record["parameters"])}
        own_entry = {name for name, info in infos.items() if any(info.values())}
        edges, passed = [], defaultdict(list)
        for name, record in self.functions.items():
            for callee, arguments in refine_docs.calls(record["body"] or ""):
                if callee not in self.functions or callee == name:
                    continue
                if CALCULATION.fullmatch(callee):
                    continue
                for argument, p in zip(arguments, self.functions[callee]["parameters"]):
                    used = [own for own in infos[name] if re.search(rf"\b{own}\b", argument)]
                    if len(used) == 1:
                        edges.append((infos[name][used[0]], used[0], argument, infos[callee][p["name"]],
                                      callee in own_entry and name not in own_entry))
                    elif re.fullmatch(r"true|false|null|(bj_)?[A-Z][A-Z0-9_]+|-?[\d.]+|\"\"", argument):
                        passed[callee, p["name"]].append(argument)

        for ours, own, argument, theirs, upwards in edges:
            if upwards and argument == own:
                for key, value in theirs.items():
                    ours.setdefault(key, value)

        def spread():
            """Wrapper -> wrapped, over any number of levels."""
            changed = True
            while changed:
                changed = False
                for ours, own, argument, theirs, _ in edges:
                    found = ours if argument == own else self.convert(ours, own, argument)
                    if new := {k: v for k, v in found.items() if k not in theirs}:
                        theirs.update(new)
                        changed = True

        spread()
        # The Blz- twin of a deprecated native takes the same values.
        for twin, others in self.twins.items():
            for name, mapping in others:
                for ours, their in mapping.items():
                    for one, other in ((infos[twin][ours], infos[name][their]), (infos[name][their], infos[twin][ours])):
                        for key, value in other.items():
                            one.setdefault(key, value)
        # What the game itself passes: `filter = nil`, `whichState = UNIT_STATE_LIFE`.
        for (name, own), values in passed.items():
            # Several different numbers are just examples.
            if len(set(values)) == 1 or not re.match(r"bj_|[-\d.]", values[0]):
                infos[name][own].setdefault("default", calculate(values[0]) or jass_to_lua.expression(values[0], self.types))
        spread()
        for ours, own, argument, theirs, _ in edges:  # siblings: another wrapper of the same function
            if argument == own:
                for key in ("type", "default", "limit"):  # a label may name another parameter
                    if key in theirs:
                        ours.setdefault(key, theirs[key])
        return infos

    # ---- documentation

    @staticmethod
    def extract_see(blocks: list[list[str]]) -> tuple[list[list[str]], list[str]]:
        """Turn the sentences that only refer to something else into `@see` lines."""
        kept, see = [], []
        for block in blocks:
            text = " ".join(line[4:].strip() for line in block)
            if "```" in text or re.match(r"([-*+]|\d+\.) |\|", text) or not re.search(r"\bsee\b|\bAlso:", text, re.I):
                kept.append(block)
                continue
            label = re.match(r"\*\*\w+:\*\* (\(TODO\) )?", text)
            rest, found = [], []
            for sentence in refine_docs.sentences(text[label.end():] if label else text):
                if links := see_links(sentence):
                    found += links
                else:
                    rest.append(sentence)
            if not found:
                kept.append(block)
            elif rest:
                kept.append(prose((label[0] if label else "") + " ".join(rest)))
            see += found
        return kept, see

    def own_blocks(self, name: str) -> tuple[list[list[str]], list[str], dict]:
        """(paragraphs, @see lines, parsed jassdoc) from the sources of `name` alone.

        Game texts (World Editor, script comments) come before those of jassdoc.
        """
        doc = parse_jassdoc(self.docs.get(name, ""))
        comment = self.comments.get(name, [])
        events = [c for c in comment if re.fullmatch(r"EVENT_\w+", c)] + doc["event"]
        text = "\n".join(c for c in comment if not re.fullmatch(r"EVENT_\w+", c)).strip()
        blocks = [self.gui.title(name), self.gui.hint(name), *split_paragraphs(prose(text))]
        for block in doc_blocks(doc):
            blocks += split_units(block)
        blocks, see = self.extract_see([b for b in blocks if b])
        see += [f"---@see {e}" for e in re.findall(r"EVENT_\w+", " ".join(events))]
        return blocks, list(dict.fromkeys(see)), doc

    def shares_text(self, name: str, other: str, blocks: list[list[str]]) -> bool:
        """Whether `name` shows the text of `other` besides its own `blocks`."""
        if name in self.simple:
            return False
        described = any(not b[0].startswith("--- **Patch") for b in blocks)
        return other in self.pairs[name] or not described

    def function_doc(self, name: str) -> list[str]:
        record = self.functions[name]
        blocks, see, doc = self.own_blocks(name)
        deprecated = doc["text"].startswith("Deprecated")
        titled = bool(self.gui.title(name))
        jassdoc = self.extract_see([u for block in doc_blocks(doc) for u in split_units(block)])[0]
        top = next((i for i, block in enumerate(blocks) if block in jassdoc), len(blocks))
        inherited = []
        for other, _ in self.links.get(name, []):
            if not self.shares_text(name, other, blocks):
                continue
            other_blocks, _, other_doc = self.own_blocks(other)
            if titled and self.gui.title(other):
                other_blocks = other_blocks[1:]  # each keeps its own editor name
            if other_doc["text"].startswith("Deprecated"):
                other_blocks = [b for b in other_blocks if "eprecated" not in b[0]]
            other_blocks = [b for b in other_blocks if not b[0].startswith("--- **Patch")]
            if record["kind"] == "native" and self.functions[other]["kind"] != "native":
                for i, block in enumerate(other_blocks):
                    text = " ".join(line[4:] for line in block)
                    if re.search(OF_WRAPPER_ONLY, text):
                        other_blocks[i] = prose(" ".join(
                            s for s in refine_docs.sentences(text) if not re.search(OF_WRAPPER_ONLY, s)))
                other_blocks = [b for b in other_blocks if b]
            if not titled and self.gui.title(other) and not inherited:
                blocks = other_blocks[:1] + blocks
                other_blocks = other_blocks[1:]
                top += 1
            if self.functions[other]["kind"] != "native":
                # What the game says about the wrapper goes above the jassdoc text.
                jassdoc = self.extract_see([u for block in doc_blocks(other_doc) for u in split_units(block)])[0]
                game = [b for b in other_blocks if b not in jassdoc]
                blocks[top:top] = game
                top += len(game)
                other_blocks = [b for b in other_blocks if b in jassdoc]
            inherited += other_blocks
        lines = DocComment([])
        for block in [*blocks, *inherited]:
            if not lines.contains(block):
                lines.insert_by_kind(block)
        output = join_blocks(lines.paragraphs)
        if see:
            output += (["---"] if output else []) + see
        if deprecated:
            output.append("---@deprecated")
        output += self.parameter_lines(name, record, doc)
        if record["returns"] != "nothing":
            output.append(f"---@return {self.lua_type(record['returns'])}")
        if not any(not p[0].startswith("--- **Patch") for p in lines.paragraphs):
            report["without_description"].append(name)
        return output

    def paired_hint(self, name: str) -> list[str]:
        """World Editor hint of the wrapper that func_inheritance.json pairs with `name`."""
        for wrapper in sorted(self.pairs[name]):
            hint = " ".join(line[4:] for line in self.gui.hint(wrapper))
            if kept := [s for s in refine_docs.sentences(hint) if s and not NOT_OF_NATIVE.search(s)]:
                return prose(" ".join(kept))
        return []

    def forwarded_text(self, name: str, own: str, seen: tuple = ()) -> str | None:
        """jassdoc text of a parameter that a function doing several things passes on.

        Only if all functions receiving it agree. What players, units and places are used for
        differs too much from one function to another, and `Target unit.` says nothing.
        """
        record = self.functions[name]
        type_ = next(p["type"] for p in record["parameters"] if p["name"] == own)
        if (name in self.simple and not seen) or name in seen or type_ in ("player", "unit", "rect", "location"):
            return None
        texts = set()
        for callee, arguments in refine_docs.calls(re.sub(r"//[^\n]*", "", record["body"] or "")):
            if callee not in self.functions or CALCULATION.fullmatch(callee):
                continue
            described = parse_jassdoc(self.docs.get(callee, ""))["params"]
            for argument, p in zip(arguments, self.functions[callee]["parameters"]):
                if argument == own and p["type"] == type_:
                    texts.add(described.get(p["name"]) or self.forwarded_text(callee, p["name"], (*seen, name)))
        texts = {t for t in texts if t and not re.fullmatch(r"(the )?(target|which|new) \w+\.?", t.lower())}
        return texts.pop() if len(texts) == 1 else None

    def parameter_lines(self, name: str, record: dict, doc: dict) -> list[str]:
        infos = self.editor_info[name]
        texts = {p["name"]: doc["params"].get(p["name"]) for p in record["parameters"]}
        for other, mapping in self.links.get(name, []) if name not in self.simple else []:
            other_texts = parse_jassdoc(self.docs.get(other, ""))["params"]
            for ours, their in mapping.items():
                texts[ours] = texts[ours] or other_texts.get(their)
        lines = []
        for p in record["parameters"]:
            info = infos[p["name"]]
            parts = [f"---@param {jass_to_lua.lua_name(p['name'])} {info.get('type') or self.lua_type(p['type'])}"]
            spec = ", ".join(filter(None, [
                f"= `{info['default']}`" if info.get("default") else None,
                f"lim: `{info['limit']}`" if info.get("limit") else None]))
            if spec:
                parts.append(spec + ".")
            label = info.get("label") or ""
            if label.lower() == p["name"].lower():
                label = ""
            text = texts[p["name"]] or self.forwarded_text(name, p["name"]) or label
            if text:
                parts.append(text if text[-1] in ".!?:" else text + ".")
            lines.append(" ".join(parts))
        return lines

    def declaration_doc(self, name: str, comment: str = "") -> list[str]:
        """Description of a type or a global."""
        blocks = [prose(comment)] if comment else []
        if caption := self.gui.captions.get(name):
            blocks.append(prose(f"'{caption}'"))
        users = self.constant_users.get(name, [])
        single = [user for user, is_single in users if is_single]
        if name.startswith("EVENT_") and len(single) == 1:
            # The World Editor describes the event at the function registering it.
            blocks += [b for b in (self.gui.title(single[0]), self.gui.hint(single[0])) if b]
        blocks += [u for block in doc_blocks(parse_jassdoc(self.docs.get(name, ""))) for u in split_units(block)]
        blocks, see = self.extract_see(blocks)
        see += [link for user, _ in users if (link := f"---@see {user}") not in see]
        lines = join_blocks(blocks)
        return lines + (["---"] if lines and see else []) + see

    # ---- code

    def function_code(self, name: str) -> list[str]:
        record = self.functions[name]
        arguments = ", ".join(jass_to_lua.lua_name(p["name"]) for p in record["parameters"])
        if record["kind"] == "native":
            return [f"function {name}({arguments}) end\t-- ({self.origin.get(name, 'native')})"]
        parameters = {p["name"]: p["type"] for p in record["parameters"]}
        body = jass_to_lua.body(record["body"], parameters, self.types)
        return [f"function {name}({arguments})", *body, "end"]

    def global_line(self, file: str, g: dict) -> str:
        type_ = self.lua_type(g["type"])
        space = "\t" if file.startswith("common") else " "
        if g["array"]:
            return f"{g['name']} = {{}}{space}---@type {{ [integer]: {type_} }}"
        if g["value"] is None:
            return f"-- {g['name']}\t---@type {type_}"
        tail = f"\t-- {g['comment']}" if g["comment"] else ""
        return f"{g['name']} = {jass_to_lua.expression(g['value'], self.types)}{space}---@type {type_}{tail}"

    def alias_block(self, file: str, name: str) -> list[str]:
        """`---@alias` listing all constants of its type (or matching its pattern)."""
        alias = self.aliases[name]
        members = self.alias_members(file, alias)
        lines = [f"---@alias {name}" + (f" {alias['type']}" if alias["type"] else "")]
        for g in members:
            value = jass_to_lua.expression(g["value"], self.types)
            if inner := re.fullmatch(r"\w+\((.*)\)", value):
                value = inner[1]
            if rawcode := re.fullmatch(r"FourCC\((.*)\)", value):
                value = rawcode[1]
            lines.append(f"---| `{g['name']}` # {value}" if file.startswith("common") else f"---| {value} # {g['name']}")
        return lines

    def alias_members(self, file: str, alias: dict) -> list[dict]:
        """Constants of the alias; every alias belongs to the first file that has any."""
        if alias["members"]:
            return []
        for other in FILES:
            found = [g for g in self.globals[other] if g["value"] is not None and not g["array"] and (
                re.fullmatch(alias["pattern"], g["name"]) if alias["pattern"] else g["type"] == alias["type"])]
            if found:
                return found if other == file else []
        return []

    # ---- output

    @staticmethod
    def comment_lines(gap: list[str]) -> list[str]:
        return [("-- " + c[2:]).rstrip() if c else "" for c in gap]

    def types_section(self, file: str) -> list[str]:
        output, gap = [], []
        for raw in self.jass[file][0]:
            line = raw.strip()
            if line == "globals" or DECLARATION.match(line):
                break
            if line.startswith("//"):
                gap.append(line)
            elif match := TYPE.match(line):
                name, parent = match.groups()
                if gap:
                    output += self.comment_lines([g for g in gap if g != "//"]) + [""]
                    gap = []
                if parent == "handle" and "---@class handle:userdata" not in output:
                    output.append("---@class handle:userdata")
                comment = (jass_to_lua.split_comment(raw)[1] or "").strip()
                output += [*self.declaration_doc(name, comment), f"---@class {name}:{parent}"]
                alias = self.lua_type(name)
                if alias != name and not self.alias_members(file, self.aliases[alias]):
                    output.append(f"---@alias {alias} {name}")
        return output

    def globals_section(self, file: str) -> list[str]:
        items = self.globals[file]
        closing = {}
        for name, alias in self.aliases.items():
            if members := self.alias_members(file, alias):
                closing[members[-1]["name"]] = name
        output = []
        for g in items:
            gap = g["gap"]
            while gap and gap[-1] == "//":
                gap = gap[:-1]
            output += self.comment_lines(gap)
            if gap and gap[-1].startswith("//") and not (output and output[-1] == ""):
                output.append("")
            output += [*self.declaration_doc(g["name"]), self.global_line(file, g)]
            if g["name"] in closing:
                output += self.alias_block(file, closing[g["name"]])
        # Collapse runs of blank lines.
        return [line for i, line in enumerate(output) if line or (i and output[i - 1])]

    def read_comments(self, file: str):
        """Split the comments above every function into its description and the rest."""
        source, records = self.jass[file]
        blizzard = not file.startswith("common")
        for name, record in records:
            line = int(record["file"].rsplit(":L", 1)[1]) - 1
            start = line
            while start and (not source[start - 1].strip() or source[start - 1].lstrip().startswith("//")):
                start -= 1
            aside, plain = split_comment_block([x.strip() for x in source[start:line]], not blizzard)
            # A bare title such as "Unit Weapon" heads a group of functions.
            if plain and len(plain) == 1 and not blizzard and re.fullmatch(r"[A-Z]\w+( [A-Z]\w+){0,2}", plain[0]) \
                    and not plain[0].startswith("EVENT_"):
                aside, plain = [*aside, "// " + plain[0]], []
            self.gaps[name] = aside
            self.comments[name] = plain

    def functions_section(self, file: str) -> list[str]:
        output = []
        for name, _ in self.jass[file][1]:
            aside = self.comment_lines(self.gaps[name])
            output += ["", *aside] if aside else []
            if self.functions[name]["kind"] == "function":
                output += ["", "-- " + "=" * 75]
            output += ["", *self.function_doc(name), *self.function_code(name)]
        return output

    def run(self):
        for file in FILES:
            self.read_comments(file)
        texts = {}
        for file, (game, _) in FILES.items():
            lines = [HEADER.format(source=f"{game} of Warcraft {self.args.game_version}" if game else HIDDEN_SOURCE),
                     *([] if game else HIDDEN_GLOBALS),
                     *self.types_section(file), "", *self.globals_section(file),
                     *self.functions_section(file)]
            texts[file] = "\n".join(lines) + "\n"
        refiner = refine_docs.Refiner(self, sys.modules[__name__], self.args.overrides)
        for file, text in refiner.run(texts, self.gui).items():
            (self.args.out / file).write_text(wrap_lists(text), encoding="utf-8", newline="\n")
        self.args.report.parent.mkdir(parents=True, exist_ok=True)
        self.args.report.write_text(
            json.dumps({k: report[k] for k in sorted(report)}, indent=1, ensure_ascii=False) + "\n",
            encoding="utf-8", newline="\n")
        for key in sorted(report):
            print(f"{len(report[key]):5} {key}")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--scripts", type=Path, default=ROOT / "src/scripts")
    parser.add_argument("--ui", type=Path, default=ROOT / "src/ui")
    parser.add_argument("--jassdoc", type=Path, default=ROOT / "src/jassdoc")
    parser.add_argument("--inheritance", type=Path, default=ROOT / "src/func_inheritance.json",
                        help="native -> wrapper pairs that share text although the wrapper is not a single call")
    parser.add_argument("--overrides", type=Path, default=ROOT / "src/override.lua")
    parser.add_argument("--game-version", default="3.0.1")
    parser.add_argument("--out", type=Path, default=ROOT / "api")
    parser.add_argument("--report", type=Path, default=ROOT / "generated/update_report.json")
    Generator(parser.parse_args()).run()


if __name__ == "__main__":
    main()
