"""Post-processing of the generated API: text ownership, nullability, overrides.

1. Every sentence is traced to the functions whose *sources* contain it. Text
   copied between a wrapper and the function it wraps stays only if the wrapper
   passes all arguments through unchanged. Otherwise it can be wrong about units,
   ranges or parameters, so it is left at its owner and replaced by `@see owner`.
   `X` and `XBJ` / `XSwapped` always link to each other; a function that merely
   uses `X` internally is not linked when `X` has such a namesake. A native does not
   link to a wrapper whose whole description it already has.
2. Paragraphs repeating another paragraph of the same comment are dropped.
3. `?` is added to types where the game's own scripts pass, check or return null.
4. src/override.lua has the last word.
5. A wrapper that does nothing but call a native tells to use the native instead and
   shows only its own texts (World Editor, script comments, jassdoc).
"""

from __future__ import annotations

import difflib
import fnmatch
import json
import re
from collections import defaultdict
from pathlib import Path

import collect_function_data as collector
import jass_to_lua

# Null is only checked defensively there; it is not a normal result.
NOT_NULLABLE_RETURN = re.compile(r"Create")
STOP = set("""a an the of to from in on for by with and or as at this that is are be it its get gets
getting return returns returned set sets given specified specific certain particular whether if true
will whose which value current currently all one""".split())


# A wrapper named after the function it wraps. The second group only counts if it
# really calls that function.
NAMESAKE = re.compile(r"(\w+?)(BJ|Swapped|Swap)$")
VARIANT = re.compile(r"(\w+?)(Loc|LocBJ|Simple|SimpleBJ|ForPlayer|ForPlayerBJ|ForForce|ForForceBJ"
                     r"|Percent|PercentBJ|SaveLast|Ex|ExBJ)$")


def words(text: str) -> str:
    return " ".join(re.findall(r"[a-z0-9_]+", text.lower()))


def stems(text: str) -> set[str]:
    return {re.sub(r"(ing|ed|es|s|e)$", "", w) for w in words(text).split() if w not in STOP}


def sentences(text: str) -> list[str]:
    return re.split(r"(?<=[.!?])\s+(?=\S)", text)


def plain(paragraph: list[str]) -> str:
    return " ".join(line[4:].strip() for line in paragraph)


def calls(code: str):
    """(callee, arguments) of every call in JASS code."""
    code = re.sub(r"//[^\n]*", "", code)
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
        inner = code[match.end():end]
        yield match[1], [a.strip() for a in collector.split_call_arguments(inner)] if inner.strip() else []


def read_aliases(path: Path) -> dict[str, dict]:
    """`---@alias name type [pattern | World Editor type]` of the overrides, with its literal members."""
    result, current = {}, None
    for line in collector.read(path).splitlines():
        if match := re.match(r"---@alias (\w+)(?: (\w+))?(?: (\w+\*?))?$", line):
            name, type_, source = match.groups()
            pattern = source if source and source.endswith("*") else None
            current = result[name] = {"type": type_, "members": [], "editor": None if pattern else source,
                                      "pattern": pattern and re.escape(pattern).replace(r"\*", r"\w+")}
        elif current is not None and line.startswith("---|"):
            current["members"].append(line)
        else:
            current = None
    return result


PARAM = re.compile(r"\s*(?:= `(?P<default>[^`]*)`)?(?:(?:,\s*)?lim: `(?P<limit>[^`]*)`)?\.?\s*(?P<text>.*)$")


def merge_param(old: str, new: str) -> str:
    """Default, limit and description of `new`, each falling back to `old`."""
    old, new = PARAM.match(old), PARAM.match(new)
    default, limit, text = (new[k] or old[k] for k in ("default", "limit", "text"))
    spec = ", ".join(filter(None, [default and f"= `{default}`", limit and f"lim: `{limit}`"]))
    return " ".join(filter(None, [spec and spec + ".", text]))


# A paragraph starting with the World Editor name: `'Category - Name' - text`.
TITLE = re.compile(r"--- '[A-Z][^']+'")


