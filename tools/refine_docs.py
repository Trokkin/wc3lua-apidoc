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
import itertools
import re
from collections import defaultdict
from pathlib import Path

import nullability
from jass_to_lua import PRIMITIVES, lua_name
from lua_doc import (
    ANNOTATION,
    DocComment,
    LuaDoc,
    join_blocks,
    merge_param,
    plain,
    prose,
    sentences,
    split_paragraphs,
    split_units,
    without_text,
    words,
)
from overrides import apply_overrides, read_nullable, read_overrides

STOP = set("""a an the of to from in on for by with and or as at this that is are be it its get gets
getting return returns returned set sets given specified specific certain particular whether if true
will whose which value current currently all one""".split())

# Shorter sentences (in words) are too common to tell where they come from.
MIN_TRACED = 4
# Paragraphs are reported as similar from this length and ratio on.
MIN_SIMILAR, SIMILARITY = 6, 0.6

# A wrapper named after the function it wraps. The second group only counts if it
# really calls that function.
NAMESAKE = re.compile(r"(\w+?)(BJ|Swapped|Swap)$")
VARIANT = re.compile(r"(\w+?)(Loc|LocBJ|Simple|SimpleBJ|ForPlayer|ForPlayerBJ|ForForce|ForForceBJ"
                     r"|Percent|PercentBJ|SaveLast|Ex|ExBJ)$")


def is_short(sentence: str) -> bool:
    return len(words(sentence).split()) < MIN_TRACED


def stems(text: str) -> set[str]:
    return {re.sub(r"(ing|ed|es|s|e)$", "", w) for w in words(text).split() if w not in STOP}


