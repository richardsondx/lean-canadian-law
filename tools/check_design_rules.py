#!/usr/bin/env python3
"""Design Plan v2 checks.

Rules are in docs/design-plan.md. In the warn-first phase this
script prints warnings and exits 0. A warning becomes a failure
only in the pull request that lands the core feature the rule
describes, per the plan. Check 5 (the closing section) is past
that point: the shape is settled, every slice on main passes,
and the maintainer promoted it to a hard failure on Dec 11, 2026,
so check 5 reports errors and this script exits 1 when it finds
one. The other checks still warn only. Checks must pass clean of
errors on main as it stands: a crash here is a bug in this script.

Checks:
1. No `sorry`, `admit`, or `native_decide` in CaLaw/ or Rules/.
2. docs/rules-blocks.json parses, block IDs are unique, and every
   status is one of the known values.
3. docs/scoring-v2.json parses and carries the eight v2 weights.
4. Any federalPicture data found in the tree validates its
   schemaVersion and block stage values against
   docs/federal-picture.schema.json (light check, no dependency).
5. Every rules slice carries its closing section: the
   sectionLabels list and the five closing kernel theorems named
   in docs/rule-shape.md (ids_unique, sections_exist,
   provisions_match_sections, quotes_present, overrides_resolve).
   A slice is a Lean file under CaLaw/Rules/ or Rules/ that
   defines the block's rules (individual rule values, the
   aggregated `rules` list, or both); Properties files prove
   extra theorems over a slice and are not slices. A slice that splits
   its rules into rulesPart lists may prove a closing theorem
   part by part (<name>_part_N, one per part). This check is
   enforced: a missing closing section is an error, not a warning.
6. Every block with status "done" carries its statement hash in
   its registry notes ("Statement hash: stmt-..."). The hash is
   what the claim, the pull request, and the registry note are
   checked against each other with; a done block with no hash
   on record cannot be re-checked and its verification runs
   cannot be labelled against it.
7. Every block at the logic-lifted stage in a federal-picture
   overlay is named in the overlay's note text. The note is the
   public record of what a lift did and what debt remains; a
   stage flip whose note never names the block leaves that
   record silent. Approximation: this script reads the tree,
   not a branch diff, so it checks every lifted block in the
   tree. On a lift branch the newly lifted block is the
   branch's own, so a silent note warns there first; blocks
   lifted earlier already carry their paragraphs.
8. The generator of every lifted block declares the drafting
   family and the second reading family in header lines
   ("Drafter:" or "Drafting family:", and "Reader:" or
   "Reading family:"). A lift whose families are on record
   nowhere cannot be labelled at review. The generator is
   tools/rules_<block-id>.py, or the tools/rules_*.py file the
   block's registry notes name. Same approximation as check 7:
   blocks lifted before this rule existed warn until their
   generators gain the header.
"""
import json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
warnings = []
errors = []

def warn(msg):
    warnings.append(msg)
    print(f"::warning::design-rules: {msg}")

def error(msg):
    errors.append(msg)
    print(f"::error::design-rules: {msg}")

# 1. sorry scan
pat = re.compile(r"\b(sorry|admit|native_decide)\b")
for base in ("CaLaw", "Rules"):
    d = os.path.join(ROOT, base)
    if not os.path.isdir(d):
        continue
    for dirpath, _, files in os.walk(d):
        for f in files:
            if f.endswith(".lean"):
                path = os.path.join(dirpath, f)
                for i, line in enumerate(open(path, encoding="utf-8", errors="replace"), 1):
                    if pat.search(line) and not line.strip().startswith("--"):
                        warn(f"{os.path.relpath(path, ROOT)}:{i}: forbidden token in Lean file")

# 2. registry
try:
    reg = json.load(open(os.path.join(ROOT, "docs/rules-blocks.json")))
    ids = [b["id"] for b in reg["blocks"]]
    if len(ids) != len(set(ids)):
        warn("rules-blocks.json: duplicate block IDs")
    for b in reg["blocks"]:
        if b.get("status") not in ("done", "claimed", "unclaimed", "in-progress"):
            warn(f"rules-blocks.json: block {b.get('id')} has unknown status {b.get('status')!r}")
except Exception as e:
    warn(f"rules-blocks.json could not be checked: {e}")

# 6. statement hash on record for done blocks
try:
    for b in reg["blocks"]:
        if b.get("status") == "done" and "stmt-" not in (b.get("notes") or ""):
            warn(f"rules-blocks.json: block {b.get('id')} is done but its notes carry no statement hash")
except Exception as e:
    warn(f"rules-blocks.json statement hash check could not run: {e}")

# 3. scoring
try:
    sc = json.load(open(os.path.join(ROOT, "docs/scoring-v2.json")))
    need = {"newBlock","liftBlock","bilingualProof","anomalyFinding","independentCheck","machinery","perRule","perTypedRuleBonus"}
    missing = need - set(sc.get("weights", {}))
    if missing:
        warn(f"scoring-v2.json: missing weights {sorted(missing)}")
except Exception as e:
    warn(f"scoring-v2.json could not be checked: {e}")

