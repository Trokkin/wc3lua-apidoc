"""Translate JASS function bodies and constant expressions to Lua.

Covers the JASS subset used by Blizzard.j. Output follows the conventions of
the existing api/Blizzard.lua (originally produced by cjass2lua).
"""

from __future__ import annotations

import re

TOKEN = re.compile(
    r"""\s*(?:
        (?P<string>"(?:\\.|[^"\\])*")
      | (?P<rawcode>'[^']*')
      | (?P<hex>\$[0-9A-Fa-f]+|0[xX][0-9A-Fa-f]+)
      | (?P<number>\d+\.\d*|\.\d+|\d+)
      | (?P<name>[A-Za-z_]\w*)
      | (?P<op>==|!=|<=|>=|[-+*/<>=(),\[\]])
    )""",
    re.X,
)
PRIMITIVES = {
    "integer": "integer", "real": "number", "boolean": "boolean",
    "string": "string", "code": "function",
}
LUA_RESERVED = {
    "and", "break", "do", "else", "elseif", "end", "false", "for", "function",
    "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then",
    "true", "until", "while",
}
MAX_WIDTH = 120


def lua_name(name: str) -> str:
    return name + "_" if name in LUA_RESERVED else name


def tokenize(source: str) -> list[tuple[str, str]]:
    tokens = []
    pos = 0
    source = source.rstrip()
    while pos < len(source):
        match = TOKEN.match(source, pos)
        if not match:
            raise ValueError(f"cannot tokenize JASS: {source[pos:]!r}")
        tokens.append((match.lastgroup, match.group(match.lastgroup)))
        pos = match.end()
    return tokens


class Expression:
    """Recursive-descent parser. Emits Lua text and infers string-typed `+`."""

    def __init__(self, source: str, types: dict[str, str]):
        self.tokens = tokenize(source)
        self.types = types
        self.pos = 0

    def peek(self):
        return self.tokens[self.pos] if self.pos < len(self.tokens) else (None, None)

    def take(self, value=None):
        kind, text = self.peek()
        if kind is None or (value is not None and text != value):
            raise ValueError(f"expected {value!r}, got {text!r} in {self.tokens}")
        self.pos += 1
        return kind, text

    def translate(self) -> str:
        text, _ = self.binary(0)
        if self.pos != len(self.tokens):
            raise ValueError(f"trailing tokens: {self.tokens[self.pos:]}")
        return text

    LEVELS = [
        {"or": "or"},
        {"and": "and"},
        {"==": "==", "!=": "~=", "<": "<", ">": ">", "<=": "<=", ">=": ">="},
        {"+": "+", "-": "-"},
        {"*": "*", "/": "/"},
    ]

    def binary(self, level: int):
        if level == len(self.LEVELS):
            return self.unary()
        text, type_ = self.binary(level + 1)
        while self.peek()[1] in self.LEVELS[level]:
            _, op = self.take()
            right, right_type = self.binary(level + 1)
            lua_op = self.LEVELS[level][op]
            if op == "+" and "string" in (type_, right_type):
                lua_op, type_ = "..", "string"
            elif level <= 2:
                type_ = "boolean"
            text = f"{text} {lua_op} {right}"
        return text, type_

    def unary(self):
        _, text = self.peek()
        if text == "not":
            self.take()
            # JASS `not` binds looser than comparison: `not a == b`.
            inner, _ = self.binary(2)
            if re.search(r" (==|~=|<=?|>=?) ", inner) and not inner.startswith("("):
                inner = f"({inner})"
            return f"not {inner}", "boolean"
        if text in ("-", "+"):
            self.take()
            inner, type_ = self.unary()
            return (f"-{inner}" if text == "-" else inner), type_
        return self.primary()

    def primary(self):
        kind, text = self.take()
        if kind == "string":
            return text, "string"
        if kind == "rawcode":
            return f"FourCC({text})", "integer"
        if kind == "hex":
            return "0x" + text.lstrip("$").removeprefix("0x").removeprefix("0X"), "integer"
        if kind == "number":
            return text, "real" if "." in text else "integer"
        if text == "(":
            inner, type_ = self.binary(0)
            self.take(")")
            return f"({inner})", type_
        if kind != "name":
            raise ValueError(f"unexpected token {text!r}")
        if text == "null":
            return "nil", "null"
        if text in ("true", "false"):
            return text, "boolean"
        if text == "function":
            return self.take()[1], "code"
        type_ = self.types.get(text, "?")
        if self.peek()[1] == "(":
            self.take()
            args = []
            while self.peek()[1] != ")":
                args.append(self.binary(0)[0])
                if self.peek()[1] == ",":
                    self.take()
            self.take(")")
            return f"{text}({', '.join(args)})", type_
        if self.peek()[1] == "[":
            self.take()
            index, _ = self.binary(0)
            self.take("]")
            return f"{lua_name(text)}[{index}]", type_
        return lua_name(text), type_