class Refiner:
    def __init__(self, updater, tools, overrides: Path):
        self.t = tools  # the update_api module: LuaDoc, DocComment, prose, ...
        self.report = tools.report
        self.functions = updater.functions
        self.simple = updater.simple
        self.bodies = {n: re.sub(r"//[^\n]*", "", r["body"] or "") for n, r in self.functions.items()}
        self.calls = {n: [c for c in calls(b) if c[0] in self.functions] for n, b in self.bodies.items()}
        self.docs: dict[str, tuple] = {}
        self.aliases = updater.aliases
        self.paired_hint = updater.paired_hint
        self.declared = {"handle"} | {g["name"] for gs in updater.globals.values() for g in gs} | {
            m[1] for lines, _ in updater.jass.values() for line in lines if (m := tools.TYPE.match(line))}
        self.overrides = self.read_overrides(overrides)
        self.can_be_nil = self.read_nullable(overrides)
        self.sources = self.collect_sources(updater)
        self.related = defaultdict(set)
        inherited = json.loads((updater.args.inheritance).read_text(encoding="utf-8"))
        self.wrappers = inherited
        for a, b in [*((n, c[0]) for n, cs in self.calls.items() for c in cs),
                     *((a, b) for a, b in inherited.items() if isinstance(b, str))]:
            if a != b and a in self.functions and b in self.functions:
                self.related[a].add(b)
                self.related[b].add(a)

        self.namesakes = self.find_namesakes()
        self.returned: list[tuple[str, str]] = []

    def find_namesakes(self) -> dict[str, set[str]]:
        result = defaultdict(set)
        for name in self.functions:
            for pattern, must_call in ((NAMESAKE, False), (VARIANT, True)):
                if not (match := pattern.match(name)):
                    continue
                for base in (match[1], "Blz" + match[1]):
                    if base in self.functions and (not must_call or any(c == base for c, _ in self.calls[name])):
                        result[base].add(name)
                        result[name].add(base)
                        break
        return result

    def incidental(self, a: str, b: str) -> bool:
        """`a` and `b` are related by a call only, while one has a proper namesake."""
        if b in self.namesakes[a] or a.startswith(b) or b.startswith(a):
            return False
        # The called function decides: its other callers are just users of it.
        for caller, called in ((a, b), (b, a)):
            if any(c == called for c, _ in self.calls[caller]):
                result = self.functions[called]["returns"]
                if result not in self.t.PRIMITIVES and result != "nothing" and (
                        result == self.functions[caller]["returns"]):
                    return False  # it creates or finds the same thing in another way
                return any(any(c == called for c, _ in self.calls[n]) for n in self.namesakes[called])
        return False

    def collect_sources(self, updater) -> dict[str, str]:
        return {name: " | ".join(words(t) for t in (
            updater.docs.get(name, ""), plain(updater.gui.title(name)), plain(updater.gui.hint(name)),
            " ".join(updater.comments.get(name, [])))) for name in self.functions}

    # ---- text ownership

    def passes_through(self, a: str, b: str) -> bool:
        """Whether one of the two only forwards its parameters to the other."""
        for wrapper, target in ((a, b), (b, a)):
            found = [args for name, args in self.calls[wrapper] if name == target]
            ours = [p["name"] for p in self.functions[wrapper]["parameters"]]
            code = [line.strip() for line in self.bodies[wrapper].splitlines() if line.strip()]
            # `return Asin(x) * bj_RADTODEG` changes the unit of the result.
            if len(code) == 1 and not re.fullmatch(rf"(call|return|set \w+\s*=)\s*{target}\s*\([^()]*\)", code[0]):
                continue
            # The same in a longer body: `return I2R(GetSoundDuration(s)) * 0.001`.
            if any(re.search(rf"\b{target}\s*\([^()]*\)\)*\s*[*/]|[*/]\s*(\w+\()*{target}\s*\(", line) for line in code):
                continue
            if len(found) == 1 and sorted(found[0]) == sorted(ours):
                return True
        return False

    def owners(self, name: str, key: str) -> list[str]:
        far = {o for n in self.related[name] for o in self.related[n]} - {name}
        if near := sorted(o for o in self.related[name] if key in self.sources[o]):
            return near
        return sorted(o for o in far if key in self.sources[o])[:1]

    @staticmethod
    def describes_wrapping(name: str, sentence: str) -> bool:
        """"Equivalent to `name`, but arguments are swapped": true of its wrapper only."""
        return bool(re.search(rf"^(Equivalent to|See:?) `{name}`|\barguments?( order)? (is|are) (only )?swapped"
                              rf"|\bSwapped arguments of `{name}`", sentence))

    def misplaced(self, name: str, sentence: str, has_patch: bool) -> list[str]:
        """Owners of a sentence that must not be repeated at `name`."""
        key = words(sentence)
        title = re.match(r"\W*'.+?' - ", sentence)
        short = len(key.split()) < 4 and not title and not self.describes_wrapping(name, sentence)
        if short or key in self.sources[name]:
            return []
        owners = self.owners(name, key)
        # Never lose text: some owner has to show it.
        shown = [o for o in owners if o in self.docs and key in self.shown[o]]
        if not shown:
            if owners and not any(self.passes_through(name, o) for o in owners):
                if key in self.sources[owners[0]]:
                    self.returned.append((owners[0], sentence))
                    return owners[:1]
                self.report["copied_text_not_at_owner"].append([name, owners[0], sentence])
            return []
        if "**Patch" in sentence:
            return shown if has_patch else []
        native = self.functions[name]["kind"] == "native"
        if native and re.search(r"'Last \w+", sentence):
            return shown  # only the wrapper stores the bj_last* variable
        if self.describes_wrapping(name, sentence):
            return shown
        if any(self.passes_through(name, o) for o in shown):
            return []
        if "Desyncs!" in sentence or "global, shared resource" in sentence or "local blocks async" in sentence:
            return []
        # Engine notes on a native also hold for a wrapper that does nothing else.
        code = [line for line in self.bodies[name].splitlines() if line.strip()]
        if self.in_note and len(code) == 1 and any(o == c for o in shown for c, _ in self.calls[name]):
            return []
        return shown

    def move_to_owner(self, name: str, comment):
        has_patch = any("**Patch" in p[0] and words(plain(p)) in self.sources[name] for p in comment.paragraphs)
        see, kept, dropped = [], [], []
        for unit in self.t.split_units(self.t.join_blocks(comment.paragraphs)):
            paragraphs = self.t.split_paragraphs(unit)
            text = plain(paragraphs[0])
            self.in_note = text.startswith(("**Note", "**Bug"))
            verbatim = len(paragraphs) > 1 or re.match(r"([-*+]|\d+\.)\s|\||```", text)
            parts = [p for q in paragraphs for p in ([plain([line]) for line in q] if verbatim and q is not paragraphs[0]
                                                    else sentences(plain(q)))] if verbatim else sentences(text)
            verdicts = [self.misplaced(name, s, has_patch) for s in parts]
            if verbatim:
                long = [v for s, v in zip(parts, verdicts) if len(words(s).split()) >= 4]
                if long and all(long):
                    see += [v[0] for v in long]
                    dropped.append(text)
                else:
                    kept += paragraphs
                continue
            rest, last = [], False
            for sentence, verdict in zip(parts, verdicts):
                last = bool(verdict) or (last and len(words(sentence).split()) < 4)
                if last:
                    see += verdict[:1]
                    dropped.append(sentence)
                else:
                    rest.append(sentence)
            if len(rest) == len(parts):
                kept += paragraphs
            elif rest:
                prefix = re.match(r"\*\*\w+:\*\*", text)
                joined = " ".join(rest)
                if prefix and not joined.startswith("**"):
                    joined = f"{prefix[0]} {joined}"
                kept.append(self.t.prose(joined))
        if not dropped:
            return
        comment.paragraphs = kept
        for owner in reversed(list(dict.fromkeys(see))):
            if self.incidental(name, owner):
                self.report["unrelated_not_linked"].append(f"{name} - {owner}")
                for one, other in ((comment, owner), (self.docs[owner][2], name)):
                    one.annotations = [a for a in one.annotations if a.rstrip() != f"---@see {other}"]
                continue
            line = f"---@see {owner}"
            if line not in comment.annotations:
                comment.annotations.insert(0, line)
        self.report["text_left_at_owner"].append(
            {"name": name, "owners": list(dict.fromkeys(see)), "dropped": dropped})
        if not any("**Patch" not in p[0] for p in kept):
            self.report["described_only_by_see"].append(name)

    def drop_repeats(self, name: str, comment):
        units = self.t.split_units(self.t.join_blocks(comment.paragraphs))
        texts = [" ".join(plain(p) for p in self.t.split_paragraphs(u)) for u in units]
        keys = [re.sub(r"^(since|note) ", "", words(t)) for t in texts]
        title = next((t for t in texts if re.match(r"'.+?' - ", t)), None)
        gone = set()
        for i, (unit, text, key) in enumerate(zip(units, texts, keys)):
            if i in gone or len(self.t.split_paragraphs(unit)) > 1 or text == title or "```" in text or len(key.split()) < 3:
                continue
            if key.startswith("patch ") and text.startswith("**Patch"):
                # Keep the standard form, not a "Since patch ..." sentence.
                gone |= {j for j, other in enumerate(texts) if j != i and keys[j] == key}
                continue
            for j, other in enumerate(keys):
                if i == j or j in gone or f" {key} " not in f" {other} ":
                    continue
                if key != other or j < i:
                    gone.add(i)
                    break
            simple = not text.startswith("**") and len(sentences(text)) == 1 and not re.search(
                r"\d|\b(not?|only|never|all|every|must|async\w*)\b|n't|`", text)
            if title and simple and stems(text) <= stems(title):
                gone.add(i)
        if gone:
            self.report["repeats_dropped"].append({"name": name, "dropped": [texts[i] for i in sorted(gone)]})
            comment.paragraphs = [p for i, u in enumerate(units) if i not in gone
                                  for p in self.t.split_paragraphs(u)]

    def link_back(self):
        """Restore text at its owner; link namesakes and owners of moved text both ways."""
        for owner, sentence in self.returned:
            paragraphs = self.docs[owner][2].paragraphs
            titled = bool(paragraphs) and bool(re.match(r"--- '.+' - ", paragraphs[0][0]))
            paragraphs.insert(int(titled), self.t.prose(sentence))
            self.report["text_returned_to_owner"].append([owner, sentence])
        for name in self.docs:
            comment = self.docs[name][2]
            for other in sorted(self.namesakes[name], reverse=True):
                if not any(re.match(rf"---@see {other}\b", a) for a in comment.annotations):
                    comment.annotations.insert(0, f"---@see {other}")
                    self.report["namesakes_linked"].append(f"{name} -> {other}")
        for native, wrapper in self.wrappers.items():
            comment = self.docs[wrapper][2]
            if not any(re.match(rf"---@see {native}\b", a) for a in comment.annotations):
                comment.annotations.insert(0, f"---@see {native}")
                self.report["pairs_linked"].append(f"{wrapper} -> {native}")
        for entry in self.report["text_left_at_owner"]:
            for owner in entry["owners"]:
                name, comment = entry["name"], self.docs[owner][2]
                direct = any(c == name for c, _ in self.calls[owner]) or any(c == owner for c, _ in self.calls[name])
                if direct and not self.incidental(name, owner) and not any(re.match(rf"---@see {name}\b", a) for a in comment.annotations):
                    comment.annotations.insert(0, f"---@see {name}")
                    self.report["linked_back"].append(f"{owner} -> {name}")

    def describe_natives(self):
        """A native without any description gets the World Editor hint of its paired wrapper."""
        for name, (_, _, comment) in self.docs.items():
            if self.functions[name]["kind"] == "native" and all("**Patch" in p[0] for p in comment.paragraphs):
                if hint := self.paired_hint(name):
                    comment.paragraphs.insert(0, hint)
                    self.report["hint_of_pair"].append([name, plain(hint)])

    def drop_covered_links(self):
        """A native needs no `@see` to a wrapper that has nothing to add to its text."""
        for name, (_, _, comment) in self.docs.items():
            if self.functions[name]["kind"] != "native":
                continue
            text = f" {words(' '.join(plain(p) for p in comment.paragraphs))} "
            forced = self.overrides.get(name, {}).get("other", [])
            for other in sorted(self.related[name] | self.namesakes[name]):
                line = f"---@see {other}"
                if self.functions[other]["kind"] == "native" or line in forced or line not in comment.annotations:
                    continue
                missing = [s for p in self.docs[other][2].paragraphs if "**Patch" not in p[0]
                           for s in sentences(plain(p)) if f" {words(s)} " not in text and words(s)
                           and not self.describes_wrapping(name, s)]
                if missing:
                    self.report["wrapper_link_kept"].append([name, other, missing])
                else:
                    comment.annotations = [a for a in comment.annotations if a != line]
                    self.report["wrapper_link_dropped"].append(f"{name} -> {other}")

    def share_types(self, name: str, comment, native: str, theirs):
        """Corrected types and limits of a native also hold for its simple wrapper."""
        arguments = next(args for callee, args in self.calls[name] if callee == native)
        line_of = {m[1]: m for a in theirs.annotations if (m := re.match(r"---@(param \w+|return) (\S+)(.*)$", a))}
        found = {}
        for own, p in zip(arguments, self.functions[native]["parameters"]):
            jass = next(q["type"] for q in self.functions[name]["parameters"] if q["name"] == own)
            if jass == p["type"]:
                found[f"param {jass_to_lua.lua_name(own)}"] = line_of[f"param {jass_to_lua.lua_name(p['name'])}"]
        if self.functions[name]["returns"] == self.functions[native]["returns"] and "return" in line_of:
            found["return"] = line_of["return"]
        for i, line in enumerate(comment.annotations):
            if not (match := re.match(r"---@(param \w+|return) (\S+)(.*)$", line)) or match[1] not in found:
                continue
            _, type_, rest = found[match[1]].groups()
            spec = PARAM.match(rest)
            # Without the description, which stays at the native.
            limits = rest[:spec.start("text")] if match[1] != "return" else ""
            comment.annotations[i] = f"---@{match[1]} {type_} {merge_param(limits, match[3])}".rstrip()

    def share_variant_limits(self):
        """`CreateUnitByName` and `CreateDestructableZ` are not in the World Editor:

        parameters they have in common with `CreateUnit` get its defaults and limits.
        """
        for name, (_, _, comment) in self.docs.items():
            base = re.sub(r"(ByName|(WithZ|Z))$", "", name)
            if base == name or base not in self.docs:
                continue
            line_of = {m[1]: m for a in self.docs[base][2].annotations
                       if (m := re.match(r"---@param (\w+) (\S+)(.*)$", a))}
            for i, line in enumerate(comment.annotations):
                match = re.match(r"---@param (\w+) (\S+)(.*)$", line)
                if match and match[1] in line_of and line_of[match[1]][2] == match[2]:
                    rest = line_of[match[1]][3]
                    limits = rest[:PARAM.match(rest).start("text")]
                    comment.annotations[i] = f"---@param {match[1]} {match[2]} {merge_param(limits, match[3])}".rstrip()

    def recommend_natives(self):
        for name, native in self.simple.items():
            comment, theirs = self.docs[name][2], self.docs[native][2]
            self.share_types(name, comment, native, theirs)
            if any(a.startswith(f"---@see {native} ") for a in comment.annotations):
                continue  # explained in the overrides
            link = f"---@see {native}"
            position = comment.annotations.index(link) if link in comment.annotations else 0
            comment.annotations[position:position + (link in comment.annotations)] = [f"{link} use native instead."]
            self.report["native_recommended"].append(f"{name} -> {native}")

    def check_nothing_lost(self):
        final = " | ".join(words(" ".join(plain(p) for p in c.paragraphs)) for _, _, c in self.docs.values())
        for entry in self.report["text_left_at_owner"]:
            for text in entry["dropped"]:
                if words(text) not in final:
                    self.report["text_lost"].append([entry["name"], text])

    def report_similar(self, name: str, comment):
        """Rewordings of the same fact need a human: list them for override.lua."""
        texts = [t for p in comment.paragraphs if "```" not in (t := plain(p)) and "**Patch" not in t]
        keys = [words(re.sub(r"^'.+?' - ", "", t)).split() for t in texts]
        for i in range(len(keys)):
            for j in range(i + 1, len(keys)):
                if min(len(keys[i]), len(keys[j])) >= 6 and difflib.SequenceMatcher(
                        None, keys[i], keys[j], autojunk=False).ratio() > 0.6:
                    self.report["similar_paragraphs"].append([name, texts[i], texts[j]])

    # ---- parameter labels copied from the wrapper's World Editor entry

    def fix_labels(self, name: str, comment, gui):
        """Realign labels: names such as `Z-Start` used to be split at the hyphen."""
        fragments, copied, expected = set(), set(), {}
        ours = [p["name"] for p in self.functions[name]["parameters"]]
        for wrapper in sorted(self.related[name]):
            found = [args for callee, args in self.calls[wrapper] if callee == name]
            theirs = [p["name"] for p in self.functions[wrapper]["parameters"]]
            info = gui.parameters(wrapper, self.functions[wrapper], self.functions)
            labels = {p: i.get("label") for p, i in zip(theirs, info) if i.get("label")}
            copied |= {label.lower() for label in labels.values()}
            fragments |= {f.lower() for label in labels.values() if "-" in label for f in label.split("-")}
            if len(found) == 1:
                for own, argument in zip(ours, found[0]):
                    used = [p for p in theirs if re.search(rf"\b{p}\b", argument)]
                    if len(used) == 1 and used[0] in labels:
                        # Prefer a readable label to a raw type name (`unitcode`).
                        if own not in expected or expected[own].endswith("code"):
                            expected[own] = labels[used[0]]
        lines = [(i, m) for i, line in enumerate(comment.annotations)
                 if (m := re.match(r"(---@param (\w+) \S+(?: = `[^`]*`)?(?:,? lim: `[^`]*`)?)(\.?) ([\w ]+)\.$", line))]
        wrong = [m for _, m in lines if m[2] in expected and m[4].lower() in fragments
                 and m[4].lower() != expected[m[2]].lower()]
        if not wrong:
            return
        for i, m in lines:
            if m[2] in expected and m[4].lower() in fragments | copied:
                comment.annotations[i] = f"{m[1]}{m[3]} {expected[m[2]]}."
        self.report["labels_realigned"].append(name)

    # ---- nullability

    def nullable(self) -> tuple[dict, dict]:
        """{(function, parameter): reason}, {function: reason}."""
        params, returns = {}, {}
        for name, (_, _, comment) in self.docs.items():
            for line in comment.annotations:
                if match := re.match(r"---@param (\w+) \w+\?", line):
                    params[name, match[1]] = "generated"
                elif match := re.match(r"---@param (\w+) \w+ = `nil`", line):
                    params[name, match[1]] = "nil by default"
        returns |= dict.fromkeys(self.can_be_nil, "listed in the overrides")
        for name, override in self.overrides.items():
            for param, (type_, _) in override["params"].items():
                if type_.endswith("?"):
                    params[name, param] = "override"
            if override["returns"] and override["returns"][0].endswith("?"):
                returns[name] = "override"
        parameters = {n: [jass_to_lua.lua_name(p["name"]) for p in r["parameters"]] for n, r in self.functions.items()}
        for name, record in self.functions.items():
            body = self.bodies[name]
            for p in record["parameters"]:
                if p["type"] == "boolexpr" and p["name"] == "filter":
                    params.setdefault((name, p["name"]), "optional filter")
                if re.search(rf"\b{p['name']}\s*[!=]=\s*null\b", body):
                    params.setdefault((name, p["name"]), "checked for null in its body")
            for callee, arguments in self.calls[name]:
                for own, argument in zip(parameters[callee], arguments):
                    if argument == "null":
                        params.setdefault((callee, own), f"{name} passes null")
            if re.search(r"\breturn\s+null\b", body):
                returns.setdefault(name, "returns null")
            for variable in re.findall(r"\breturn\s+(\w+)\s*$", body, re.M):
                if re.search(rf"\b(set|local\s+\w+)\s+{variable}\s*=\s*null\b", body):
                    returns.setdefault(name, f"returns {variable}, initially null")
            for callee, _ in self.calls[name]:
                if NOT_NULLABLE_RETURN.search(callee) or self.functions[callee]["returns"] in (
                        "integer", "real", "boolean", "string"):  # a null string is "" in Lua
                    continue
                stored = re.findall(rf"\b(?:set|local\s+\w+)\s+(\w+)\s*=\s*{callee}\s*\(", body)
                if (any(re.search(rf"\b{v}\s*[!=]=\s*null\b", body) for v in stored)
                        or re.search(rf"\b{callee}\s*\([^()]*(\([^()]*\)[^()]*)*\)\s*[!=]=\s*null\b", body)):
                    returns.setdefault(callee, f"{name} checks it for null")
        # Wrappers inherit it if the value goes nowhere else.
        changed = True
        while changed:
            changed = False
            for name, record in self.functions.items():
                body = self.bodies[name]
                for p in record["parameters"]:
                    if (name, p["name"]) in params or not body or p["type"] in ("integer", "real", "boolean"):
                        continue
                    targets = [(callee, own) for callee, arguments in self.calls[name]
                               for own, argument in zip(parameters[callee], arguments) if argument == p["name"]]
                    uses = len(re.findall(rf"\b{p['name']}\b", body))
                    if targets and uses == len(targets) and all(t in params for t in targets):
                        params[name, p["name"]] = f"passed to {targets[0][0]}"
                        changed = True
                match = re.fullmatch(r"\s*return\s+(\w+)\s*\(.*\)\s*", body)
                if name not in returns and match and match[1] in returns:
                    returns[name] = f"returns {match[1]}"
                    changed = True
        return params, returns

    def apply_nullable(self):
        params, returns = self.nullable()
        for (name, param), reason in params.items():
            comment = self.docs[name][2]
            for i, line in enumerate(comment.annotations):
                if re.match(rf"---@param {param} \w+(?!\?)(\s|$)", line):
                    comment.annotations[i] = re.sub(r"^(---@param \w+ \w+)", r"\1?", line)
                    self.report["nullable_params"].append([name, param, reason])
        for name, reason in returns.items():
            comment = self.docs[name][2]
            for i, line in enumerate(comment.annotations):
                if re.match(r"---@return \w+(?!\?)(\s|$)", line):
                    comment.annotations[i] = re.sub(r"^(---@return \w+)", r"\1?", line)
                    self.report["nullable_returns"].append([name, reason])

    # ---- events

    def list_event_responses(self, others):
        """Functions documented as a response to an event are listed at the event."""
        responses = defaultdict(list)
        for name, (_, _, comment) in self.docs.items():
            if re.match(r"(Blz)?(Get|SetEvent)", name):
                for line in comment.annotations:
                    if match := re.match(r"---@see (EVENT_\w+)", line):
                        responses[match[1]].append(name)
        for event, (_, _, comment) in others.items():
            if not event.startswith("EVENT_"):
                continue
            # Damage events are documented for a single unit only.
            found = responses[event] or responses[event.replace("EVENT_PLAYER_UNIT_", "EVENT_UNIT_")]
            text = " ".join(plain(p) for p in comment.paragraphs)
            linked = " ".join(comment.annotations)
            if found := [f"`{n}`" for n in found if f"`{n}`" not in text and not re.search(rf"\b{n}\b", linked)]:
                comment.insert_by_kind(self.t.prose(f"Event responses: {', '.join(found)}."))

    # ---- overrides

    def read_nullable(self, path: Path) -> list[str]:
        """Functions listed with `---@nullable Name Prefix* ...`."""
        result = []
        for line in collector.read(path).splitlines():
            for pattern in line.split()[1:] if line.startswith("---@nullable ") else []:
                found = fnmatch.filter(self.functions, pattern)
                if not found:
                    raise SystemExit(f"{path.name}: @nullable matches nothing: {pattern}")
                result += found
        return result

    def read_overrides(self, path: Path) -> dict[str, dict]:
        result = {}
        # Editors wrap long signatures when formatting the file.
        text = re.sub(r"^function \w+\([^()]*\)\s*end\b", lambda m: re.sub(r"\s+", " ", m[0]),
                      collector.read(path), flags=re.M)
        doc = self.t.LuaDoc(text)
        declared = re.findall(r"^function (\w+)", "\n".join(doc.lines), re.M)
        if repeated := {n for n in declared if declared.count(n) > 1}:
            raise SystemExit(f"{path.name}: declared twice: {', '.join(sorted(repeated))}")
        for name, index in [*doc.classes.items(), *doc.start.items()]:
            start, stop = doc.doc_range(index)
            comment = self.t.DocComment(doc.lines[start:stop])
            if name not in self.functions and name not in self.declared:
                raise SystemExit(f"{path.name}: unknown declaration {name}")
            record = {"text": comment.paragraphs, "params": {}, "returns": None, "other": [], "omit": [], "add": [],
                      "top": []}
            for line in comment.annotations:
                if match := re.match(r"---@param (\w+) (\S+)\s*(.*)$", line):
                    record["params"][match[1]] = (match[2], match[3])
                elif match := re.match(r"---@return (\S+)\s*(.*)$", line):
                    record["returns"] = (match[1], match[2])
                elif line.startswith("---@omit "):
                    record["omit"].append(line[len("---@omit "):].strip())
                elif line.startswith("---@top "):
                    record["top"].append(line[len("---@top "):].strip())
                elif line.startswith("---@add "):
                    record["add"].append(line[len("---@add "):].strip())
                else:
                    record["other"].append(line)
            if name not in self.functions:
                if record["params"] or record["returns"]:
                    raise SystemExit(f"{path.name}: {name} is not a function")
                result[name] = record
                continue
            known = [jass_to_lua.lua_name(p["name"]) for p in self.functions[name]["parameters"]]
            signature = re.match(r"function \w+\((.*?)\)", doc.lines[index])[1]
            if signature != "..." and [a.strip() for a in signature.split(",") if a.strip()] != known:
                raise SystemExit(f"{path.name}: {name} takes ({', '.join(known)})")
            if unknown := set(record["params"]) - set(known):
                raise SystemExit(f"{path.name}: {name} has no parameter {', '.join(unknown)}")
            if record["returns"] and self.functions[name]["returns"] == "nothing":
                raise SystemExit(f"{path.name}: {name} returns nothing")
            result[name] = record
        return result

    def apply_overrides(self, docs):
        problems = []
        for name, override in self.overrides.items():
            comment = docs[name][2]
            if override["text"]:
                comment.paragraphs = override["text"]
            for text in override["omit"]:
                # `Start of a sentence...` stands for that whole sentence.
                pattern = re.escape(text)
                if text.endswith("..."):
                    pattern = re.escape(text[:-3].rstrip()) + r".*?(?:[.!?](?=\s|$)|$)"
                hits = [i for i, p in enumerate(comment.paragraphs) if re.search(pattern, plain(p))]
                if len(hits) != 1:
                    problems.append(f"{name} has no single paragraph with: {text}")
                    continue
                rest = re.sub(r"\s+", " ", re.sub(pattern, "", plain(comment.paragraphs[hits[0]]), count=1)).strip()
                comment.paragraphs[hits[0]:hits[0] + 1] = [self.t.prose(rest)] if rest else []
            position = int(bool(comment.paragraphs) and bool(TITLE.match(comment.paragraphs[0][0])))
            for text in override["top"]:
                block = self.t.prose(text)
                if comment.contains(block):
                    problems.append(f"{name} already has: {text}")
                    continue
                paragraphs = self.t.split_paragraphs(block)
                if TITLE.match(block[0]):
                    comment.paragraphs[0:0] = paragraphs
                else:
                    comment.paragraphs[position:position] = paragraphs
                position += len(paragraphs)
            for text in override["add"]:
                if comment.contains(self.t.prose(text)):
                    problems.append(f"{name} already has: {text}")
                    continue
                comment.insert_by_kind(self.t.prose(text))
            for i, line in enumerate(comment.annotations):
                if match := re.match(r"(---@param (\w+)) \S+(.*)$", line):
                    if match[2] in override["params"]:
                        type_, text = override["params"][match[2]]
                        comment.annotations[i] = f"{match[1]} {type_} {merge_param(match[3], text)}".rstrip()
                elif override["returns"] and (match := re.match(r"---@return \S+(.*)$", line)):
                    type_, text = override["returns"]
                    comment.annotations[i] = f"---@return {type_}" + (f" {text}" if text else match[1])
            for line in reversed(override["other"]):
                # A link with an explanation replaces the bare one.
                if match := re.match(r"---@see (\w+) ", line):
                    comment.annotations = [a for a in comment.annotations if a != f"---@see {match[1]}"]
                if line not in comment.annotations:
                    comment.annotations.insert(0, line)
            self.report["overridden"].append(name)
        if problems:
            raise SystemExit("\n".join(["Overrides that no longer apply:", *problems]))

    def run(self, texts: dict[str, str], gui) -> dict[str, str]:
        files = {file: self.t.LuaDoc(text) for file, text in texts.items()}
        others = {}  # types and globals: only overrides apply to them
        for doc in files.values():
            for name, index in [*doc.classes.items(), *doc.start.items()]:
                start, stop = doc.doc_range(index)
                if name not in self.functions:
                    others[name] = (doc, (start, stop), self.t.DocComment(doc.lines[start:stop]))
                else:
                    self.docs[name] = (doc, (start, stop), self.t.DocComment(doc.lines[start:stop]))
        original = {n: c.render() for n, (_, _, c) in [*self.docs.items(), *others.items()]}
        self.shown = {n: words(" ".join(plain(p) for p in c.paragraphs)) for n, (_, _, c) in self.docs.items()}
        for name, (_, _, comment) in self.docs.items():
            self.move_to_owner(name, comment)
            self.drop_repeats(name, comment)
            self.fix_labels(name, comment, gui)
        self.link_back()
        self.check_nothing_lost()
        self.apply_nullable()
        self.apply_overrides({**others, **self.docs})
        self.describe_natives()
        self.list_event_responses(others)
        self.drop_covered_links()
        self.share_variant_limits()
        self.recommend_natives()
        for name, (_, _, comment) in [*others.items(), *self.docs.items()]:
            # A link with a note replaces the bare one.
            noted = {m[1] for a in comment.annotations if (m := re.match(r"---@see (\w+) ", a))}
            comment.annotations = [a for i, a in enumerate(comment.annotations) if a != f"---@see {name}"
                                   and a.removeprefix("---@see ") not in noted and a not in comment.annotations[:i]]
        for name, (_, _, comment) in self.docs.items():
            self.report_similar(name, comment)
        for name, (doc, (start, stop), comment) in [*self.docs.items(), *others.items()]:
            rendered = comment.render()
            if rendered != original[name]:
                doc.replace(start, stop, rendered)
        placed = set()
        return {file: self.place_aliases(doc.render(), placed) for file, doc in files.items()}

    def place_aliases(self, text: str, placed: set[str]) -> str:
        """Aliases with literal members go above the first function that uses them.

        Only once: common.lua comes first, so Blizzard.lua gets what is used only there.
        """
        for name, alias in self.aliases.items():
            if not alias["members"] or name in placed:
                continue
            used = re.search(rf"^---@(?:param \w+|return) {name}\b", text, re.M)
            if used:
                placed.add(name)
                start = text.rindex("\n\n", 0, used.start()) + 2
                head = f"---@alias {name}" + (f" {alias['type']}" if alias["type"] else "")
                text = text[:start] + "\n".join([head, *alias["members"]]) + "\n\n" + text[start:]
        return text
