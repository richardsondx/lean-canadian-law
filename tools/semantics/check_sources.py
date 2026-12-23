"""Replay each interpretation against the pinned Justice Canada XML files."""
import json
import re
import sys
import subprocess
from pathlib import Path

from source_provider import relative_path, section_text, subsection_text, span

root = Path(sys.argv[1])
revision = Path("docs/source-commit.txt").read_text().strip()
if not re.fullmatch("[0-9a-f]{40}", revision):
    raise ValueError("expected full Justice Canada commit")
downloaded = set()
for path in sorted(Path("semantic/interpretations").glob("*.json")):
    bundle = json.loads(path.read_text())
    if bundle["snapshot_revision"] != revision[:7]:
        raise ValueError(f"{path}: snapshot mismatch")
    for record in bundle["spans"]:
        source, lang = record["source_id"], record["language"]
        prefix, act, label = source.split(":")
        if prefix != "laws-lois-xml":
            raise ValueError(f"unsupported source {source}")
        relative = relative_path(act, lang)
        if "--fetch" in sys.argv and relative not in downloaded:
            (root / relative).parent.mkdir(parents=True, exist_ok=True)
            url = f"https://raw.githubusercontent.com/justicecanada/laws-lois-xml/{revision}/{relative}"
            subprocess.run(["curl", "-fsSL", "--retry", "3", url, "-o", str(root / relative)], check=True)
            downloaded.add(relative)
        match = re.fullmatch(r"([^()]+)(\([^)]+\))?", label)
        section, sub = match.groups()
        text = (subsection_text(root, lang, act, section, sub) if sub
                else section_text(root, lang, act, section))
        if record != span(source, lang, text):
            raise ValueError(f"{path}: {source} {lang} differs from {revision}")
    print(f"Checked {path}")
