"""Prepare French anchors for an accounting scan without changing the export."""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, "tools")
from accounting import find_labelled, load_sections

rows = json.loads(Path("results/cc-preliminary-inquiry-preparation-rules.json").read_text())
sections, _ = load_sections("src-data/laws-lois-xml/fra/lois/C-46.xml", {r["section"] for r in rows})
edge_words = {
    "CC-537-1-c": "sauf lorsque le prévenu est, en application de la partie XVI, autorisé à être en liberté",
    "CC-537-1-i": "sauf s’il est convaincu que cela ne servirait pas au mieux l’intérêt de la justice",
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
