"""Collect bilingual section evidence at two immutable Justice XML commits."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import date
import gzip
import hashlib
import json
import re
import time
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

from generate import repeal_only
from law_history import LIMS, PIN, ROOT, normalize, paths, status

HISTORICAL = "c9cac9129b7dd42752ea5b0c62202c283c10a416"
BASE = "https://raw.githubusercontent.com/justicecanada/laws-lois-xml"
LANG = "{http://www.w3.org/XML/1998/namespace}lang"


def registry_codes():
    registry = json.loads((ROOT / "docs/rules-blocks.json").read_text())
    return sorted({b["act"].rsplit("(", 1)[1].rstrip(")") for b in registry["blocks"]
                   if b["status"] == "done"} | {"SOR/2002-184", "C.R.C., c. 945"})


def source_url(commit, path):
    if not re.fullmatch("[0-9a-f]{40}", commit):
        raise ValueError("An immutable Git commit is required")
    return f"{BASE}/{commit}/{path}"


def read_source(stream, commit, path, lang, expected=None):
    """Hash uncompressed XML bytes and discard each completed top-level section."""
    digest = hashlib.sha256()
    parser = ET.XMLPullParser(events=("start", "end"))
    stack, seen, sections = [], set(), {}
    root = None
    while chunk := stream.read(65536):
        digest.update(chunk)
        parser.feed(chunk)
        for event, node in parser.read_events():
            if event == "start":
                stack.append(node.tag)
                if root is None:
                    root = node
                    if root.tag not in ("Statute", "Regulation") or root.get(LANG) != lang:
                        raise ValueError(f"Unexpected XML root or language for {path}")
                continue
            if len(stack) == 3 and stack[1:] == ["Body", "Section"]:
                label = (node.findtext("Label") or "").strip().rstrip(".")
                if label in seen:
                    sections.pop(label, None)
                elif label and node.find("Repealed") is None and node.get("in-force") != "no":
                    body = " ".join("".join(c.itertext()) for c in node
                                    if c.tag not in ("Label", "MarginalNote", "HistoricalNote"))
                    if body.strip() and not repeal_only(body):
                        data = json.dumps(normalize(node), ensure_ascii=False).encode()
                        sections[label] = hashlib.sha256(data).hexdigest()
                seen.add(label)
                if label and (node.find(".//Repealed") is not None and repeal_only(
                        " ".join("".join(c.itertext()) for c in node if c.tag != "Label").strip())):
                    sections["repealed:" + label] = hashlib.sha256(
                        json.dumps(normalize(node), ensure_ascii=False).encode()).hexdigest()
            if node.tag == "Schedule" and path.endswith(("/C-46.xml", "/E-15.xml")):
                text = " ".join("".join(node.itertext()).split())
                for title, labels in [
                    (("SCHEDULE [to Part XXV](", "ANNEXE [de la partie XXV]("), ["Sch. [to Part XXV]"]),
                    (("SCHEDULE VIII(", "ANNEXE VIII("), ["Sch. VIII"]),
                    (("SCHEDULE IX(", "ANNEXE IX("), ["Sch. IX"])]:
                    if text.startswith(title):
                        for key in labels:
                            sections[key] = hashlib.sha256(
                                json.dumps(normalize(node), ensure_ascii=False).encode()).hexdigest()
            if len(stack) == 3 and "Schedule" not in stack:
                node.clear()
            stack.pop()
    parser.close()
    current = root.get(LIMS + "current-date", "")
    if date.fromisoformat(current).isoformat() != current:
        raise ValueError(f"Invalid date in {path}")
    meta = dict(path=path, url=source_url(commit, path), date=current,
                sha256=digest.hexdigest(), status=status(root))
    if expected and any(expected[k] != meta[k] for k in ("date", "sha256", "status", "path")):
        raise ValueError(f"Archive evidence mismatch for {path}")
    if not sections:
        raise ValueError(f"No body sections in {path}")
    return meta, sections


def fetch(commit, path, lang, expected=None):
    req = urllib.request.Request(source_url(commit, path), headers={"Accept-Encoding": "gzip"})
    for attempt in range(3):
        try:
            with urllib.request.urlopen(req, timeout=60) as response:
                if response.status != 200:
                    raise ValueError(f"Expected full XML for {path}, got {response.status}")
                stream = gzip.GzipFile(fileobj=response) if response.headers.get("Content-Encoding") == "gzip" else response
                return read_source(stream, commit, path, lang, expected)
        except (OSError, EOFError, ET.ParseError):
            if attempt == 2:
                raise
            time.sleep(2 ** attempt)


def bilingual(commit, en, fr):
    if en[0]["date"] != fr[0]["date"]:
        raise ValueError("English and French current-to dates differ")
    labels = sorted(en[1].keys() & fr[1].keys())
    if not labels:
        raise ValueError("No bilingual sections")
    return {"commit": commit, "date": en[0]["date"], "en": en[0], "fr": fr[0],
            "sections": {k: {"en": en[1][k], "fr": fr[1][k]} for k in labels}}


def collect(codes, archive, load=fetch):
    if archive["baseline"] != PIN:
        raise ValueError("Unexpected baseline in law-history.json")
    result = {"baseline": PIN, "historical": HISTORICAL, "gateCoverage": "none", "laws": {}}
    def observation(job):
        code, commit = job
        prior = archive["laws"].get(code, {}).get("baseline", {}) if commit == PIN else {}
        records = {lang: load(commit, path, lang, prior.get(lang))
                   for lang, path in paths(code).items()}
        return code, bilingual(commit, **records)
    with ThreadPoolExecutor(max_workers=4) as pool:
        jobs = [(code, commit) for code in codes for commit in (HISTORICAL, PIN)]
        for code, record in pool.map(observation, jobs):
            result["laws"].setdefault(code, []).append(record)
    for code, (first, last) in result["laws"].items():
        if first["date"] > last["date"]:
            raise ValueError(f"Current-to dates reversed for {code}")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=ROOT / "results/lift-history.json")
    args = parser.parse_args()
    archive = json.loads((ROOT / "results/law-history.json").read_text())
    history = collect(registry_codes(), archive)
    args.out.write_text(json.dumps(history, ensure_ascii=False, sort_keys=True, indent=2) + "\n")


if __name__ == "__main__":
    main()
