"""Lua documentation comments: formatting, parsing and editing."""

from __future__ import annotations

import functools
import re
import textwrap
from collections import defaultdict

WIDTH = 100  # of a comment line, including `--- `


# ----------------------------------------------------------------------- text

def norm(text: str) -> str:
    return re.sub(r"\s+", " ", text).strip().rstrip(".").strip()


def words(text: str) -> str:
    return " ".join(re.findall(r"[a-z0-9_]+", text.lower()))


def sentences(text: str) -> list[str]:
    return re.split(r"(?<=[.!?])\s+(?=\S)", text)


def plain(paragraph: list[str]) -> str:
    return " ".join(line[4:].strip() for line in paragraph)


# ----------------------------------------------------------- Markdown -> `---`

# Inline code, [text](link) and <link>: never split over two lines.
UNBREAKABLE = re.compile(r"(?<!`)(`+)(?!`)(?:.+?)(?<!`)\1(?!`)"
                         r"|!?\[[^\[\]]*\]\([^()]*(?:\([^()]*\)[^()]*)*\)|<https?:[^>]*>")


def wrap_block(text: str, first: str = "--- ", rest: str = "--- ") -> list[str]:
    """Wrap at WIDTH; if the last line is left under half full, make it a block."""
    return list(wrapped_block(text, first, rest))


@functools.cache  # shared texts are wrapped many times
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


# -------------------------------------------------------------- `---` comments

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

    @property
    def text(self) -> str:
        return " ".join(plain(p) for p in self.paragraphs)

    @property
    def described(self) -> bool:
        """Whether it says more than the patch that added the declaration."""
        return any("**Patch" not in p[0] for p in self.paragraphs)

    def links_to(self, name: str) -> bool:
        """Whether there is a `@see name`, with or without a note."""
        return any(re.match(rf"---@see {name}\b", a) for a in self.annotations)

    def add_see(self, name: str):
        self.annotations.insert(0, f"---@see {name}")

    def remove_see(self, name: str):
        """Remove the `@see name` without a note."""
        self.annotations = [a for a in self.annotations if a.rstrip() != f"---@see {name}"]

    def contains(self, block: list[str]) -> bool:
        text = norm(" ".join(paragraph_key(p) + "." for p in self.paragraphs))
        return all(paragraph_key(p) in text for p in split_paragraphs(block))

    def insert_by_kind(self, block: list[str]):
        """Keep the Bug < Note < Patch order used throughout the API."""
        def rank(paragraph: list[str]) -> int:
            tags = ("**Bug", "**Note", "**Patch")
            return next((i for i, tag in enumerate(tags, 1) if paragraph[0].startswith(f"--- {tag}")), 0)

        # Examples below a note have no tag, but belong to it.
        position = next((i for i, p in enumerate(self.paragraphs) if rank(p) > rank(block)), len(self.paragraphs))
        self.paragraphs[position:position] = split_paragraphs(block)

    def render(self) -> list[str]:
        text = join_blocks(self.paragraphs)
        needs_gap = text and self.annotations and self.annotations[0].startswith("---@see")
        return text + (["---"] if needs_gap else []) + self.annotations


PARAM = re.compile(r"\s*(?:= `(?P<default>[^`]*)`)?(?:(?:,\s*)?lim: `(?P<limit>[^`]*)`)?\.?\s*(?P<text>.*)$")


# (`param name` or `return`, type, the rest)
ANNOTATION = re.compile(r"---@(param \w+|return) (\S+)(.*)$")


def without_text(spec: str) -> str:
    """Only the default and the limit of a parameter."""
    return spec[:PARAM.match(spec).start("text")]


def merge_param(old: str, new: str) -> str:
    """Default, limit and description of `new`, each falling back to `old`."""
    old, new = PARAM.match(old), PARAM.match(new)
    default, limit, text = (new[k] or old[k] for k in ("default", "limit", "text"))
    spec = ", ".join(filter(None, [default and f"= `{default}`", limit and f"lim: `{limit}`"]))
    return " ".join(filter(None, [spec and spec + ".", text]))


# A paragraph starting with the World Editor name: `'Category - Name' - text`.
TITLE = re.compile(r"--- '[A-Z][^']+'")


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
