# WC3 Lua API meta docs

Annotations for the Warcraft III Lua API (game version 3.0.1), for autocompletion, docs on hover and
type checking in any editor with [LuaLS](https://luals.github.io/), e.g. VS Code with the
[Lua extension](https://marketplace.visualstudio.com/items?itemName=sumneko.lua).

| In `api/` | Contents |
| --- | --- |
| `common.*.lua` | natives, types and constants of `common.j` |
| `Blizzard.*.lua` | BJ functions and `bj_` globals of `blizzard.j`, with their Lua bodies |
| `HiddenNatives.*.lua` | natives missing from both, e.g. `FourCC`, and useful ones from `common.ai` |
| `id/` | ids of units, items, abilities, buffs, orders, tiles and weather |
| `assets/`, `constants/` | paths of models, icons, textures and sounds; animations, attachment points, frame names |

The tables in `id/`, `assets/` and `constants/` only exist for reference.

## Usage

1. Copy the `api` folder into your project, e.g. as `lib/wc3api`.
2. Point LuaLS' `.luarc.json` in the project to that folder:

    ```json
    {
        "runtime.version": "Lua 5.3",
        "workspace.library": ["lib/wc3api"]
    }
    ```

3. Check that autocompletion works in your map's script.

## Sources

- Game files: `common.j`, `blizzard.j` and the World Editor texts (`triggerdata.txt`, `triggerstrings.txt`)
- [lep/jassdoc](https://github.com/lep/jassdoc): function documentation, and the list of hidden natives
- [WurstStdlib2](https://github.com/wurstscript/WurstStdlib2/tree/master/wurst/_wurst/assets): ids, assets and constants
- [Order ID spreadsheet](https://docs.google.com/spreadsheets/d/10hNbIwFr4-y90pS5R9olWNT6lmD8-iZcBOafck58Xm4): `OrderIds.lua`
- Hand-written corrections in `src/override.lua`

All `tools/` scripts are written by GPT 5.6 Sol & Claude Opus 5.6 under my supervision.
The resulting `api/` doesn't have any AI-produced descriptions.

## Contributing

Don't edit `common`, `Blizzard` and `HiddenNatives` in `api/`: they are generated. Put corrections into `src/override.lua`,
which is applied last. It uses the same syntax, and its header lists what it can change.
`src/func_inheritance.json` pairs a native with its most related BJ, so that they share docs and link to each other.

### Updating to a new game version

The game files are not included in this repo.

1. With [Casc Viewer](https://www.hiveworkshop.com/threads/ladiks-casc-viewer.331540/), extract the game's
`scripts` and `ui` folders to `src/scripts` and `src/ui`, and `_locales/enus/ui` to `src/ui/en_us`.
2. Update jassdoc: `git submodule update --init --remote src/jassdoc`.
3. Run `python tools/update_api.py --game-version <version>`. It stops if a correction no longer applies.
4. Look through `similar_paragraphs`, `text_lost` and `copied_text_not_at_owner` in `generated/update_report.json`: these need a human decision.

`HiddenNatives`, `id/`, `assets/` and `constants/` are not updated by this script.
How docs are shared between functions is described at the top of `tools/refine_docs.py`.

### Updating IDs, assets and constants

These come from the internet, not from the game files, so they are as recent as their source:

- `python tools/fetch_wurst_refs.py` converts the latest WurstStdlib2 files to Lua.
It writes everything in `id/`, `assets/` and `constants/`, except `OrderIds.lua`.
- `python tools/fetchOrderIds.py` writes `id/OrderIds.lua` from the spreadsheet.
It reads columns by letter, so check the result if the spreadsheet's layout changes.

Both overwrite the files, so don't edit them by hand. Review the git diff: names and IDs can also disappear upstream.
