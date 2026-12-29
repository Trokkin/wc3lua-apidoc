from __future__ import annotations

import argparse
import csv
import io
import json
import re
import textwrap
from pathlib import Path
from typing import Any


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8-sig")


def add(grouped, name, source_type, record):
    grouped.setdefault(name, {"gui": [], "lua": [], "jass": []})[source_type].append(
        record
    )


def csv_fields(value: str) -> list[str]:
    # An empty RHS in TriggerData metadata (e.g. `_Foo_Defaults=`) is a
    # valid empty CSV value. csv.reader(StringIO("")) yields no rows, so
    # use a default instead of letting next() raise StopIteration.
    return next(
        csv.reader(io.StringIO(value), skipinitialspace=False),
        [],
    )


GUI_META = re.compile(r"^_([A-Za-z_]\w*)_([A-Za-z_]\w*)=(.*)$")
GUI_FUNCTION = re.compile(r"^([A-Za-z_]\w*)=(.*)$")
GUI_SECTION = re.compile(r"^\[([^]\r\n]+)\]$")
GUI_KINDS = {
    "TriggerEvents": "event",
    "TriggerConditions": "condition",
    "TriggerActions": "action",
    "TriggerCalls": "call",
}


def parse_gui(text: str, filename: str):
    lines = text.splitlines()
    records = {}
    order = []
    section = "condition"

    # First collect actual function declarations. TriggerData uses different
    # signature layouts for the four GUI function sections, so keep the section
    # (and derived kind) on every record and parse TriggerCalls specially.
    # Metadata keys are prefixed with the function name, so knowing the names
    # removes ambiguity when either the function or metadata key contains
    # underscores.
    for line_no, line in enumerate(lines, 1):
        section_match = GUI_SECTION.match(line.strip())
        if section_match:
            section = section_match.group(1)
            continue

        # Only these four TriggerData sections declare GUI functions. Other
        # sections also contain ordinary key=value lines and must not become
        # phantom functions in the collected API.
        kind = GUI_KINDS.get(section)
        if kind is None:
            continue

        function = GUI_FUNCTION.match(line)
        if not function or line.startswith("_"):
            continue

        name, value = function.groups()
        fields = csv_fields(value)

        # TriggerData may declare the same function both as an action and as a
        # call. The later declaration (the call, which carries the return type)
        # wins, matching how its metadata lines overwrite the earlier ones.
        repeated = name in records

        signature = {
            "raw": value,
            "version": fields[0] if fields else None,
        }

        if kind == "call":
            # TriggerCalls:
            #   0: first game version
            #   1: can be used in events (0/1)
            #   2: return type
            #   3+: parameter types
            signature.update(
                {
                    "can_be_used_in_events": fields[1] if len(fields) > 1 else None,
                    "return_type": fields[2] if len(fields) > 2 else None,
                    "parameter_types": fields[3:] if len(fields) > 3 else [],
                }
            )
        else:
            # TriggerEvents / TriggerConditions / TriggerActions:
            #   0: first game version
            #   1+: parameter types
            signature["parameter_types"] = fields[1:] if len(fields) > 1 else []

        records[name] = {
            "file": f"{filename}:L{line_no}",
            "section": section,
            "kind": kind,
            "signature": signature,
            "metadata": {},
            "raw_lines": [line],
        }
        if not repeated:
            order.append(name)

    # `_CreateUberSplatBJ_Defaults` belongs to `CreateUbersplatBJ`.
    names = {}
    for name in records:
        names.setdefault(name.lower(), name)

    # Then attach every _Function_Key=value line to the longest matching
    # function name. Unknown metadata keys are preserved verbatim.
    for line in lines:
        if not line.startswith("_") or "=" not in line:
            continue

        left, value = line[1:].split("=", 1)
        for end in reversed([i for i, char in enumerate(left) if char == "_"]):
            if name := names.get(left[:end].lower()):
                key = left[end + 1 :]
                metadata = records[name]["metadata"]
                if key == "Defaults" and key in metadata and "Limits" not in metadata:
                    # Blizzard sometimes labels the limits (two fields per
                    # parameter) as a second line of defaults.
                    types = records[name]["signature"]["parameter_types"]
                    if len(csv_fields(value)) == 2 * len(types):
                        key = "Limits"
                metadata[key] = value
                records[name]["raw_lines"].append(line)
                break

    result = []
    for name in order:
        record = records[name]
        record["raw"] = "\n".join(record.pop("raw_lines"))
        result.append((name, record))
    return result