class Refiner:
    def __init__(self, generator, overrides: Path):
        self.report = generator.report
        self.functions = generator.functions
        self.simple = generator.simple
        self.wrappers = generator.wrappers
        self.aliases = generator.aliases
        self.paired_hint = generator.paired_hint
        self.docs: dict[str, DocComment] = {}
        self.shown: dict[str, str] = {}  # words of every description before refining
        self.overrides = read_overrides(overrides, self.functions, generator.declared)
        self.can_be_nil = read_nullable(overrides, self.functions)
        self.sources = self.collect_sources(generator)
        self.related = defaultdict(set)
        calls = ((name, callee) for name, function in self.functions.items() for callee, _ in function.calls)
        for a, b in [*calls, *self.wrappers.items()]:
            if a != b:
                self.related[a].add(b)
                self.related[b].add(a)
        self.namesakes = self.find_namesakes()
        self.returned: list[tuple[str, str]] = []

    def calls_to(self, caller: str, callee: str) -> list[list[str]]:
        """Arguments of every call of `callee` in `caller`."""
        return [arguments for name, arguments in self.functions[caller].calls if name == callee]

    def find_namesakes(self) -> dict[str, set[str]]:
        result = defaultdict(set)
        for name in self.functions:
            for pattern, must_call in ((NAMESAKE, False), (VARIANT, True)):
                if not (match := pattern.match(name)):
                    continue
                for base in (match[1], "Blz" + match[1]):
                    if base in self.functions and (not must_call or self.calls_to(name, base)):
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
            if self.calls_to(caller, called):
                result = self.functions[called].returns
                if result not in PRIMITIVES and result != "nothing" and (
                        result == self.functions[caller].returns):
                    return False  # it creates or finds the same thing in another way
                return any(self.calls_to(n, called) for n in self.namesakes[called])
        return False

    def collect_sources(self, generator) -> dict[str, str]:
        return {name: " | ".join(words(t) for t in (
            generator.docs.get(name, ""), plain(generator.gui.title(name)), plain(generator.gui.hint(name)),
            " ".join(generator.comments[name]))) for name in self.functions}

    # ---- text ownership

    def passes_through(self, a: str, b: str) -> bool:
        """Whether one of the two only forwards its parameters to the other."""
        for wrapper, target in ((a, b), (b, a)):
            found = self.calls_to(wrapper, target)
            ours, code = self.functions[wrapper].names, self.functions[wrapper].statements
            # `return Asin(x) * bj_RADTODEG` changes the unit of the result.
            if len(code) == 1 and not re.fullmatch(rf"(call|return|set \w+\s*=)\s*{target}\s*\([^()]*\)", code[0]):
                continue
            # The same in a longer body: `return I2R(GetSoundDuration(s)) * 0.001`.
            scaled = re.compile(rf"\b{target}\s*\([^()]*\)\)*\s*[*/]|[*/]\s*(\w+\()*{target}\s*\(")
            if any(scaled.search(line) for line in code):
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

    def misplaced(self, name: str, sentence: str, has_patch: bool, in_note: bool) -> list[str]:
        """Owners of a sentence that must not be repeated at `name`."""
        key = words(sentence)
        title = re.match(r"\W*'.+?' - ", sentence)
        short = is_short(sentence) and not title and not self.describes_wrapping(name, sentence)
        if short or key in self.sources[name]:
            return []
        owners = self.owners(name, key)
        # Never lose text: some owner has to show it.
        shown = [o for o in owners if o in self.docs and key in self.shown[o]]
        if not shown:
            if owners and not any(self.passes_through(name, o) for o in owners):
                self.returned.append((owners[0], sentence))
                return owners[:1]
            return []
        if "**Patch" in sentence:
            return shown if has_patch else []
        if self.functions[name].is_native and re.search(r"'Last \w+", sentence):
            return shown  # only the wrapper stores the bj_last* variable
        if self.describes_wrapping(name, sentence):
            return shown
        if any(self.passes_through(name, o) for o in shown):
            return []
        if "Desyncs!" in sentence or "global, shared resource" in sentence or "local blocks async" in sentence:
            return []
        # Engine notes on a native also hold for a wrapper that does nothing else.
        if in_note and len(self.functions[name].statements) == 1 and any(self.calls_to(name, o) for o in shown):
            return []
        return shown

    def move_to_owner(self, name: str, comment: DocComment):
        has_patch = any("**Patch" in p[0] and words(plain(p)) in self.sources[name] for p in comment.paragraphs)
        see, kept, dropped = [], [], []
        for unit in split_units(join_blocks(comment.paragraphs)):
            paragraphs = split_paragraphs(unit)
            text = plain(paragraphs[0])
            in_note = text.startswith(("**Note", "**Bug"))
            verbatim = len(paragraphs) > 1 or re.match(r"([-*+]|\d+\.)\s|\||```", text)
            parts = sentences(text)
            if verbatim:  # lists, tables and code: line by line, after the intro
                parts += [plain([line]) for paragraph in paragraphs[1:] for line in paragraph]
            verdicts = [self.misplaced(name, s, has_patch, in_note) for s in parts]
            if verbatim:
                long = [v for s, v in zip(parts, verdicts) if not is_short(s)]
                if long and all(long):
                    see += [v[0] for v in long]
                    dropped.append(text)
                else:
                    kept += paragraphs
                continue
            rest, last = [], False
            for sentence, verdict in zip(parts, verdicts):
                last = bool(verdict) or (last and is_short(sentence))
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
                kept.append(prose(joined))
        if not dropped:
            return
        comment.paragraphs = kept
        owners = list(dict.fromkeys(see))
        for owner in reversed(owners):
            if self.incidental(name, owner):
                self.report["unrelated_not_linked"].append(f"{name} - {owner}")
                comment.remove_see(owner)
                self.docs[owner].remove_see(name)
            elif f"---@see {owner}" not in comment.annotations:
                comment.add_see(owner)
        self.report["text_left_at_owner"].append({"name": name, "owners": owners, "dropped": dropped})
        if not comment.described:
            self.report["described_only_by_see"].append(name)

    def drop_repeats(self, name: str, comment: DocComment):
        units = split_units(join_blocks(comment.paragraphs))
        texts = [" ".join(plain(p) for p in split_paragraphs(u)) for u in units]
        keys = [re.sub(r"^(since|note) ", "", words(t)) for t in texts]
        title = next((t for t in texts if re.match(r"'.+?' - ", t)), None)
        gone = set()
        for i, (unit, text, key) in enumerate(zip(units, texts, keys)):
            if i in gone or len(split_paragraphs(unit)) > 1 or text == title or "```" in text or len(key.split()) < 3:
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
                                  for p in split_paragraphs(u)]

    def link_back(self):
        """Restore text at its owner; link namesakes and owners of moved text both ways."""
        for owner, sentence in self.returned:
            paragraphs = self.docs[owner].paragraphs
            titled = bool(paragraphs) and bool(re.match(r"--- '.+' - ", paragraphs[0][0]))
            paragraphs.insert(int(titled), prose(sentence))
            self.report["text_returned_to_owner"].append([owner, sentence])
        for name, comment in self.docs.items():
            for other in sorted(self.namesakes[name], reverse=True):
                if not comment.links_to(other):
                    comment.add_see(other)
                    self.report["namesakes_linked"].append(f"{name} -> {other}")
        for native, wrapper in self.wrappers.items():
            comment = self.docs[wrapper]
            if not comment.links_to(native):
                comment.add_see(native)
                self.report["pairs_linked"].append(f"{wrapper} -> {native}")
        for entry in self.report["text_left_at_owner"]:
            for owner in entry["owners"]:
                name, comment = entry["name"], self.docs[owner]
                direct = self.calls_to(owner, name) or self.calls_to(name, owner)
                if direct and not self.incidental(name, owner) and not comment.links_to(name):
                    comment.add_see(name)
                    self.report["linked_back"].append(f"{owner} -> {name}")

    def describe_natives(self):
        """A native without any description gets the World Editor hint of its paired wrapper."""
        for name, comment in self.docs.items():
            if self.functions[name].is_native and not comment.described:
                if hint := self.paired_hint(name):
                    comment.paragraphs.insert(0, hint)
                    self.report["hint_of_pair"].append([name, plain(hint)])

    def drop_covered_links(self):
        """A native needs no `@see` to a wrapper that has nothing to add to its text."""
        for name, comment in self.docs.items():
            if not self.functions[name].is_native:
                continue
            text = f" {words(comment.text)} "
            forced = self.overrides[name].other if name in self.overrides else []
            for other in sorted(self.related[name] | self.namesakes[name]):
                line = f"---@see {other}"
                if self.functions[other].is_native or line in forced or line not in comment.annotations:
                    continue
                missing = [s for p in self.docs[other].paragraphs if "**Patch" not in p[0]
                           for s in sentences(plain(p)) if f" {words(s)} " not in text and words(s)
                           and not self.describes_wrapping(name, s)]
                if missing:
                    self.report["wrapper_link_kept"].append([name, other, missing])
                else:
                    comment.remove_see(other)
                    self.report["wrapper_link_dropped"].append(f"{name} -> {other}")

    def share_types(self, name: str, comment: DocComment, native: str, theirs: DocComment):
        """Corrected types and limits of a native also hold for its simple wrapper."""
        arguments = self.calls_to(name, native)[0]
        line_of = {m[1]: m for a in theirs.annotations if (m := ANNOTATION.match(a))}
        found = {}
        for own, p in zip(arguments, self.functions[native].parameters):
            jass = next(q.type for q in self.functions[name].parameters if q.name == own)
            if jass == p.type:
                found[f"param {lua_name(own)}"] = line_of[f"param {lua_name(p.name)}"]
        if self.functions[name].returns == self.functions[native].returns and "return" in line_of:
            found["return"] = line_of["return"]
        for i, line in enumerate(comment.annotations):
            if not (match := ANNOTATION.match(line)) or match[1] not in found:
                continue
            _, type_, rest = found[match[1]].groups()
            # The description stays at the native.
            limits = without_text(rest) if match[1] != "return" else ""
            comment.annotations[i] = f"---@{match[1]} {type_} {merge_param(limits, match[3])}".rstrip()

    def share_variant_limits(self):
        """`CreateUnitByName` and `CreateDestructableZ` are not in the World Editor:

        parameters they have in common with `CreateUnit` get its defaults and limits.
        """
        for name, comment in self.docs.items():
            base = re.sub(r"(ByName|(WithZ|Z))$", "", name)
            if base == name or base not in self.docs:
                continue
            theirs = {(m[1], m[2]): m[3] for a in self.docs[base].annotations if (m := ANNOTATION.match(a))}
            for i, line in enumerate(comment.annotations):
                match = ANNOTATION.match(line)
                if match and match[1] != "return" and match.groups()[:2] in theirs:
                    tag, type_, rest = match.groups()
                    limits = without_text(theirs[tag, type_])
                    comment.annotations[i] = f"---@{tag} {type_} {merge_param(limits, rest)}".rstrip()

    def recommend_natives(self):
        for name, native in self.simple.items():
            comment, theirs = self.docs[name], self.docs[native]
            self.share_types(name, comment, native, theirs)
            if any(a.startswith(f"---@see {native} ") for a in comment.annotations):
                continue  # explained in the overrides
            link = f"---@see {native}"
            if link not in comment.annotations:
                comment.add_see(native)
            comment.annotations[comment.annotations.index(link)] = f"{link} use native instead."
            self.report["native_recommended"].append(f"{name} -> {native}")

    def check_nothing_lost(self):
        final = " | ".join(words(c.text) for c in self.docs.values())
        for entry in self.report["text_left_at_owner"]:
            for text in entry["dropped"]:
                if words(text) not in final:
                    self.report["text_lost"].append([entry["name"], text])

    def report_similar(self, name: str, comment: DocComment):
        """Rewordings of the same fact need a human: list them for override.lua."""
        texts = [t for p in comment.paragraphs if "```" not in (t := plain(p)) and "**Patch" not in t]
        keys = [words(re.sub(r"^'.+?' - ", "", t)).split() for t in texts]
        for (one, a), (other, b) in itertools.combinations(zip(texts, keys), 2):
            if min(len(a), len(b)) >= MIN_SIMILAR and (
                    difflib.SequenceMatcher(None, a, b, autojunk=False).ratio() > SIMILARITY):
                self.report["similar_paragraphs"].append([name, one, other])

    # ---- events

    def list_event_responses(self, others: dict[str, DocComment]):
        """Functions documented as a response to an event are listed at the event."""
        responses = defaultdict(list)
        for name, comment in self.docs.items():
            if re.match(r"(Blz)?(Get|SetEvent)", name):
                for line in comment.annotations:
                    if match := re.match(r"---@see (EVENT_\w+)", line):
                        responses[match[1]].append(name)
        for event, comment in others.items():
            if not event.startswith("EVENT_"):
                continue
            # Damage events are documented for a single unit only.
            found = responses[event] or responses[event.replace("EVENT_PLAYER_UNIT_", "EVENT_UNIT_")]
            text = comment.text
            linked = " ".join(comment.annotations)
            if found := [f"`{n}`" for n in found if f"`{n}`" not in text and not re.search(rf"\b{n}\b", linked)]:
                comment.insert_by_kind(prose(f"Event responses: {', '.join(found)}."))

    def run(self, texts: dict[str, str]) -> dict[str, str]:
        files = {file: LuaDoc(text) for file, text in texts.items()}
        others = {}  # types and globals: only overrides apply to them
        places = {}
        for doc in files.values():
            for name, index in [*doc.classes.items(), *doc.start.items()]:
                start, stop = doc.doc_range(index)
                places[name] = doc, start, stop
                (self.docs if name in self.functions else others)[name] = DocComment(doc.lines[start:stop])
        self.shown = {n: words(c.text) for n, c in self.docs.items()}
        for name, comment in self.docs.items():
            self.move_to_owner(name, comment)
            self.drop_repeats(name, comment)
        self.link_back()
        self.check_nothing_lost()
        nullability.apply(self.functions, self.docs, self.overrides, self.can_be_nil, self.report)
        apply_overrides(self.overrides, others | self.docs, self.report)
        self.describe_natives()
        self.list_event_responses(others)
        self.drop_covered_links()
        self.share_variant_limits()
        self.recommend_natives()
        for name, comment in [*others.items(), *self.docs.items()]:
            # A link with a note replaces the bare one.
            noted = {m[1] for a in comment.annotations if (m := re.match(r"---@see (\w+) ", a))}
            comment.annotations = [a for i, a in enumerate(comment.annotations) if a != f"---@see {name}"
                                   and a.removeprefix("---@see ") not in noted and a not in comment.annotations[:i]]
        for name, comment in self.docs.items():
            self.report_similar(name, comment)
        for name, comment in [*self.docs.items(), *others.items()]:
            doc, start, stop = places[name]
            doc.replace(start, stop, comment.render())
        placed = set()
        return {file: self.place_aliases(doc.render(), placed) for file, doc in files.items()}

    def place_aliases(self, text: str, placed: set[str]) -> str:
        """Aliases with literal members go above the first function that uses them.

        Only once: common.lua comes first, so Blizzard.lua gets what is used only there.
        """
        for name, alias in self.aliases.items():
            if not alias.members or name in placed:
                continue
            used = re.search(rf"^---@(?:param \w+|return) {name}\b", text, re.M)
            if used:
                placed.add(name)
                start = text.rindex("\n\n", 0, used.start()) + 2
                text = text[:start] + "\n".join([alias.head(name), *alias.members]) + "\n\n" + text[start:]
        return text
