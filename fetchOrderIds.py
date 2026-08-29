import requests
import csv
import urllib.parse

def getQuery(sheetId, query):
    return f"https://docs.google.com/spreadsheets/d/{sheetId}/gviz/tq?{urllib.parse.urlencode(query)}"

OrderId_sheetId = "10hNbIwFr4-y90pS5R9olWNT6lmD8-iZcBOafck58Xm4"
OrderId_query = {
    'gid': 0,
    'range': 'A2:F',
    'tqx': 'out:csv',
    'tq': "select A, B, C, D, E, F where C<>'' or D<>'' or E<>'' or F<>''"
}

url = getQuery(OrderId_sheetId, OrderId_query)
print(url)

with requests.Session() as s:
    download = s.get(url)
    decoded_content = download.content.decode('utf-8')
    cr = csv.reader(decoded_content.splitlines(), delimiter=',')
    my_list = list(cr)

    file = open(r'lua_reference/obj_IDs/OrderIds.lua', 'w')
    file.write("OrderIds = {\n")
    for row in my_list:

        (hexId, decId, descr, abilities, orderstring, notes) = row
        if abilities != '':
            file.write(f"\t--- associated with: {abilities}\n")
        if notes != '':
            notes.replace("\n", "\n\t--- ")
            file.write(f"\t--- {notes}\n")


        row_id = orderstring
        if descr != '':
            if row_id != '':
                file.write(f"\t--- {descr}\n")
            else:
                if ' ' in descr or '?' in descr:
                    if "'" in descr:
                        row_id = f"[\"{descr}\"]"
                    else:
                        row_id = f"['{descr}']"
                else:
                    row_id = descr
        if row_id == '':
            row_id = f"['{row[0]}']"

        if row_id == 'cannibalize':
            # Workaround for a known issue
            file.write("\t---@diagnostic disable-next-line: duplicate-index")
        file.write(f"\t{row_id} = {row[0]}, -- {row[1]}\n")
    file.write("}\n")