def leading_lua_comments(lines: list[str], function_index):
    i = function_index - 1
    collected = []
    while i >= 0 and (lines[i].strip().startswith("--") or lines[i].strip() == ""):
        if not LUA_COMMENT_SPLITTER.match(lines[i]):
            collected.append(lines[i])
        i -= 1
    return "\n".join(reversed(collected))


LUA_COMMENT_SPLITTER = re.compile(r"^\s*-- =+$")
LUA_FUNCTION = re.compile(
    r"^function\s+([A-Za-z_]\w*(?:[.:][A-Za-z_]\w*)*)\s*\((.*?)\)\s*$"
)
LUA_FUNCTION_ONE_LINE = re.compile(
    r"^function\s+([A-Za-z_]\w*(?:[.:][A-Za-z_]\w*)*)\s*\((.*?)\)\s*(.*?)\s*end\s*$"
)


def parse_lua(text: str, filename: str):
    lines = text.splitlines()
    result = []
    i = 0

    while i < len(lines):
        one_line = LUA_FUNCTION_ONE_LINE.match(lines[i])
        if one_line:
            name, params, body = one_line.groups()
            record = {
                "file": filename,
                "line": i + 1,
                "parameters": [p.strip() for p in params.split(",") if p.strip()],
                "doc": leading_lua_comments(lines, i) or None,
                "body": body.strip(),
            }
            result.append((name, record))
            i += 1
            continue

        match = LUA_FUNCTION.match(lines[i])
        if not match:
            i += 1
            continue

        name, params = match.groups()
        start = i
        j = i + 1

        # Blizzard/Common Lua sources use an unindented `end` for top-level
        # functions. Nested block endings are indented.
        while j < len(lines) and not re.match(r"^end\s*(?:--.*)?$", lines[j]):
            j += 1

        body = textwrap.dedent("\n".join(lines[start + 1 : j])).strip()
        end = j + 1 if j < len(lines) else j

        record = {
            "file": f"{filename}:L{start+1}",
            "parameters": [p.strip() for p in params.split(",") if p.strip()],
            "doc": leading_lua_comments(lines, start) or None,
            "body": body,
        }
        result.append((name, record))
        i = end

    return result


JASS_PARAM = re.compile(r"([A-Za-z_]\w*)\s+([A-Za-z_]\w*)$")


def jass_params(raw: str):
    if raw.strip() == "nothing":
        return []

    result = []
    for part in raw.split(","):
        part = part.strip()
        match = JASS_PARAM.fullmatch(part)
        if match:
            type_name, name = match.groups()
            result.append({"type": type_name, "name": name})
        else:
            result.append({"raw": part})
    return result


def leading_jass_comments(lines, declaration_index):
    i = declaration_index - 1

    # Ignore blank spacing directly before the declaration.
    while i >= 0 and not lines[i].strip():
        i -= 1

    if i < 0:
        return ""

    start = i
    saw_comment = False
    in_block = False

    while start >= 0:
        stripped = lines[start].strip()

        if in_block:
            if stripped.startswith("/**") or stripped.startswith("/*"):
                in_block = False
                saw_comment = True
            start -= 1
            continue

        if stripped.endswith("*/"):
            in_block = True
            start -= 1
            continue

        if stripped.startswith("//"):
            saw_comment = True
            start -= 1
            continue

        if not stripped and saw_comment:
            start -= 1
            continue

        break

    if not saw_comment:
        return ""
    return "\n".join(lines[start + 1 : i + 1]).strip()


