"""Verify bilingual source spans for encoded rules in the fixed 120-block baseline."""
import argparse
import gzip
import hashlib
import json
import re
import time
import urllib.request
from collections import defaultdict

from lxml import etree

from law_history import PIN, ROOT, paths
from semantics.source_provider import PINNED_REVISION, _text, span


def read(path):
    return json.loads((ROOT / path).read_text())


def inventory():
    baseline = read("tools/meaning-baseline.json")
    if baseline["snapshot"] != PIN or not PIN.startswith(PINNED_REVISION):
        raise ValueError("Snapshot mismatch")
    pending = defaultdict(list)
    for block, item in baseline["blocks"].items():
        code = item["code"]
        if block in ("pilot-ita", "pilot-cc"):
            rules = read("results/f6-rules.json")[code]
        else:
            stem = "stage1-cwb" if block == "ita-cwb" else block
            rules = read(f"results/{stem}-rules.json")
        ids = sorted(r["id"] for r in rules)
        digest = hashlib.sha256("\n".join(ids).encode()).hexdigest()
        if len(set(ids)) != len(ids) or digest != item["rules_sha256"]:
            raise ValueError(f"Baseline inventory mismatch: {block}")
        for rule in rules:
            instrument = code
            if block.startswith("pcmltfr-"):
                # The five Act definitions in block A all cite section 2.
                if not (block.endswith("-a") and rule["section"] == "2"):
                    instrument = "SOR/2002-184"
            if block == "ita-cca" and rule["id"].startswith("ITR-"):
                instrument = "C.R.C., c. 945"
            pending[instrument].append((block, rule))
    return pending


def source(meta, code, lang):
    path = paths(code)[lang]
    url = f"https://raw.githubusercontent.com/justicecanada/laws-lois-xml/{PIN}/{path}"
    if meta["url"] != url or meta["path"] != path:
        raise ValueError(f"Unexpected path {path}")
    request = urllib.request.Request(url, headers={"Accept-Encoding": "gzip"})
    for attempt in range(3):
        try:
            with urllib.request.urlopen(request, timeout=60) as response:
                stream = gzip.GzipFile(fileobj=response) if response.headers.get("Content-Encoding") == "gzip" else response
                digest = hashlib.sha256()
                parser = etree.XMLParser(resolve_entities=False, no_network=True)
                while data := stream.read(65536):
                    digest.update(data)
                    parser.feed(data)
                tree = parser.close()
            if digest.hexdigest() != meta["sha256"]:
                raise ValueError(f"Digest mismatch {path}")
            return tree
        except (OSError, EOFError, etree.XMLSyntaxError):
            if attempt == 2:
                raise
            time.sleep(2 ** attempt)


def index(tree, code, needed):
    # Match the source provider's first-label rule, including punctuation.
    nodes = {}
    for sec in tree.iter("{*}Section"):
        label = sec.find("./{*}Label")
        if label is not None and (key := _text(label)) in needed:
            nodes.setdefault(key, sec)
    if code == "E-15":
        for sch in tree.iter("{*}Schedule"):
            label = sch.find(".//{*}Label")
            if label is None:
                continue
            title = _text(label).upper()
            if title in ("SCHEDULE VIII", "ANNEXE VIII"):
                nodes["Sch. VIII"] = sch
            elif title in ("SCHEDULE IX", "ANNEXE IX"):
                for group in sch.iter("{*}Group"):
                    heading = group.find("./{*}GroupHeading/{*}Label")
                    if heading is None:
                        continue
                    match = re.fullmatch(r"(?:PART|PARTIE) ([IVX]+)", _text(heading).upper())
                    if match:
                        nodes["Sch. IX, Part " + match[1]] = group
    return {key: _text(node) for key, node in nodes.items() if key in needed}


def fold(value):
    return value.casefold().replace("’", "'").replace("‘", "'")


def compile_pins():
    evidence = read("results/lift-history.json")
    if evidence["baseline"] != PIN:
        raise ValueError("Historical evidence does not match baseline")
    pins, blocks, review, unmapped = {}, defaultdict(dict), defaultdict(list), defaultdict(dict)
    spacing, typography, french = defaultdict(list), defaultdict(list), defaultdict(list)
    for code, rows in sorted(inventory().items()):
        snapshot, = [r for r in evidence["laws"][code] if r["commit"] == PIN]
        needed = {r["section"] for _, r in rows}
        text = {lang: index(source(snapshot[lang], code, lang), code, needed)
                for lang in ("en", "fr")}
        for block, rule in rows:
            key, label = rule["id"], rule["section"]
            source_id = f"laws-lois-xml:{code}:{label}"
            missing = [lang for lang in text if not text[lang].get(label)]
            if missing:
                unmapped[block][key] = source_id + " missing " + ",".join(missing)
                continue
            if source_id not in pins:
                pins[source_id] = {lang: span(source_id, lang, values[label])["sha256"]
                                   for lang, values in text.items()}
            blocks[block][key] = source_id
            quote = " ".join(rule.get("quote", "").split())
            lang = "fr" if block == "cc-trial-election-re-election" and key.endswith("-FR") else "en"
            if lang == "fr":
                french[block].append(key)
            original = text[lang][label]
            if quote and quote in original:
                continue
            # These relaxed comparisons are triage only. Neither changes the pin.
            needle, haystack = "".join(quote.split()), "".join(original.split())
            if needle and needle in haystack:
                spacing[block].append(key)
            elif needle and fold(needle) in fold(haystack):
                typography[block].append(key)
            else:
                review[block].append(key)
    mapped = sum(map(len, blocks.values()))
    missing = sum(map(len, unmapped.values()))
    totals = dict(blocks=len(blocks.keys() | unmapped.keys()), missingRules=mapped + missing,
                  mapped=mapped, unmapped=missing, bilingualSpans=len(pins),
                  quoteReview=sum(map(len, review.values())),
                  spacingOnly=sum(map(len, spacing.values())),
                  typography=sum(map(len, typography.values())))
    totals["exact"] = mapped - totals["quoteReview"] - totals["spacingOnly"] - totals["typography"]
    return dict(snapshot=PIN, pins=pins, blocks=blocks, quoteReview=review,
                unmapped=unmapped, spacingOnly=spacing, typography=typography, frenchQuotes=french, totals=totals)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    out = ROOT / "results/meaning-pins.json"
    result = compile_pins()
    print(result["totals"])
    if args.check:
        if read(out) != result:
            raise SystemExit("meaning-pins.json is stale")
    else:
        out.write_text(json.dumps(result, sort_keys=True, indent=2, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
