"""Convert the id, asset and constant lists of WurstStdlib2 to Lua tables in api/."""

import re
import urllib.request
from pathlib import Path

URL = "https://raw.githubusercontent.com/wurstscript/WurstStdlib2/master/wurst/_wurst/assets"
OUT = Path(__file__).resolve().parent.parent / "api"

FILES = [
    # source, output, top-level Wurst class -> Lua table
    ("AbilityIds", "id/AbilityIds.lua", "Ids.Ability"),
    ("BuffIds", "id/BuffIds.lua", "Ids.Buff"),
    ("ItemIds", "id/ItemIds.lua", "Ids.Item"),
    ("UnitIds", "id/UnitIds.lua", "Ids.Unit"),
    ("Tiles", "id/TileIds.lua", "Ids.Tile"),
    ("WeatherEffects", "id/WeatherIds.lua", "Ids.Weather"),

    ("Abilities", "assets/models/Abilities.lua", "Model.Abilities"),
    ("Buildings", "assets/models/Buildings.lua", "Model.Buildings"),
    ("Doodads", "assets/models/Doodads.lua", "Model.Doodads"),
    ("Environment", "assets/models/Environment.lua", "Model.Environment"),
    ("Objects", "assets/models/Objects.lua", "Model.Objects"),
    ("UI", "assets/models/UI.lua", "Model.UI"),
    ("Units", "assets/models/Units.lua", "Model.Units"),

    ("Icons", "assets/Icons.lua", "Icon"),
    ("PathingMaps", "assets/PathingMaps.lua", "PathingMap"),
    ("Sounds", "assets/Sounds.lua", "Sound"),
    ("Textures", "assets/Textures.lua", "Texture"),

    ("AttachmentPoints", "constants/AttachmentPoints.lua", None),
    ("FramehandleNames", "constants/FramehandleNames.lua", None),
    ("Soundsets", "constants/Soundsets.lua", None),
    # Animations are handled separately
]

CLASS = re.compile(r"^([ \t]*)public (?:static )?class (\w+)\s*$")
CONST = re.compile(r"^([ \t]*)static constant\s+")
DOC = re.compile(r"(?ms)^([ \t]*)/\*\*(.*?)\*/")


def fetch(name: str) -> str:
    with urllib.request.urlopen(f"{URL}/{name}.wurst", timeout=30) as r:
        return r.read().decode()


def docs_to_lua(source: str) -> str:
    def replace(match):
        indent, body = match.groups()
        lines = [line.strip().lstrip("*").strip() for line in body.splitlines()]
        return "\n".join(indent + "---" + (f" {line}" if line else "") for line in lines)
    return DOC.sub(replace, source)


def transpile(source: str, root_name: str | None = None) -> str:
    source = docs_to_lua(source)
    out, classes = [], []
    disabled_indent = None

    for line in source.splitlines():
        stripped = line.strip()
        indent = len(line) - len(line.lstrip(" \t"))

        if stripped.startswith(("package ", "import ")):
            continue

        if disabled_indent is not None:
            if stripped and indent <= disabled_indent:
                disabled_indent = None
            else:
                out.append(re.sub(r"^([ \t]*)", r"\1-- ", line))
                continue

        # Keep unsupported helper functions as comments rather than losing them.
        if stripped.startswith("static function "):
            disabled_indent = indent
            out.append(re.sub(r"^([ \t]*)", r"\1-- ", line))
            continue

        # Close indentation-based Wurst classes before the next peer/parent line.
        if stripped:
            while classes and indent <= classes[-1]:
                class_indent = classes.pop()
                out.append(" " * class_indent + ("}," if classes else "}"))

        match = CLASS.match(line)
        if match:
            prefix, name = match.groups()
            if not classes and root_name:
                name = root_name
            out.append(f"{prefix}{name} = {{")
            classes.append(indent)
            continue

        if CONST.match(line):
            line = CONST.sub(r"\1", line)
            if " //" in line:
                line = line.replace(" //", ", --", 1)
            else:
                line += ","

        elif stripped.startswith("//"):
            line = line.replace("//", "--", 1)

        out.append(line)

    while classes:
        class_indent = classes.pop()
        out.append(" " * class_indent + ("}," if classes else "}"))

    header = "---@meta\n"
    if root_name and "." in root_name:
        parent = root_name.split(".")[0]
        header += f"{parent} = {parent} or {{}}\n"
    return header + "\n".join(out).strip() + "\n"


def animations(source: str) -> str:
    source = source.replace(
        "tuple animationData(int idx, real duration)",
        "---@param id integer\n---@param duration number\n"
        "local function animationData(id, duration) return { id = id, dur = duration } end",
    )
    return transpile(source, "Model.Animation")


def write(relative: str, content: str):
    path = OUT / relative
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8", newline="\n")
    print(path)


def main():
    for source, output, root_name in FILES:
        write(output, transpile(fetch(source), root_name))
    write("assets/ModelAnimations.lua", animations(fetch("UnitAnimations")))


if __name__ == "__main__":
    main()