def extract_jass_doc(leading: str):
    match = re.search(r"/\*\*([\s\S]*?)\*/", leading)
    if not match:
        return None

    lines = []
    for line in match.group(1).splitlines():
        lines.append(re.sub(r"^\s*\* ?", "", line))
    return "\n".join(lines).strip()


def jass_tags(doc):
    tags = {}
    if not doc:
        return tags
    for line in doc.splitlines():
        match = re.match(r"^\s*@(\w+)\s*(.*)$", line)
        if match:
            key, value = match.groups()
            tags.setdefault(key, []).append(value)
    return tags


JASS_DECL = re.compile(
    r"^\s*(?:constant\s+)?(function|native)\s+([A-Za-z_]\w*)\s+takes\s+(.*?)\s+returns\s+([A-Za-z_]\w*)\s*(?://.*)?$"
)


def parse_jass(text: str, filename: str):
    lines = text.splitlines()
    result = []
    i = 0
    in_block = False

    while i < len(lines):
        # Doc comments contain JASS examples; those are not declarations.
        if in_block:
            in_block = "*/" not in lines[i]
            i += 1
            continue
        if lines[i].lstrip().startswith("/*"):
            in_block = "*/" not in lines[i]
            i += 1
            continue

        match = JASS_DECL.match(lines[i])
        if not match:
            i += 1
            continue

        kind, name, params_raw, returns = match.groups()
        start = i

        if kind == "function":
            j = i + 1
            while j < len(lines) and not re.match(r"^endfunction\s*$", lines[j]):
                j += 1
            if j < len(lines):
                j += 1
        else:
            j = i + 1

        leading = leading_jass_comments(lines, start)
        doc = extract_jass_doc(leading)
        leading = re.sub(r"/\*\*[\s\S]*?\*/", "", leading).strip()
        leading = re.sub(r"//=+(\n|$)", "", leading).strip()

        body = (
            textwrap.dedent("\n".join(lines[start + 1 : j - 1])).strip()
            if kind == "function"
            else None
        )

        record = {
            "file": f"{filename}:L{start+1}",
            "kind": kind,
            "parameters": jass_params(params_raw),
            "returns": returns,
            "doc": doc,
            "comments": leading or None,
            "tags": jass_tags(doc),
            "body": body,
        }
        result.append((name, record))
        i = j

    return result


def gui_parameter_names(record):
    parameters = record.get("metadata", {}).get("Parameters", "")
    names = re.findall(r"~([A-Za-z_]\w*)", parameters)

    # A placeholder can occur more than once in the display template.
    return list(dict.fromkeys(names))


def parse_gui_atom(value):
    if value is None or value == "_":
        return None

    value = value.strip()

    if re.fullmatch(r"-?\d+", value):
        return int(value)
    if re.fullmatch(r"-?(?:\d+\.\d*|\d*\.\d+)", value):
        return float(value)
    if value.lower() == "true":
        return True
    if value.lower() == "false":
        return False
    if len(value) >= 2 and value[0] == value[-1] == '"':
        return value[1:-1]

    return value


def gui_parameters(record):
    signature = record.get("signature") or {}
    types = signature.get("parameter_types", [])
    if len(types) == 1 and types[0].strip().lower() == "nothing":
        types = []
    names = gui_parameter_names(record)

    metadata = record.get("metadata", {})
    defaults = csv_fields(metadata["Defaults"]) if "Defaults" in metadata else []
    limits = csv_fields(metadata["Limits"]) if "Limits" in metadata else []

    result = []
    for i, type_name in enumerate(types):
        minimum = limits[i * 2] if i * 2 < len(limits) else None
        maximum = limits[i * 2 + 1] if i * 2 + 1 < len(limits) else None
        default = defaults[i] if i < len(defaults) else None

        result.append(
            {
                "name": names[i] if i < len(names) else None,
                "type": type_name or None,
                "default": parse_gui_atom(default),
                "minimum": parse_gui_atom(minimum),
                "maximum": parse_gui_atom(maximum),
            }
        )

    return result


