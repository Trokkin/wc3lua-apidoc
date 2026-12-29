"""Readers of the source files: JASS scripts, jassdoc and TriggerData."""

from __future__ import annotations

import csv
import re
import textwrap
from dataclasses import dataclass, field
from functools import cached_property
from pathlib import Path

import jass_to_lua

# The rest of common.ai only works in AI scripts.
AI_NATIVES = ["UnitAlive", "GetUnitGoldCost", "GetUnitWoodCost", "GetUnitBuildTime", "GetPlayerUnitTypeCount"]
LUA_HELPERS = ["FourCC", "__jarray"]


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8-sig")


# ---------------------------------------------------------------- TriggerData

GUI_FUNCTION = re.compile(r"^([A-Za-z]\w*)=(.*)$")
GUI_SECTION = re.compile(r"^\[([^]]+)\]$")
# Section -> (kind, index of the first parameter type). The fields before it are the
# game version and, for calls, whether events can use it and the return type.
GUI_KINDS = {
    "TriggerEvents": ("event", 1),
    "TriggerConditions": ("condition", 1),
    "TriggerActions": ("action", 1),
    "TriggerCalls": ("call", 3),
}


@dataclass
class GuiEntry:
    """A function of the World Editor's trigger editor."""

    name: str
    kind: str
    parameter_types: list[str]
    metadata: dict[str, str] = field(default_factory=dict)  # `_Name_Key=value` lines

    def fields(self, key: str) -> list[str]:
        return csv_fields(self.metadata.get(key, ""))


def csv_fields(value: str) -> list[str]:
    return next(csv.reader([value]), [])


def parse_gui(text: str) -> list[GuiEntry]:
    lines = text.splitlines()
    entries: dict[str, GuiEntry] = {}
    section = None
    for line in lines:
        if match := GUI_SECTION.match(line.strip()):
            section = match[1]
        elif section in GUI_KINDS and (match := GUI_FUNCTION.match(line)):
            # The same function may be both an action and a call: the later one wins,
            # just as its metadata lines overwrite the earlier ones.
            name, value = match.groups()
            kind, first = GUI_KINDS[section]
            entries[name] = GuiEntry(name, kind, csv_fields(value)[first:])

    # `_CreateUberSplatBJ_Defaults` belongs to `CreateUbersplatBJ`.
    names: dict[str, str] = {}
    for name in entries:
        names.setdefault(name.lower(), name)

    for line in lines:
        if not line.startswith("_") or "=" not in line:
            continue
        left, value = line[1:].split("=", 1)
        # Both names and keys may contain underscores: the longest known name wins.
        for end in reversed([i for i, char in enumerate(left) if char == "_"]):
            if name := names.get(left[:end].lower()):
                key, entry = left[end + 1:], entries[name]
                if key == "Defaults" and key in entry.metadata and "Limits" not in entry.metadata:
                    # Blizzard sometimes labels the limits (two fields per
                    # parameter) as a second line of defaults.
                    if len(csv_fields(value)) == 2 * len(entry.parameter_types):
                        key = "Limits"
                entry.metadata[key] = value
                break
    return list(entries.values())


# ----------------------------------------------------------------------- JASS

@dataclass
class Param:
    type: str
    name: str


@dataclass
class Function:
    kind: str  # native or function
    parameters: list[Param]
    returns: str
    line: int  # index of its declaration
    body: str = ""
    calls: list[tuple[str, list[str]]] = field(default_factory=list)  # (known function, arguments)

    @cached_property
    def code(self) -> str:
        """The body without comments."""
        return re.sub(r"//[^\n]*", "", self.body)

    @cached_property
    def statements(self) -> list[str]:
        return [line.strip() for line in self.code.splitlines() if line.strip()]

    @property
    def is_native(self) -> bool:
        return self.kind == "native"

    @property
    def names(self) -> list[str]:
        return [p.name for p in self.parameters]


@dataclass
class Global:
    name: str
    type: str
    array: bool
    value: str | None
    gap: list[str]  # blank and comment lines above
    comment: str | None


JASS_DECL = re.compile(
    r"^\s*(?:constant\s+)?(function|native)\s+(\w+)\s+takes\s+(.*?)\s+returns\s+(\w+)\s*(?://.*)?$"
)


def parse_params(raw: str) -> list[Param]:
    return [] if raw.strip() == "nothing" else [Param(*part.split()) for part in raw.split(",")]


def parse_jass(text: str) -> dict[str, Function]:
    lines = text.splitlines()
    result = {}
    in_block = False
    for i, line in enumerate(lines):
        # Doc comments contain JASS examples; those are not declarations.
        if in_block or line.lstrip().startswith("/*"):
            in_block = "*/" not in line
        elif match := JASS_DECL.match(line):
            kind, name, params, returns = match.groups()
            result[name] = Function(kind, parse_params(params), returns, i)
            if kind == "function":
                stop = next(j for j in range(i, len(lines)) if lines[j].rstrip() == "endfunction")
                result[name].body = textwrap.dedent("\n".join(lines[i + 1:stop])).strip()
    return result


def split_call_arguments(source: str) -> list[str]:
    source = source.strip()
    if not source:
        return []

    args = []
    start = 0
    depth = 0
    quote = None
    escaped = False

    for i, char in enumerate(source):
        if quote:
            if escaped:
                escaped = False
            elif char == "\\":
                escaped = True
            elif char == quote:
                quote = None
            continue

        if char in ("'", '"'):
            quote = char
        elif char in "([{":
            depth += 1
        elif char in ")]}":
            depth -= 1
        elif char == "," and depth == 0:
            args.append(source[start:i].strip())
            start = i + 1

    args.append(source[start:].strip())
    return args


def find_calls(code: str):
    """(callee, arguments) of every call in JASS code without comments; `if (` looks like one, too."""
    for match in re.finditer(r"\b([A-Za-z_]\w*)\s*\(", code):
        depth, quoted = 0, False
        for end in range(match.end() - 1, len(code)):
            if code[end] == '"' and code[end - 1] != "\\":
                quoted = not quoted
            if quoted:
                continue
            depth += (code[end] == "(") - (code[end] == ")")
            if depth == 0:
                break
        yield match[1], split_call_arguments(code[match.end():end])


GLOBAL = re.compile(
    r"^\s*(?:constant\s+)?(\w+)\s+(array\s+)?(\w+)\s*(?:=\s*(.*?))?\s*$"
)
TYPE = re.compile(r"^type\s+(\w+)\s+extends\s+(\w+)")


def parse_globals(text: str) -> list[Global]:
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
            result.append(Global(name, type_, bool(array), value, gap, comment))
            gap = []
    return result


# -------------------------------------------------------------------- jassdoc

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
    lua = read(jassdoc / "extra-lua/luahelper.lua")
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
        text = read(jassdoc / file)
        found = {name: line for line, name in re.findall(r"^[ \t]*(native\s+(\w+)\s+takes[^/\n]*)", text, re.M)}
        for name in chosen or found:
            declarations.append(found[name].strip())
            origin[name] = kind
        docs |= {n: d for n, d in parse_docs(text).items() if n in origin}
    return "\n".join(declarations) + "\n", docs, origin
