#!/usr/bin/env python3
"""Require one VERIFIED outcome per binding, distinguishing errors from refutations."""

import json
import os
import sys

CHECK_JSON = "semantica-check.json"

REQUIRED = {
    "calaw-cwb-122.7-2-single-arithmetic",
    "calaw-oas-7-3-floor",
    "calaw-cc-222-1-homicide",
    "calaw-cc-222-causation",
    "calaw-cc-222-5-pathways",
    "calaw-cc-222-outcome",
    "calaw-cc-222-divergence",
    "calaw-cc-222-scenario-input",
}


def main() -> int:
    lines = []

    def emit(text=""):
        lines.append(text)
        print(text)

    def finish(code):
        summary = os.environ.get("GITHUB_STEP_SUMMARY")
        if summary:
            with open(summary, "a", encoding="utf-8") as fh:
                fh.write("\n".join(lines) + "\n")
        return code

    emit("## Semantic checks")
    emit("")

    try:
        with open(CHECK_JSON, encoding="utf-8") as fh:
            payload = json.load(fh)
        outcomes = payload["bindings"]
        if not isinstance(outcomes, list) or not all(
            isinstance(row, dict) and isinstance(row.get("semantic_id"), str)
            for row in outcomes
        ):
            raise ValueError("invalid bindings array")
    except Exception as exc:  # missing file, bad JSON, wrong shape
        emit(f"ERROR: no readable check output at {CHECK_JSON} ({exc}).")
        emit("The run broke before or during the check. This is an")
        emit("operational error, not a refutation of any binding.")
        return finish(1)

    if not outcomes:
        emit("ERROR: the check reported no bindings at all.")
        emit("semantic/bindings.json should have produced outcomes;")
        emit("treat this as an operational error, not a refutation.")
        return finish(1)

    seen = set()
    refuted = []
    errors = []
    for outcome in outcomes:
        semantic_id = outcome.get("semantic_id")
        state = outcome.get("state")
        emit(f"- {semantic_id}: {state} ({outcome.get('action')})")
        if semantic_id in seen:
            errors.append((semantic_id, "duplicate"))
        seen.add(semantic_id)
        if state == "REFUTED":
            refuted.append(semantic_id)
        elif state != "VERIFIED":
            errors.append((semantic_id, state))
        if state != "VERIFIED":
            for reason in outcome.get("reasons") or []:
                emit(f"  - {str(reason)[:500]}")

    emit("")
    errors.extend((sid, "missing") for sid in sorted(REQUIRED - seen))
    if refuted:
        emit(f"FAIL: REFUTED: {', '.join(refuted)}.")
        emit("A meaning proof broke: the code and the recorded")
        emit("interpretation disagree. The reasons above name the case.")
        return finish(1)
    if errors:
        detail = ", ".join(f"{sid} ({state})" for sid, state in errors)
        emit(f"FAIL (error, not a refutation): {detail}.")
        return finish(1)
    emit("PASS: all required bindings verified.")
    return finish(0)


if __name__ == "__main__":
    sys.exit(main())