def lua_param_docs(record):
    result = {}
    for line in (record.get("doc") or "").splitlines():
        match = re.match(
            r"^\s*---@param\s+([A-Za-z_]\w*)\s+(\S+)(?:\s+(.*))?$",
            line,
        )
        if match:
            name, type_name, description = match.groups()
            result[name] = {
                "type": type_name,
                "description": description or None,
            }
    return result


def lua_parameters(record):
    docs = lua_param_docs(record)
    return [
        {
            "name": name,
            "type": docs.get(name, {}).get("type"),
            "description": docs.get(name, {}).get("description"),
        }
        for name in record.get("parameters", [])
    ]


def jass_param_docs(record):
    doc = record.get("doc") or ""
    result = {}
    current = None

    for line in doc.splitlines():
        match = re.match(r"^\s*@param\s+([A-Za-z_]\w*)\s*(.*)$", line)
        if match:
            current, description = match.groups()
            result[current] = description.strip()
            continue

        if re.match(r"^\s*@\w+", line):
            current = None
            continue

        if current and line.strip():
            result[current] = (result[current] + " " + line.strip()).strip()

    return result


def normalized_parameters(function):
    gui = gui_parameters(function["gui"][0]) if function["gui"] else []
    lua = lua_parameters(function["lua"][0]) if function["lua"] else []

    jass = []
    if function["jass"]:
        record = function["jass"][0]
        descriptions = jass_param_docs(record)
        for param in record.get("parameters", []):
            if "name" not in param:
                jass.append(param)
                continue
            jass.append(
                {
                    "name": param["name"],
                    "type": param.get("type"),
                    "description": descriptions.get(param["name"]),
                }
            )

    count = max(len(gui), len(lua), len(jass))
    result = []

    for i in range(count):
        g = gui[i] if i < len(gui) else None
        l = lua[i] if i < len(lua) else None
        j = jass[i] if i < len(jass) else None

        # Lua is the runtime-facing signature, JASS is the strongest fallback.
        name = (l or {}).get("name") or (j or {}).get("name") or (g or {}).get("name")
        type_name = (
            (l or {}).get("type") or (j or {}).get("type") or (g or {}).get("type")
        )
        description = (j or {}).get("description") or (l or {}).get("description")

        result.append(
            {
                "name": name,
                "type": type_name,
                "description": description,
                "default": (g or {}).get("default"),
                "minimum": (g or {}).get("minimum"),
                "maximum": (g or {}).get("maximum"),
                "sources": {
                    "gui": g,
                    "lua": l,
                    "jass": j,
                },
            }
        )

    return result


def normalize(function):
    function["parameters"] = normalized_parameters(function)

    # JASS is authoritative when present. TriggerCalls also encode a return
    # type explicitly, so use it as a fallback for GUI-only functions.
    jass_returns = {
        record.get("returns") for record in function["jass"] if record.get("returns")
    }
    if len(jass_returns) == 1:
        function["return_type"] = next(iter(jass_returns))
    else:
        gui_returns = {
            (record.get("signature") or {}).get("return_type")
            for record in function["gui"]
            if (record.get("signature") or {}).get("return_type")
        }
        function["return_type"] = (
            next(iter(gui_returns)) if len(gui_returns) == 1 else None
        )

    return function


def strip_lua_comments(source):
    return "\n".join(re.sub(r"--.*$", "", line) for line in source.splitlines()).strip()


def split_call_arguments(source):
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


