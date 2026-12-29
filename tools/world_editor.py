"""World Editor texts, defaults and limits of functions (`triggerdata.txt` and its strings)."""

from __future__ import annotations

import re
from collections import defaultdict
from pathlib import Path

import jass_to_lua
import sources
from jass_to_lua import PRIMITIVES
from lua_doc import prose, sentences
from overrides import Alias
from sources import Function, GuiEntry

RAWCODE_TYPES = {
    "unitcode", "itemcode", "abilcode", "buffcode", "destructablecode",
    "techcode", "doodadcode", "heroskillcode",
}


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


def format_limit(low: str, high: str) -> str:
    """`[0,)`: a missing end is open."""
    return f"{'[' if low else '('}{low},{high}{']' if high else ')'}" if low or high else ""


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
    def __init__(self, triggerdata: Path, triggerstrings: Path, editorstrings: Path, report: dict[str, list]):
        self.report = report
        text = sources.read(triggerdata)
        self.functions: dict[str, GuiEntry] = {}
        self.variants = defaultdict(list)  # script function -> all its World Editor entries
        for entry in sources.parse_gui(text):
            script = entry.metadata.get("ScriptName", "").strip() or entry.name
            self.variants[script].append(entry)
            # An entry named after the function itself beats an alias entry.
            if entry.name == script or script not in self.functions:
                self.functions[script] = entry
        self.scripts = {entry.name: script for script, entry in self.functions.items()}
        self.strings = strings = dict(re.findall(r"^(WESTRING_\w+)=(.*?)\s*$", sources.read(editorstrings), re.M))
        self.presets = {}
        self.values = defaultdict(list)  # World Editor type -> [(value, caption)] of its drop-down list
        self.type_names = {}  # World Editor type -> alias
        self.captions = {}  # constant -> its name in the drop-down lists of the World Editor
        section = None
        for line in text.splitlines():
            if line.startswith("["):
                section = line.strip()
            elif section == "[TriggerParams]" and (match := re.match(r"(\w+)=(.*)", line)):
                fields = sources.csv_fields(match[2])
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
        for line in sources.read(triggerstrings).splitlines():
            if match := re.match(r"(\w+)Hint=(.*)$", line):
                hint = match[2].strip().strip('",. ')  # often ends in `.",".`
                hint += "." if match[2].rstrip('", ').endswith(".") else ""
                self.hints[match[1]] = re.sub(r"\s+", " ", hint)

    def name_types(self, aliases: dict[str, Alias], constants: list[str]):
        """Find the alias of every World Editor type: the one having all its values."""
        for name, alias in aliases.items():
            if editor := alias.editor:
                if editor not in self.values:
                    raise SystemExit(f"alias {name}: no World Editor type {editor}")
                for value, caption in self.values[editor]:
                    value = f"FourCC {value}" if value.startswith("'") else quote(value.strip("`"))
                    alias.members.append(f"---| `{value}` # {caption}")
                self.type_names[editor] = name
                continue
            if alias.pattern:
                known = {c for c in constants if re.fullmatch(alias.pattern, c)}
            else:
                known = set(re.findall(r"\bbj_\w+", " ".join(alias.members)))
            for editor, values in self.values.items():
                if known.issuperset(value for value, _ in values):
                    self.type_names.setdefault(editor, name)

    @staticmethod
    def template(entry: GuiEntry) -> tuple[str, list[str]]:
        """Rendered display text and its placeholder names in order."""
        names, output = [], ""
        for field in entry.fields("Parameters"):
            # Blizzard's quoting is often broken, e.g. `" to "~On/Off`.
            field = field.replace("`", "").rstrip('"')
            before, tilde, placeholder = field.partition("~")
            output += before
            if tilde:
                names.append(placeholder.rstrip('".').strip())
                output += f"`{names[-1]}`" + ("." if placeholder.endswith(".") else "")
        return re.sub(r"\s+", " ", output).strip().strip(",").strip(), names

    def title(self, name: str) -> list[str]:
        entry = self.functions.get(name)
        if not entry:
            return []
        display = entry.metadata.get("DisplayName", "").strip().strip('"')
        text, _ = self.template(entry)
        if not display or not text:
            return []
        return prose(f"'{display}' - {text}")

    def hint(self, name: str) -> list[str]:
        if name not in self.functions:
            return []
        hint = self.hints.get(self.functions[name].name, "")
        for other in self.variants[name]:
            for sentence in sentences(self.hints.get(other.name, "")):
                if sentence not in hint and "in the main display" not in sentence:
                    hint = f"{hint} {sentence}".strip()
        return prose(hint) if hint else []

    def limits(self, name: str) -> list[str]:
        """Limits of a function; the widest ones if several entries share it."""
        entry = self.functions[name]
        result = [x.strip() for x in entry.fields("Limits")]
        number = re.compile(r"-?[\d.]+")
        for other in self.variants[name]:
            limits = [x.strip() for x in other.fields("Limits")]
            if len(other.parameter_types) != len(entry.parameter_types) or len(limits) != len(result):
                continue
            for i, (a, b) in enumerate(zip(result, limits)):
                if number.fullmatch(a) and number.fullmatch(b):
                    result[i] = (max if i % 2 else min)(a, b, key=float)
        return result

    def default(self, value: str, type_: str, jass_type: str, functions: dict[str, Function]) -> str | None:
        """A default of triggerdata.txt as a Lua expression."""
        value = value.strip()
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
            if (functions[script].returns in PRIMITIVES) != (jass_type in PRIMITIVES) and jass_type != "code":
                return None
            return script if functions[script].parameters else f"{script}()"
        if jass_type == "string":
            return quote(self.strings.get(value, value).strip('"'))
        if type_ in RAWCODE_TYPES and re.fullmatch(r"\w{4}", value):
            return f"FourCC '{value}'"
        if re.fullmatch(r"-?[\d.]+", value):
            return value
        return None

    def parameters(self, name: str, function: Function, functions: dict[str, Function]) -> list[dict]:
        """GUI info aligned with JASS parameters ([] when it cannot be aligned)."""
        entry = self.functions.get(name)
        if not entry:
            return []
        types = [t.strip() for t in entry.parameter_types]
        types = [t for t in types if t and t != "nothing"]
        defaults = entry.fields("Defaults")
        limits = self.limits(name)
        _, names = self.template(entry)
        offset = 1 if entry.kind == "event" else 0
        expected = function.parameters
        if "code" not in types and len(types) + offset < len(expected):
            # The action of "Pick every ... and do" is not listed.
            expected = [p for p in expected if p.type != "code"]
        if len(types) + offset != len(expected):
            if types:
                self.report["gui_parameters_not_aligned"].append(name)
            return []
        result = [{}] * offset
        for i, (type_, target) in enumerate(zip(types, expected[offset:])):
            low, high = ("" if x == "_" else x for x in (*limits[2 * i:2 * i + 2], "", "")[:2])
            if target.type not in ("integer", "real", "string"):
                low = high = ""  # one parameter off
            result.append({
                "default": self.default(defaults[i] if i < len(defaults) else "", type_, target.type, functions),
                "limit": format_limit(low, high),
                "type": self.type_names.get(type_) if target.type in ("integer", "string") else None,
                "label": names[i] if len(names) == len(types) else None,
            })
        aligned = iter(result)
        return [next(aligned) if p in expected else {} for p in function.parameters]
