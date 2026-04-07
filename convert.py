import json
from openpyxl import load_workbook

wb = load_workbook("words.xlsx")
ws = wb.active

words = []
for row in ws.iter_rows(min_row=2, values_only=True):
    en, zh = row[0], row[1]
    if en and zh:
        words.append({"en": str(en).strip(), "zh": str(zh).strip()})

with open("words.json", "w", encoding="utf-8") as f:
    json.dump(words, f, ensure_ascii=False, indent=2)

print(f"Done: {len(words)} words written to words.json")
