"""Reconstruct pending source spans from pinned Justice Canada XML."""
import hashlib
import json
import subprocess
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from law_history import PIN, ROOT, paths
from semantics.source_provider import section_text, span


def main():
    root = ROOT / ".lake/semantic-xml"
    pending = json.loads((ROOT / "results/meaning-pins.json").read_text())
    history = json.loads((ROOT / "results/lift-history.json").read_text())
    if pending["snapshot"] != PIN or history["baseline"] != PIN:
        raise ValueError("snapshot mismatch")
    def fetch(pair):
        code, lang = pair
        entry, = [s for s in history["laws"][code] if s["commit"] == PIN]
        relative = paths(code)[lang]
        path = root / relative
        url = f"https://raw.githubusercontent.com/justicecanada/laws-lois-xml/{PIN}/{relative}"
        path.parent.mkdir(parents=True, exist_ok=True)
        if not path.is_file():
            subprocess.run(["curl", "-fsSL", "--retry", "3", url, "-o", str(path)], check=True)
        if hashlib.sha256(path.read_bytes()).hexdigest() != entry[lang]["sha256"]:
            raise ValueError(f"snapshot digest mismatch {relative}")

    codes = sorted({s.split(":")[1] for s in pending["pins"]})
    with ThreadPoolExecutor(max_workers=4) as pool:
        list(pool.map(fetch, [(c, lang) for c in codes for lang in ("en", "fr")]))
    spans = {}
    for source_id, pins in sorted(pending["pins"].items()):
        prefix, code, label = source_id.split(":")
        if prefix != "laws-lois-xml":
            raise ValueError(source_id)
        spans[source_id] = {}
        for lang in ("en", "fr"):
            record = span(source_id, lang, section_text(root, lang, code, label))
            if record["sha256"] != pins[lang]:
                raise ValueError(f"pin mismatch {source_id} {lang}")
            spans[source_id][lang] = record
    result = {"blocks": pending["blocks"], "spans": spans}
    (ROOT / ".lake/next_sources.json").write_text(json.dumps(result, ensure_ascii=False))
    print(f"Replayed {len(spans)} bilingual spans")


if __name__ == "__main__":
    main()
