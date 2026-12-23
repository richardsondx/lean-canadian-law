"""Check replacement spans against both June 18, 2026 I-3.3 XML files."""
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

LIMS = "{http://justice.gc.ca/lims}"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read_spans(path, ids, quotes):
    root = ET.parse(path).getroot()
    require(root.get(LIMS + "pit-date") == "2026-06-18", f"{path}: check version")
    texts = {}
    for node in root.iter():
        ident = node.get(LIMS + "id")
        if ident in ids:
            text = node.find("Text")
            require(text is not None, f"{path}: no Text in {ident}")
            texts[ident] = " ".join("".join(text.itertext()).split())
    definition, sub33, sub34 = (texts[key] for key in ids)
    edits = []
    for text in (sub33, sub34):
        pair = [item.strip() for item in re.findall(quotes, text)]
        require(len(pair) == 2, f"{path}: expected one substitution")
        require(definition.count(pair[0]) == 1, f"{path}: target not unique")
        edits.append(pair)
    return definition, edits[0], edits[1]


def check(base):
    en, (en33, replace33), (en34, replace34) = read_spans(
        base / "eng/acts/I-3.3.xml", ("318253", "286010", "286012"), "“([^”]+)”"
    )
    fr, (fr33, autre33), (fr34, autre34) = read_spans(
        base / "fra/lois/I-3.3.xml", ("309386", "278937", "278939"), "«([^»]+)»"
    )
    require(en34 + " " + en33 in en, "English targets no longer adjacent")
    require(en33.startswith("or ") and replace33.startswith("or "), "English connective")
    require("other than shares of a specified class" in replace34, "English exclusion")
    require(en.replace(en33, replace33).replace(en34, replace34) ==
            en.replace(en34, replace34).replace(en33, replace33), "English edit order")
    require(fr34.endswith(fr33) and fr33.startswith("ou "), "French target overlap")
    require("sauf des actions d’une catégorie exclue" in autre34, "French exclusion")
    require("et de toute autre société" in autre34, "French connective")
    require(fr33 not in fr.replace(fr34, autre34), "French shorter target survived")
    # The shorter replacement extends the old phrase. Replacing it first
    # leaves the wider target intact, with the new qualification as a suffix.
    require(autre33.startswith(fr33), "French restriction no longer appends")
    require(fr34 in fr.replace(fr33, autre33), "French wider target lost")
    require(fr.replace(fr33, autre33).replace(fr34, autre34) !=
            fr.replace(fr34, autre34).replace(fr33, autre33), "French edits now commute")


if __name__ == "__main__":
    base = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("src-data/laws-lois-xml")
    check(base)
    print("Verified English and French replacement spans and order effects.")
