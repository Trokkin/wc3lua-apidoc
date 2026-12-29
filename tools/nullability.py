"""Find parameters and results that can be nil: where the game's own scripts pass, check or return null."""

from __future__ import annotations

import re

from jass_to_lua import lua_name
from lua_doc import DocComment
from overrides import Override
from sources import Function

# Null is only checked defensively there; it is not a normal result.
NOT_NULLABLE_RETURN = re.compile(r"Create")


def find_nullable(functions: dict[str, Function], docs: dict[str, DocComment], overrides: dict[str, Override],
                  can_be_nil: list[str]) -> tuple[dict, dict]:
    """{(function, parameter): reason}, {function: reason}."""
    params, returns = {}, {}
    for name, comment in docs.items():
        for line in comment.annotations:
            if match := re.match(r"---@param (\w+) \w+\?", line):
                params[name, match[1]] = "generated"
            elif match := re.match(r"---@param (\w+) \w+ = `nil`", line):
                params[name, match[1]] = "nil by default"
    returns |= dict.fromkeys(can_be_nil, "listed in the overrides")
    for name, override in overrides.items():
        for param, (type_, _) in override.params.items():
            if type_.endswith("?"):
                params[name, param] = "override"
        if override.returns and override.returns[0].endswith("?"):
            returns[name] = "override"
    parameters = {n: [lua_name(p) for p in r.names] for n, r in functions.items()}
    for name, function in functions.items():
        body = function.code
        for p in function.parameters:
            if p.type == "boolexpr" and p.name == "filter":
                params.setdefault((name, p.name), "optional filter")
            if re.search(rf"\b{p.name}\s*[!=]=\s*null\b", body):
                params.setdefault((name, p.name), "checked for null in its body")
        for callee, arguments in function.calls:
            for own, argument in zip(parameters[callee], arguments):
                if argument == "null":
                    params.setdefault((callee, own), f"{name} passes null")
        if re.search(r"\breturn\s+null\b", body):
            returns.setdefault(name, "returns null")
        for variable in re.findall(r"\breturn\s+(\w+)\s*$", body, re.M):
            if re.search(rf"\b(set|local\s+\w+)\s+{variable}\s*=\s*null\b", body):
                returns.setdefault(name, f"returns {variable}, initially null")
        for callee, _ in function.calls:
            if NOT_NULLABLE_RETURN.search(callee) or functions[callee].returns in (
                    "integer", "real", "boolean", "string"):  # a null string is "" in Lua
                continue
            stored = re.findall(rf"\b(?:set|local\s+\w+)\s+(\w+)\s*=\s*{callee}\s*\(", body)
            if (any(re.search(rf"\b{v}\s*[!=]=\s*null\b", body) for v in stored)
                    or re.search(rf"\b{callee}\s*\([^()]*(\([^()]*\)[^()]*)*\)\s*[!=]=\s*null\b", body)):
                returns.setdefault(callee, f"{name} checks it for null")
    inherit(functions, parameters, params, returns)
    return params, returns


def inherit(functions: dict[str, Function], parameters: dict[str, list[str]], params: dict, returns: dict):
    """Wrappers can take or return nil as well, if the value goes nowhere else."""
    changed = True
    while changed:
        changed = False
        for name, function in functions.items():
            body = function.code
            for p in function.parameters:
                if (name, p.name) in params or not body or p.type in ("integer", "real", "boolean"):
                    continue
                targets = [(callee, own) for callee, arguments in function.calls
                           for own, argument in zip(parameters[callee], arguments) if argument == p.name]
                uses = len(re.findall(rf"\b{p.name}\b", body))
                if targets and uses == len(targets) and all(t in params for t in targets):
                    params[name, p.name] = f"passed to {targets[0][0]}"
                    changed = True
            match = re.fullmatch(r"\s*return\s+(\w+)\s*\(.*\)\s*", body)
            if name not in returns and match and match[1] in returns:
                returns[name] = f"returns {match[1]}"
                changed = True


def apply(functions: dict[str, Function], docs: dict[str, DocComment], overrides: dict[str, Override],
          can_be_nil: list[str], report: dict[str, list]):
    """Add `?` to the types."""
    params, returns = find_nullable(functions, docs, overrides, can_be_nil)
    for (name, param), reason in params.items():
        comment = docs[name]
        for i, line in enumerate(comment.annotations):
            if re.match(rf"---@param {param} \w+(?!\?)(\s|$)", line):
                comment.annotations[i] = re.sub(r"^(---@param \w+ \w+)", r"\1?", line)
                report["nullable_params"].append([name, param, reason])
    for name, reason in returns.items():
        comment = docs[name]
        for i, line in enumerate(comment.annotations):
            if re.match(r"---@return \w+(?!\?)(\s|$)", line):
                comment.annotations[i] = re.sub(r"^(---@return \w+)", r"\1?", line)
                report["nullable_returns"].append([name, reason])