def single_lua_call(record):
    """
    Return the sole call made by a trivial Lua wrapper, or None.

    Accepted forms:
        Foo(a, b)
        return Foo(a, b)

    The closing parenthesis must belong to that call and nothing except an
    optional trailing semicolon may follow it. This deliberately rejects
    functions containing multiple statements or control flow.
    """
    body = strip_lua_comments(record.get("body") or "").strip()
    if not body:
        return None

    returns_result = False
    return_match = re.match(r"return\b", body)
    if return_match:
        returns_result = True
        body = body[return_match.end() :].lstrip()

    target_match = re.match(
        r"[A-Za-z_]\w*(?:[.:][A-Za-z_]\w*)*",
        body,
    )
    if not target_match:
        return None

    target = target_match.group(0)
    pos = target_match.end()
    while pos < len(body) and body[pos].isspace():
        pos += 1

    if pos >= len(body) or body[pos] != "(":
        return None

    open_paren = pos
    depth = 0
    quote = None
    escaped = False
    close_paren = None

    for pos in range(open_paren, len(body)):
        char = body[pos]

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
        elif char == "(":
            depth += 1
        elif char == ")":
            depth -= 1
            if depth == 0:
                close_paren = pos
                break
            if depth < 0:
                return None

    if close_paren is None or quote or depth != 0:
        return None

    # Anything after the first complete call means this is not a trivial
    # wrapper. A single trailing semicolon is only statement punctuation.
    tail = body[close_paren + 1 :]
    if not re.fullmatch(r"\s*;?\s*", tail):
        return None

    arguments = body[open_paren + 1 : close_paren]
    return {
        "target": target,
        "returns_result": returns_result,
        "arguments": split_call_arguments(arguments),
    }


def link_wrappers(grouped):
    """
    Build wrapper -> target and target -> wrapper links from trivial Lua calls.

    argument_map[n] is the wrapper parameter index supplying target argument n.
    Non-trivial expressions/constants are represented as None.
    """
    for wrapper_name, function in grouped.items():
        function["forwards_to"] = None
        function["wrapped_by"] = []

        if not function["lua"]:
            continue

        call = single_lua_call(function["lua"][0])
        if not call:
            continue

        wrapper_params = [param.get("name") for param in function.get("parameters", [])]
        argument_map = [
            wrapper_params.index(argument) if argument in wrapper_params else None
            for argument in call["arguments"]
        ]

        call["argument_map"] = argument_map
        call["resolved"] = call["target"] in grouped
        function["forwards_to"] = call

    for wrapper_name, function in grouped.items():
        call = function.get("forwards_to")
        if not call or not call["resolved"]:
            continue

        grouped[call["target"]]["wrapped_by"].append(
            {
                "name": wrapper_name,
                "returns_result": call["returns_result"],
                "arguments": call["arguments"],
                "argument_map": call["argument_map"],
            }
        )

    return grouped


def collect(gui_files, lua_files, jass_files):
    grouped = {}

    for path in gui_files:
        for name, record in parse_gui(read(path), str(path)):
            add(grouped, name, "gui", record)

    for path in lua_files:
        for name, record in parse_lua(read(path), str(path)):
            add(grouped, name, "lua", record)

    for path in jass_files:
        for name, record in parse_jass(read(path), str(path)):
            add(grouped, name, "jass", record)

    grouped = {name: normalize(function) for name, function in grouped.items()}
    grouped = link_wrappers(grouped)
    return dict(sorted(grouped.items(), key=lambda item: item[0].lower()))


def main():
    parser = argparse.ArgumentParser(
        description="Group GUI metadata, Lua and JASS declarations by function name."
    )
    parser.add_argument(
        "--gui",
        action="append",
        type=Path,
        default=[],
        help="TriggerData-style file; repeat for multiple files",
    )
    parser.add_argument(
        "--lua",
        action="append",
        type=Path,
        default=[],
        help="Lua source file; repeat for multiple files",
    )
    parser.add_argument(
        "--jass",
        action="append",
        type=Path,
        default=[],
        help="JASS source file; repeat for multiple files",
    )
    parser.add_argument("-o", "--output", type=Path, default=Path("functions.json"))
    args = parser.parse_args()

    data = collect(args.gui, args.lua, args.jass)
    args.output.write_text(
        json.dumps(data, indent=2, ensure_ascii=False),
        encoding="utf-8",
        newline="\n",
    )
    print(f"{len(data)} functions -> {args.output}")


if __name__ == "__main__":
    main()