# 4. block stage values, if any overlay data exists in the tree
stages = {"prose-encoded", "logic-lifted", "bilingual-m3-verified"}
for dirpath, _, files in os.walk(ROOT):
    if ".git" in dirpath:
        continue
    for f in files:
        if f == "federal-picture.json":
            try:
                fp = json.load(open(os.path.join(dirpath, f)))
                if fp.get("schemaVersion") != 1:
                    warn(f"{f}: schemaVersion is not 1")
                for bid, st in (fp.get("blockStages") or {}).items():
                    if st not in stages:
                        warn(f"{f}: block {bid} has unknown stage {st!r}")
            except Exception as e:
                warn(f"{f} could not be checked: {e}")

# 5. closing section of every rules slice
closing_theorems = ("ids_unique", "sections_exist", "provisions_match_sections",
                    "quotes_present", "overrides_resolve")
for base in ("CaLaw/Rules", "Rules"):
    d = os.path.join(ROOT, base)
    if not os.path.isdir(d):
        continue
    for f in sorted(os.listdir(d)):
        if not f.endswith(".lean") or f.endswith("Properties.lean"):
            continue
        path = os.path.join(d, f)
        text = open(path, encoding="utf-8", errors="replace").read()
        # A slice defines the block's rules: individual rule values,
        # the aggregated `rules` list, or both. A file that defines
        # neither is not a slice, whatever its name.
        if not (re.search(r"^def rule_\w+\s*:\s*Rule\b", text, re.M)
                or re.search(r"^def rules\s*:", text, re.M)):
            continue
        rel = os.path.relpath(path, ROOT)
        if not re.search(r"^def sectionLabels\s*:", text, re.M):
            error(f"{rel}: slice is missing its closing section: no sectionLabels list")
        # A slice that splits its rules into rulesPart lists may prove
        # a closing theorem part by part (theorem <name>_part_N, one
        # per part, as RegisteredPlans does for ids_unique). That
        # discharges the same obligation; anything less does not.
        n_parts = len(re.findall(r"^def rulesPart\d+\s*:", text, re.M))
        for name in closing_theorems:
            if re.search(r"^theorem " + name + r"\s*:", text, re.M):
                continue
            parts = set(re.findall(r"^theorem (" + name + r"_part_\d+)\s*:", text, re.M))
            if n_parts and len(parts) >= n_parts:
                continue
            error(f"{rel}: slice is missing its closing theorem {name}")

# 7. overlay note names every lifted block
for dirpath, _, files in os.walk(ROOT):
    if ".git" in dirpath:
        continue
    for f in files:
        if f == "federal-picture.json":
            try:
                fp = json.load(open(os.path.join(dirpath, f)))
            except Exception:
                continue  # check 4 already reports an unreadable file
            note_text = fp.get("note") or ""
            if not isinstance(note_text, str):
                note_text = json.dumps(note_text)
            rel = os.path.relpath(os.path.join(dirpath, f), ROOT)
            for bid, st in (fp.get("blockStages") or {}).items():
                if st == "logic-lifted" and bid not in note_text:
                    warn(f"{rel}: block {bid} is logic-lifted but the overlay note never names it")

# 8. family header in the generator of every lifted block
fam_drafter = ("Drafter:", "Drafting family:")
fam_reader = ("Reader:", "Reading family:")

def header_families(path):
    found = set()
    for line in open(path, encoding="utf-8", errors="replace"):
        s = line.strip()
        if s.startswith("#"):
            s = s[1:].strip()
        if s.startswith(fam_drafter):
            found.add("drafter")
        if s.startswith(fam_reader):
            found.add("reader")
    return found

try:
    overlay = json.load(open(os.path.join(ROOT, "tools/federal-picture.json")))
    lifted_ids = [b for b, s in (overlay.get("blockStages") or {}).items()
                  if s == "logic-lifted"]
except Exception:
    lifted_ids = []
notes_by_id = {}
try:
    for b in reg["blocks"]:
        notes_by_id[b["id"]] = b.get("notes") or ""
except Exception:
    pass
for bid in lifted_ids:
    gen = os.path.join(ROOT, "tools", f"rules_{bid}.py")
    # Block-local sidecars are generated separately from the prose records.
    if os.path.isfile(os.path.join(ROOT, "tools", "lifts", f"{bid}.tsv")):
        gen = os.path.join(ROOT, "tools", "build_lifts.py")
    if not os.path.exists(gen):
        m = re.search(r"tools/rules_\w+\.py", notes_by_id.get(bid, ""))
        gen = os.path.join(ROOT, m.group(0)) if m else None
    if not gen or not os.path.exists(gen):
        continue  # no generator this check can locate mechanically
    found = header_families(gen)
    rel = os.path.relpath(gen, ROOT)
    if "drafter" not in found:
        warn(f"{rel}: generator of lifted block {bid} declares no drafting family header (Drafter: or Drafting family:)")
    if "reader" not in found:
        warn(f"{rel}: generator of lifted block {bid} declares no reading family header (Reader: or Reading family:)")

print(f"design-rules: {len(warnings)} warning(s), {len(errors)} error(s)")
sys.exit(1 if errors else 0)