def expression(source: str, types: dict[str, str] | None = None) -> str:
    return Expression(source, types or {}).translate()


def split_comment(line: str) -> tuple[str, str | None]:
    in_string = False
    for i, char in enumerate(line):
        if char == '"' and line[i - 1 : i] != "\\":
            in_string = not in_string
        elif not in_string and line.startswith("//", i):
            return line[:i].rstrip(), line[i + 2 :].rstrip()
    return line.rstrip(), None


def wrap(line: str) -> list[str]:
    """Break an over-long call after a comma, as deep as fits on the line."""
    if len(line) <= MAX_WIDTH:
        return [line]
    indent = re.match(r" *", line).group()
    depth, quote, best = 0, None, None
    for i, char in enumerate(line[:MAX_WIDTH]):
        if quote:
            if char == quote:
                quote = None
        elif char in "\"'":
            quote = char
        elif char in "([":
            depth += 1
        elif char in ")]":
            depth -= 1
        elif char == "," and depth and (best is None or depth <= best[0]):
            best = (depth, i + 1)
    if best is None:
        return [line]
    return [line[: best[1]], *wrap(indent + "    " + line[best[1] :].lstrip())]


def body(source: str, parameters: dict[str, str], types: dict[str, str]) -> list[str]:
    """Translate a JASS function body to indented Lua lines."""
    types = {**types, **parameters}
    output: list[str] = []
    depth = 1

    def emit(text: str):
        output.extend(wrap("    " * depth + text))

    for raw in source.splitlines():
        code, comment = split_comment(raw.strip())
        code = code.strip()
        if comment is not None and not code:
            output.append("    " * depth + f"-- {comment}")
            continue
        if not code:
            output.append("")
            continue
        tail = f" -- {comment}" if comment else ""

        if match := re.fullmatch(r"local\s+(\w+)\s+(array\s+)?(\w+)\s*(?:=\s*(.*))?", code):
            type_, array, name, value = match.groups()
            types[name] = type_
            if array:
                emit(f"local {lua_name(name)} = {{}}{tail}")
            elif value:
                emit(f"local {lua_name(name)} = {expression(value, types)}{tail}")
            else:
                emit(f"local {lua_name(name)}{tail}")
        elif match := re.fullmatch(r"set\s+(\w+)\s*(\[.*?\])?\s*=\s*(.*)", code):
            name, index, value = match.groups()
            target = expression(name + (index or ""), types)
            emit(f"{target} = {expression(value, types)}{tail}")
        elif match := re.fullmatch(r"(?:debug\s+)?call\s+(.*)", code):
            emit(expression(match[1], types) + tail)
        elif match := re.fullmatch(r"(if|elseif)\b\s*(.*?)\s*\bthen", code):
            keyword, condition = match.groups()
            if keyword == "elseif":
                depth -= 1
            emit(f"{keyword} {expression(condition, types)} then{tail}")
            depth += 1
        elif code == "else":
            depth -= 1
            emit("else" + tail)
            depth += 1
        elif code in ("endif", "endloop"):
            depth -= 1
            emit("end" + tail)
        elif code == "loop":
            emit("while true do" + tail)
            depth += 1
        elif match := re.fullmatch(r"exitwhen\b\s*(.*)", code):
            emit(f"if {expression(match[1], types)} then break end{tail}")
        elif match := re.fullmatch(r"return\b\s*(.*)", code):
            value = f" {expression(match[1], types)}" if match[1] else ""
            emit(f"return{value}{tail}")
        else:
            raise ValueError(f"unsupported JASS statement: {code!r}")

    if depth != 1:
        raise ValueError("unbalanced JASS blocks")
    while output and not output[-1]:
        output.pop()
    while output and not output[0]:
        output.pop(0)
    return output
