"""Prepare French anchors for an accounting scan without changing the export."""
import json
import re
import sys
from xml.etree import ElementTree as ET
from pathlib import Path

sys.path.insert(0, "tools")
from accounting import find_labelled, load_sections

rows = json.loads(Path("results/cc-trial-jurisdiction-rules.json").read_text())
sections, _ = load_sections("src-data/laws-lois-xml/fra/lois/C-46.xml", {r["section"] for r in rows})
edge_words = {
    "CC-554-1": "Sous réserve du paragraphe (2)",
    "CC-555-1.1": "vous êtes réputé avoir choisi d’être jugé par un tribunal composé d’un juge et d’un jury",
    "CC-555.1-1.1": "vous êtes réputé avoir choisi d’être jugé par un tribunal composé d’un juge et d’un jury",
    "CC-555.1-4": "contrairement à l’article 555",
    "CC-557": "à l’exception des paragraphes 540(7) à (9)",
    "CC-558": "sous réserve des autres dispositions de la présente partie",
}
for row in rows:
    node = sections[row["section"]]
    for label in re.findall(r"\(([^)]+)\)", row["provision"]):
        node = find_labelled(node, label)
        assert node is not None, row["id"]
    row["quote"] = " ".join("".join(node.find("Text").itertext()).split())
    packet_text = " ".join("".join(node.itertext()).split())
    for edge in row["overrides"]:
        edge["words"] = edge_words[row["id"]]
        assert edge["words"] in packet_text, row["id"]
Path(sys.argv[1]).write_text(json.dumps(rows, ensure_ascii=False))

if len(sys.argv) > 2:
    # Accounting's currency parser expects "$5,000". The equivalent French
    # suffix spelling followed by a comma misparses as an empty numerator.
    # Keep the untouched French authority for all legal/anchor review.
    xml = Path("src-data/laws-lois-xml/fra/lois/C-46.xml").read_text()
    root = ET.fromstring(xml)
    scope = {row["section"] for row in rows}
    for section in root.findall(".//Body/Section"):
        if section.findtext("Label") not in scope:
            continue
        for element in section.iter():
            if element.text:
                element.text = re.sub(r"5[  ]000 \$", "$5,000", element.text)
            if element.tail:
                element.tail = re.sub(r"5[  ]000 \$", "$5,000", element.tail)
    ET.ElementTree(root).write(sys.argv[2], encoding="utf-8")
