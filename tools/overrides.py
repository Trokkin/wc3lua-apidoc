"""Manual corrections of src/override.lua."""

from __future__ import annotations

import fnmatch
import re
from dataclasses import dataclass, field
from pathlib import Path

import sources
from jass_to_lua import lua_name
from lua_doc import TITLE, DocComment, LuaDoc, merge_param, plain, prose, split_paragraphs
from sources import Function


@dataclass
class Alias:
    type: str | None
    members: list[str] = field(default_factory=list)  # literal `---|` lines
    editor: str | None = None  # World Editor type whose values are the members
    pattern: str | None = None  # regex of the constants that are the members

    def head(self, name: str) -> str:
        return f"---@alias {name}" + (f" {self.type}" if self.type else "")


@dataclass
class Override:
    text: list[list[str]]
    params: dict[str, tuple[str, str]] = field(default_factory=dict)  # name -> (type, text)
    returns: tuple[str, str] | None = None
    omit: list[str] = field(default_factory=list)
    top: list[str] = field(default_factory=list)
    add: list[str] = field(default_factory=list)
    other: list[str] = field(default_factory=list)  # @see, @deprecated


def read_aliases(path: Path) -> dict[str, Alias]:
    """`---@alias name type [pattern | World Editor type]` of the overrides, with its literal members."""
    result, current = {}, None
    for line in sources.read(path).splitlines():
        if match := re.match(r"---@alias (\w+)(?: (\w+))?(?: (\w+\*?))?$", line):
            name, type_, source = match.groups()
            current = result[name] = Alias(type_)
            if source and source.endswith("*"):
                current.pattern = source.replace("*", r"\w+")
            else:
                current.editor = source
        elif current is not None and line.startswith("---|"):
            current.members.append(line)
        else:
            current = None
    return result


def read_nullable(path: Path, functions: dict[str, Function]) -> list[str]:
    """Functions listed with `---@nullable Name Prefix* ...`."""
    result = []
    for line in sources.read(path).splitlines():
        for pattern in line.split()[1:] if line.startswith("---@nullable ") else []:
            found = fnmatch.filter(functions, pattern)
            if not found:
                raise SystemExit(f"{path.name}: @nullable matches nothing: {pattern}")
            result += found
    return result


def read_overrides(path: Path, functions: dict[str, Function], declared: set[str]) -> dict[str, Override]:
    """`declared`: names of types and globals, whose text can be corrected as well."""
    result = {}
    # Editors wrap long signatures when formatting the file.
    text = re.sub(r"^function \w+\([^()]*\)\s*end\b", lambda m: re.sub(r"\s+", " ", m[0]),
                  sources.read(path), flags=re.M)
    doc = LuaDoc(text)
    names = re.findall(r"^function (\w+)", "\n".join(doc.lines), re.M)
    if repeated := {n for n in names if names.count(n) > 1}:
        raise SystemExit(f"{path.name}: declared twice: {', '.join(sorted(repeated))}")
    for name, index in [*doc.classes.items(), *doc.start.items()]:
        start, stop = doc.doc_range(index)
        comment = DocComment(doc.lines[start:stop])
        if name not in functions and name not in declared:
            raise SystemExit(f"{path.name}: unknown declaration {name}")
        override = Override(comment.paragraphs)
        for line in comment.annotations:
            if match := re.match(r"---@param (\w+) (\S+)\s*(.*)$", line):
                override.params[match[1]] = (match[2], match[3])
            elif match := re.match(r"---@return (\S+)\s*(.*)$", line):
                override.returns = (match[1], match[2])
            elif match := re.match(r"---@(omit|top|add) (.*)$", line):
                getattr(override, match[1]).append(match[2].strip())
            else:
                override.other.append(line)
        if name not in functions:
            if override.params or override.returns:
                raise SystemExit(f"{path.name}: {name} is not a function")
            result[name] = override
            continue
        known = [lua_name(p) for p in functions[name].names]
        signature = re.match(r"function \w+\((.*?)\)", doc.lines[index])[1]
        if signature != "..." and [a.strip() for a in signature.split(",") if a.strip()] != known:
            raise SystemExit(f"{path.name}: {name} takes ({', '.join(known)})")
        if unknown := set(override.params) - set(known):
            raise SystemExit(f"{path.name}: {name} has no parameter {', '.join(unknown)}")
        if override.returns and functions[name].returns == "nothing":
            raise SystemExit(f"{path.name}: {name} returns nothing")
        result[name] = override
    return result


def apply_overrides(overrides: dict[str, Override], docs: dict[str, DocComment], report: dict[str, list]):
    problems = []
    for name, override in overrides.items():
        comment = docs[name]
        if override.text:
            comment.paragraphs = override.text
        for text in override.omit:
            # `Start of a sentence...` stands for that whole sentence.
            pattern = re.escape(text)
            if text.endswith("..."):
                pattern = re.escape(text[:-3].rstrip()) + r".*?(?:[.!?](?=\s|$)|$)"
            hits = [i for i, p in enumerate(comment.paragraphs) if re.search(pattern, plain(p))]
            if len(hits) != 1:
                problems.append(f"{name} has no single paragraph with: {text}")
                continue
            rest = re.sub(r"\s+", " ", re.sub(pattern, "", plain(comment.paragraphs[hits[0]]), count=1)).strip()
            comment.paragraphs[hits[0]:hits[0] + 1] = [prose(rest)] if rest else []
        position = int(bool(comment.paragraphs) and bool(TITLE.match(comment.paragraphs[0][0])))
        for text in override.top:
            block = prose(text)
            if comment.contains(block):
                problems.append(f"{name} already has: {text}")
                continue
            paragraphs = split_paragraphs(block)
            if TITLE.match(block[0]):
                comment.paragraphs[0:0] = paragraphs
            else:
                comment.paragraphs[position:position] = paragraphs
            position += len(paragraphs)
        for text in override.add:
            if comment.contains(prose(text)):
                problems.append(f"{name} already has: {text}")
                continue
            comment.insert_by_kind(prose(text))
        for i, line in enumerate(comment.annotations):
            if match := re.match(r"(---@param (\w+)) \S+(.*)$", line):
                if match[2] in override.params:
                    type_, text = override.params[match[2]]
                    comment.annotations[i] = f"{match[1]} {type_} {merge_param(match[3], text)}".rstrip()
            elif override.returns and (match := re.match(r"---@return \S+(.*)$", line)):
                type_, text = override.returns
                comment.annotations[i] = f"---@return {type_}" + (f" {text}" if text else match[1])
        for line in reversed(override.other):
            # A link with an explanation replaces the bare one.
            if match := re.match(r"---@see (\w+) ", line):
                comment.remove_see(match[1])
            if line not in comment.annotations:
                comment.annotations.insert(0, line)
        report["overridden"].append(name)
    if problems:
        raise SystemExit("\n".join(["Overrides that no longer apply:", *problems]))
