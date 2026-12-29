"""Write api/id/OrderIds.lua from the order ID spreadsheet."""

import csv
import io
import urllib.parse
import urllib.request
from pathlib import Path

SHEET_ID = "10hNbIwFr4-y90pS5R9olWNT6lmD8-iZcBOafck58Xm4"
# F and G hold usages in one particular map.
QUERY = {
    "gid": 0,
    "range": "A2:H",
    "tqx": "out:csv",
    "tq": "select A, B, C, D, E, H where C<>'' or D<>'' or E<>'' or H<>''",
}
OUTPUT_PATH = Path(__file__).resolve().parent.parent / "api/id/OrderIds.lua"


def main():
    url = f"https://docs.google.com/spreadsheets/d/{SHEET_ID}/gviz/tq?{urllib.parse.urlencode(QUERY)}"
    print(url)

    with urllib.request.urlopen(url, timeout=30) as response:
        content = response.read().decode("utf-8")

    rows = csv.reader(io.StringIO(content))

    with OUTPUT_PATH.open("w", encoding="utf-8", newline="\n") as file:
        file.write("---@meta\nIds = Ids or {}\nOrderIds = {\n")

        for row in rows:
            hex_id, dec_id, descr, abilities, orderstring, notes = row

            if abilities:
                file.write(f"\t--- associated with: {abilities}\n")

            if notes:
                notes = notes.replace("\n", "\n\t--- ")
                file.write(f"\t--- {notes}\n")

            row_id = orderstring

            if descr:
                if row_id:
                    file.write(f"\t--- {descr}\n")
                elif " " in descr or "?" in descr:
                    if "'" in descr:
                        row_id = f'["{descr}"]'
                    else:
                        row_id = f"['{descr}']"
                else:
                    row_id = descr

            if not row_id:
                row_id = f"['{hex_id}']"

            if row_id == "cannibalize":
                # Workaround for a known issue
                file.write("\t---@diagnostic disable-next-line: duplicate-index\n")

            file.write(f"\t{row_id} = {hex_id}, -- {dec_id}\n")

        file.write("}\n")


if __name__ == "__main__":
    main()
