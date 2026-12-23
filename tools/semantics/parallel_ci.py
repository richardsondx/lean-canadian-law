"""Partition fresh CLI runs, replay against the full project and join all results."""
import json
from pathlib import Path
import shutil
import sys

import v2


def partition(index, count):
    if not 0 <= index < count:
        raise ValueError("invalid partition")
    all_rows = v2.read(v2.SEM / "bindings.json")
    if len(all_rows) != len(v2.REQUIRED) or {r["semantic_id"] for r in all_rows} != v2.REQUIRED:
        raise ValueError("incomplete manifest")
    return all_rows[index::count]


def collect(count):
    rows = []
    for index in range(count):
        part = v2.read(Path(f"reports/verified-{index}/semantica-check.json"))["bindings"]
        expected = {b["semantic_id"] for b in partition(index, count)}
        if len(part) != len(expected) or {b["semantic_id"] for b in part} != expected:
            raise ValueError(f"partition {index} has missing or unexpected results")
        if any(b["state"] != "VERIFIED" or b["action"] != "verified" for b in part):
            raise ValueError(f"partition {index} did not fully verify")
        rows.extend(part)
    Path("semantica-check.json").write_text(json.dumps({"bindings": rows}))


if __name__ == "__main__":
    mode, total, *args = sys.argv[1:]
    count = int(total)
    if count < 1:
        raise ValueError("expected a positive partition count")
    manifest = v2.PROJECT / "semantic/bindings.json"
    if mode == "collect":
        collect(count)
    elif mode == "split":
        manifest.write_text(json.dumps(partition(int(args[0]), count)))
    elif mode == "replay":
        ids = {b["semantic_id"] for b in partition(int(args[0]), count)}
        shutil.copyfile(v2.SEM / "bindings.json", manifest)
        v2.replay(v2.PROJECT, False, jobs=2, subset=ids)
    else:
        raise ValueError(mode)
