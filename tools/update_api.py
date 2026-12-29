"""Build api/common.lua, api/Blizzard.lua and api/HiddenNatives.lua.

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
import json
import re
from collections import defaultdict
from pathlib import Path

import jass_to_lua
import refine_docs
import sources
from jass_to_lua import PRIMITIVES
from lua_doc import DocComment, doc_blocks, join_blocks, prose, sentences, split_paragraphs, split_units, wrap_lists
from overrides import Alias, read_aliases
from sources import TYPE, Function, Global, parse_docs, parse_jassdoc
from world_editor import CALCULATION, Gui, calculate, format_limit

ROOT = Path(__file__).resolve().parent.parent
FILES = {
    # lua file: (game script, jassdoc file)
    "common.lua": ("common.j", "common.j"),
    "Blizzard.lua": ("blizzard.j", "Blizzard.j"),
    "HiddenNatives.lua": (None, None),  # see hidden_sources
}
BLZ_TWINS = {"UnitHasAnyItemEquiped": "BlzUnitHasAnyItemEquipped"}  # typo fixed in-game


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
        self.report: dict[str, list] = defaultdict(list)
        self.docs: dict[str, str] = {}  # jassdoc
        self.scripts: dict[str, list[str]] = {}  # file -> lines of its game script
        self.declarations: dict[str, dict[str, Function]] = {}
        self.functions: dict[str, Function] = {}
        self.globals: dict[str, list[Global]] = {}
        self.origin: dict[str, str] = {}
        for lua, (game, jassdoc) in FILES.items():
            if game:
                text, docs = sources.read(args.scripts / game), parse_docs(sources.read(args.jassdoc / jassdoc))
            else:
                text, docs, self.origin = sources.hidden_sources(args.jassdoc)
            # blizzard.j replaces two hidden natives with its own functions.
            self.docs |= {n: d for n, d in docs.items() if n not in self.functions}
            self.declarations[lua] = {n: f for n, f in sources.parse_jass(text).items() if n not in self.functions}
            self.functions |= self.declarations[lua]
            self.scripts[lua] = text.splitlines()
            self.globals[lua] = sources.parse_globals(text)
        for function in self.functions.values():
            function.calls = [c for c in sources.find_calls(function.code) if c[0] in self.functions]
        self.types = {n: f.returns for n, f in self.functions.items()}
        self.types |= {g.name: g.type for gs in self.globals.values() for g in gs}
        self.declared = {"handle"} | {g.name for gs in self.globals.values() for g in gs} | {
            m[1] for lines in self.scripts.values() for line in lines if (m := TYPE.match(line))}
        self.gui = Gui(args.ui / "triggerdata.txt", args.ui / "en_us/triggerstrings.txt",
                       args.ui / "en_us/worldeditstrings.txt", self.report)
        self.aliases = read_aliases(args.overrides)
        named = {a.type for a in self.aliases.values()}
        self.aliases |= {name: Alias(type_) for type_, name in self.camel_case_types().items() if type_ not in named}
        self.gui.name_types(self.aliases, [g.name for gs in self.globals.values() for g in gs])
        self.lua_types = {a.type: name for name, a in self.aliases.items()
                          if not a.members and not a.pattern} | PRIMITIVES
        self.comments: dict[str, list[str]] = {}
        self.gaps: dict[str, list[str]] = {}
        self.wrappers = json.loads(args.inheritance.read_text(encoding="utf-8"))  # native -> wrapper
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
        self.pairs = defaultdict(set)
        for native, wrapper in self.wrappers.items():
            self.pairs[native].add(wrapper)
            self.pairs[wrapper].add(native)
        for name, function in self.functions.items():
            for callee, arguments in function.calls:
                single = len(function.statements) == 1 and callee == function.calls[0][0]
                if callee == name or not single and self.wrappers.get(callee) != name:
                    continue
                theirs = self.functions[callee].names
                mapping = {a: t for a, t in zip(arguments, theirs) if a in function.names}
                links[name].append((callee, mapping))
                links[callee].append((name, {t: a for a, t in mapping.items()}))
        # jassdoc declares unprefixed 3.0.0 natives deprecated in favour of an
        # identical Blz- native; that one shares the GUI text.
        self.twins = defaultdict(list)
        for name, function in self.functions.items():
            twin = BLZ_TWINS.get(name, "Blz" + name)
            if "Use the Blz- prefixed native" not in self.docs.get(name, "") or twin not in self.functions:
                continue
            ours, theirs = function.parameters, self.functions[twin].parameters
            if [p.type for p in ours] == [p.type for p in theirs]:
                pair = (name, {b.name: a.name for a, b in zip(ours, theirs)})
                links[twin].append(pair)
                self.twins[twin].append(pair)
        return links

    def wrapped_native(self, name: str) -> str | None:
        """The native that `name` calls with its own parameters, doing nothing else.

        Storing the result or a parameter in `bj_last*` does not count: it only makes
        up for the lack of local variables in GUI. Such a wrapper shows only its own
        documentation; everything else belongs to the native.
        """
        ours = self.functions[name].names
        code = [line for line in self.functions[name].statements if not re.fullmatch(
            rf"return bj_last\w+|set bj_last\w+\s*=\s*({'|'.join(ours) or '(?!)'})", line)]
        if len(code) != 1:
            return None
        match = re.fullmatch(r"(?:call|return|set bj_last\w+\s*=)\s*(\w+)\s*\(([^()]*)\)", code[0])
        if not match or match[1] not in self.functions or not self.functions[match[1]].is_native:
            return None
        if parse_jassdoc(self.docs.get(match[1], ""))["text"].startswith("Deprecated"):
            return None
        return match[1] if sorted(sources.split_call_arguments(match[2])) == sorted(ours) else None

    def find_constant_users(self) -> dict[str, list[tuple[str, bool]]]:
        """Constant of common.j -> [(function of blizzard.j built around it, is it a single call)].

        Functions doing several things are left out unless they are short World Editor
        actions: they only happen to use the constant.
        """
        constants = {g.name for file, items in self.globals.items() if file.startswith("common") for g in items
                     if g.type not in PRIMITIVES}
        users = defaultdict(list)
        for name, function in self.functions.items():
            if not function.body or re.match(r"(Melee|Init|Perform)[A-Z]|\w+Enum$", name):
                continue
            body = re.sub(r'//[^\n]*|"[^"]*"', "", function.body)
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
        def apply(value: str) -> str:
            return re.sub(rf"\b{own}\b", lambda _: value, jass_to_lua.expression(argument, self.types))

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
                found["limit"] = format_limit(low, high)
        return found

    def share_editor_info(self) -> dict[str, dict[str, dict]]:
        """World Editor type, default, limit and label of every parameter.

        A function without an editor entry takes them from its callers and callees.
        """
        infos = {}
        for name, function in self.functions.items():
            gui = self.gui.parameters(name, function, self.functions)
            infos[name] = {p.name: {k: v for k, v in (gui[i] if gui else {}).items() if v}
                           for i, p in enumerate(function.parameters)}
        own_entry = {name for name, info in infos.items() if any(info.values())}
        edges, passed = [], defaultdict(list)
        for name, function in self.functions.items():
            for callee, arguments in function.calls:
                if callee == name or CALCULATION.fullmatch(callee):
                    continue
                for argument, p in zip(arguments, self.functions[callee].parameters):
                    used = [own for own in infos[name] if re.search(rf"\b{own}\b", argument)]
                    if len(used) == 1:
                        edges.append((infos[name][used[0]], used[0], argument, infos[callee][p.name],
                                      callee in own_entry and name not in own_entry))
                    elif re.fullmatch(r"true|false|null|(bj_)?[A-Z][A-Z0-9_]+|-?[\d.]+|\"\"", argument):
                        passed[callee, p.name].append(argument)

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
                    one, other = infos[twin][ours], infos[name][their]
                    one.update(other | one)
                    other.update(one | other)
        # What the game itself passes: `filter = nil`, `whichState = UNIT_STATE_LIFE`.
        for (name, own), values in passed.items():
            # Several different numbers are just examples.
            if len(set(values)) == 1 or not re.match(r"bj_|[-\d.]", values[0]):
                default = calculate(values[0]) or jass_to_lua.expression(values[0], self.types)
                infos[name][own].setdefault("default", default)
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
            for sentence in sentences(text[label.end():] if label else text):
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
        function = self.functions[name]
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
            if function.is_native and not self.functions[other].is_native:
                for i, block in enumerate(other_blocks):
                    text = " ".join(line[4:] for line in block)
                    if re.search(OF_WRAPPER_ONLY, text):
                        other_blocks[i] = prose(" ".join(
                            s for s in sentences(text) if not re.search(OF_WRAPPER_ONLY, s)))
                other_blocks = [b for b in other_blocks if b]
            if not titled and self.gui.title(other) and not inherited:
                blocks = other_blocks[:1] + blocks
                other_blocks = other_blocks[1:]
                top += 1
            if not self.functions[other].is_native:
                # What the game says about the wrapper goes above the jassdoc text.
                jassdoc = self.extract_see([u for block in doc_blocks(other_doc) for u in split_units(block)])[0]
                game = [b for b in other_blocks if b not in jassdoc]
                blocks[top:top] = game
                top += len(game)
                other_blocks = [b for b in other_blocks if b in jassdoc]
            inherited += other_blocks
        comment = DocComment([])
        for block in [*blocks, *inherited]:
            if not comment.contains(block):
                comment.insert_by_kind(block)
        output = join_blocks(comment.paragraphs)
        if see:
            output += (["---"] if output else []) + see
        if deprecated:
            output.append("---@deprecated")
        output += self.parameter_lines(name, function, doc)
        if function.returns != "nothing":
            output.append(f"---@return {self.lua_type(function.returns)}")
        if not comment.described:
            self.report["without_description"].append(name)
        return output

    def paired_hint(self, name: str) -> list[str]:
        """World Editor hint of the wrapper that func_inheritance.json pairs with `name`."""
        for wrapper in sorted(self.pairs[name]):
            hint = " ".join(line[4:] for line in self.gui.hint(wrapper))
            if kept := [s for s in sentences(hint) if s and not NOT_OF_NATIVE.search(s)]:
                return prose(" ".join(kept))
        return []

    def forwarded_text(self, name: str, own: str, seen: tuple = ()) -> str | None:
        """jassdoc text of a parameter that a function doing several things passes on.

        Only if all functions receiving it agree. What players, units and places are used for
        differs too much from one function to another, and `Target unit.` says nothing.
        """
        function = self.functions[name]
        type_ = next(p.type for p in function.parameters if p.name == own)
        if (name in self.simple and not seen) or name in seen or type_ in ("player", "unit", "rect", "location"):
            return None
        texts = set()
        for callee, arguments in function.calls:
            if CALCULATION.fullmatch(callee):
                continue
            described = parse_jassdoc(self.docs.get(callee, ""))["params"]
            for argument, p in zip(arguments, self.functions[callee].parameters):
                if argument == own and p.type == type_:
                    texts.add(described.get(p.name) or self.forwarded_text(callee, p.name, (*seen, name)))
        texts = {t for t in texts if t and not re.fullmatch(r"(the )?(target|which|new) \w+\.?", t.lower())}
        return texts.pop() if len(texts) == 1 else None

    def parameter_lines(self, name: str, function: Function, doc: dict) -> list[str]:
        infos = self.editor_info[name]
        texts = {p.name: doc["params"].get(p.name) for p in function.parameters}
        for other, mapping in self.links.get(name, []) if name not in self.simple else []:
            other_texts = parse_jassdoc(self.docs.get(other, ""))["params"]
            for ours, their in mapping.items():
                texts[ours] = texts[ours] or other_texts.get(their)
        lines = []
        for p in function.parameters:
            info = infos[p.name]
            parts = [f"---@param {jass_to_lua.lua_name(p.name)} {info.get('type') or self.lua_type(p.type)}"]
            spec = ", ".join(filter(None, [
                f"= `{info['default']}`" if info.get("default") else None,
                f"lim: `{info['limit']}`" if info.get("limit") else None]))
            if spec:
                parts.append(spec + ".")
            label = info.get("label") or ""
            if label.lower() == p.name.lower():
                label = ""
            text = texts[p.name] or self.forwarded_text(name, p.name) or label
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
        function = self.functions[name]
        arguments = ", ".join(jass_to_lua.lua_name(p.name) for p in function.parameters)
        if function.is_native:
            return [f"function {name}({arguments}) end\t-- ({self.origin.get(name, 'native')})"]
        parameters = {p.name: p.type for p in function.parameters}
        body = jass_to_lua.body(function.body, parameters, self.types)
        return [f"function {name}({arguments})", *body, "end"]

    def global_line(self, file: str, g: Global) -> str:
        type_ = self.lua_type(g.type)
        space = "\t" if file.startswith("common") else " "
        if g.array:
            return f"{g.name} = {{}}{space}---@type {{ [integer]: {type_} }}"
        if g.value is None:
            return f"-- {g.name}\t---@type {type_}"
        tail = f"\t-- {g.comment}" if g.comment else ""
        return f"{g.name} = {jass_to_lua.expression(g.value, self.types)}{space}---@type {type_}{tail}"

    def alias_block(self, file: str, name: str) -> list[str]:
        """`---@alias` listing all constants of its type (or matching its pattern)."""
        alias = self.aliases[name]
        members = self.alias_members(file, alias)
        lines = [alias.head(name)]
        for g in members:
            value = jass_to_lua.expression(g.value, self.types)
            if inner := re.fullmatch(r"\w+\((.*)\)", value):
                value = inner[1]
            if rawcode := re.fullmatch(r"FourCC\((.*)\)", value):
                value = rawcode[1]
            lines.append(f"---| `{g.name}` # {value}" if file.startswith("common") else f"---| {value} # {g.name}")
        return lines

    def alias_members(self, file: str, alias: Alias) -> list[Global]:
        """Constants of the alias; every alias belongs to the first file that has any."""
        if alias.members:
            return []
        for other in FILES:
            found = [g for g in self.globals[other] if g.value is not None and not g.array and (
                re.fullmatch(alias.pattern, g.name) if alias.pattern else g.type == alias.type)]
            if found:
                return found if other == file else []
        return []

    # ---- output

    @staticmethod
    def comment_lines(gap: list[str]) -> list[str]:
        return [("-- " + c[2:]).rstrip() if c else "" for c in gap]

    def types_section(self, file: str) -> list[str]:
        output, gap = [], []
        for raw in self.scripts[file]:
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
                closing[members[-1].name] = name
        output = []
        for g in items:
            gap = g.gap
            while gap and gap[-1] == "//":
                gap = gap[:-1]
            output += self.comment_lines(gap)
            if gap and gap[-1].startswith("//") and not (output and output[-1] == ""):
                output.append("")
            output += [*self.declaration_doc(g.name), self.global_line(file, g)]
            if g.name in closing:
                output += self.alias_block(file, closing[g.name])
        # Collapse runs of blank lines.
        return [line for i, line in enumerate(output) if line or (i and output[i - 1])]

    def read_comments(self, file: str):
        """Split the comments above every function into its description and the rest."""
        source = self.scripts[file]
        blizzard = not file.startswith("common")
        for name, function in self.declarations[file].items():
            start = line = function.line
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
        for name in self.declarations[file]:
            aside = self.comment_lines(self.gaps[name])
            output += ["", *aside] if aside else []
            if not self.functions[name].is_native:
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
        for file, text in refine_docs.Refiner(self, self.args.overrides).run(texts).items():
            (self.args.out / file).write_text(wrap_lists(text), encoding="utf-8", newline="\n")
        self.args.report.parent.mkdir(parents=True, exist_ok=True)
        self.args.report.write_text(
            json.dumps(dict(sorted(self.report.items())), indent=1, ensure_ascii=False) + "\n",
            encoding="utf-8", newline="\n")
        for key, entries in sorted(self.report.items()):
            print(f"{len(entries):5} {key}")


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
