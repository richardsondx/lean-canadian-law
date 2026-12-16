"""C-22 F5. Run from repository root with the source pins in docs/C22.md."""

from pathlib import Path
import hashlib, json, csv, re, subprocess
import xml.etree.ElementTree as ET
from lint_bill import txt, inserted_refs

base = Path("src-data")
snapshot = subprocess.check_output(
    ["git", "-C", str(base / "laws-lois-xml"), "rev-parse", "HEAD"], text=True
).strip()
assert snapshot == "855cdfc65207a6906c414e09a77d7f93267c5356", (
    "Use the source snapshot in docs/C22.md"
)
if not __debug__:
    raise RuntimeError("This audit requires Python assertions")
source = (base / "c22.xml").read_bytes()
assert (
    hashlib.sha256(source).hexdigest()
    == "530a4264db5dab40f7cb0724843520aff4fd00f2b53d6081fe6568c56941e3fe"
)
bill = ET.fromstring(source)
clauses = bill.findall("./Body/Section")
assert [x.findtext("Label") for x in clauses] == list(map(str, range(1, 49)))
acts = {
    a["chapter"]: a for a in json.loads((base / "cache.json").read_text())["en-acts"]
}


def chapter(n):
    for last, code in [
        (1, "Bill"),
        (27, "C-46"),
        (28, "F-29.6"),
        (29, "M-13.6"),
        (36, "C-23"),
        (37, "C-38.8"),
        (38, "C-24.5"),
        (40, "Bill"),
        (41, "SAAIA"),
        (46, "I-14.85"),
        (48, "Bill"),
    ]:
        if n <= last:
            return code


before, defs = {}, {}
for code in {chapter(n) for n in range(1, 49)} | {"R-10", "P-31.55"}:
    a = acts.get(code, {})
    before[code] = {
        s["label"]
        for s in a.get("sections", [])
        if s["ctx"] == "body" and not s["repealOnly"]
    }
    defs[code] = set(a.get("defs", []))
    if code in ("C-46", "C-23"):
        root = ET.parse(base / "laws-lois-xml/eng/acts" / a["file"])
        before[code].update(
            txt(e) for e in root.iter("Label") if txt(e).startswith(("FORM ", "PART "))
        )
        if code == "C-46":
            provision = next(
                e for e in root.iter("Section") if e.findtext("Label") == "489.1"
            )
            duplicate = clauses[16].find("./AmendedText/Subsection/Text")
            assert txt(duplicate) == txt(
                next(
                    e
                    for e in provision.findall("Subsection")
                    if e.findtext("Label") == "(4)"
                ).find("Text")
            )
after = {k: v.copy() for k, v in before.items()}
after["Bill"] = set(map(str, range(1, 49)))
ops = []
refs = []
terms = []
internal = []
special = {
    1: "title",
    39: "coordination",
    40: "commencement",
    41: "enact",
    47: "commencement",
    48: "review",
}
for n, x in enumerate(clauses, 1):
    code = chapter(n)
    for y in x.findall("Subsection") or [x]:
        u = str(n) + (y.findtext("Label") if x != y else "")
        f = txt(y.find("Text"))
        a = y.find("AmendedText")
        targets = []
        additions = []
        kind = special.get(n, "amend")
        if n == 41:
            additions = [
                e.findtext("Label") for e in a.findall(".//BillInternal/Body/Section")
            ]
            assert len(additions) == 49
        elif n == 30:
            targets = ["PART II"]
        elif n in (5, 6, 7, 29, 31, 43):
            targets = [re.search(r"(?:after|before) section ([\d.]+):", f)[1]]
            additions = [e.findtext("Label") for e in a.findall("Section")]
            assert additions
        elif n in (21, 22, 23, 24, 25, 26, 27, 35, 36):
            targets = ["FORM " + v for v in re.findall(r"(?:Forms? |and )([\d.]+)", f)]
            forms = [e.findtext("Label") for e in a.iter("ScheduleFormHeading")]
            if "adding" in f:
                additions = forms
            else:
                assert targets == forms, (u, targets, forms)
        elif n not in special:
            targets = [
                re.search(r"(?i)(?:sections?|paragraphs?) (\d+(?:\.\d+)*)", f)[1]
            ]
        assert targets or n in special
        ops.append(
            dict(
                unit=u,
                act=code,
                kind=kind,
                targets=targets,
                add=additions,
                formula=f,
                effect="displaced by 39(2)" if n == 17 else "as printed",
            )
        )
        after[code].update(additions)
        if a is None:
            continue
        defs[code].update(txt(e) for e in a.iter("DefinedTermEn"))
        ss, ds = inserted_refs(a)
        for s in ss:
            # Two "of that Act" references would otherwise match a local section by coincidence.
            dest = "R-10" if n == 41 and s == "10" else "SAAIA" if n == 43 else code
            refs.append([u, dest, s])
        terms.extend([u, code, d] for d in ds)
assert len(ops) == 62 and len(bill.findall(".//AmendedText")) == 52
# Clause 28 has no AmendedText wrapper. The updated cross-reference is to the Code.
refs.append(["28", "C-46", "487"])


def visit(e, scope="Bill", unit="schedule"):
    if e.tag == "BillInternal":
        scope = "SAAIA"
    if e.tag == "Section":
        unit = e.findtext("Label")
    if e.tag == "XRefInternal":
        internal.append([unit, scope, txt(e)])
    for child in e:
        visit(child, scope, unit)


visit(bill)
assert len(internal) == 77
# Accepted December edits adding section-level citations, manually transcribed.
# Subsection-only references without a section number aren't F5 section edges.
delta = [
    ["5(3.1)", "P-31.55", "6"],
    ["8.1(1)", "SAAIA", "7"],
    ["8.1(1)", "P-31.55", "6"],
    ["8.1(2)", "I-14.85", "23"],
    ["14(d.1)", "SAAIA", "8.1"],
]
post = {**after, "SAAIA": after["SAAIA"] | {"8.1"}}
targets = [[o["unit"], o["act"], t] for o in ops for t in o["targets"]]
adds = [[o["unit"], o["act"], t] for o in ops for t in o["add"]]


def missing(rows, inventory):
    return [r for r in rows if r[2] not in inventory[r[1]]]


flags = missing(terms, defs)
for u, c, d in flags:
    assert d in defs["C-46"], d
# Conditional repeals target amendment clauses, not sections of the consolidated Code.
repeals = [o for o in ops if o["kind"] == "amend" and "repeal" in o["formula"]]
assert not repeals
assert len(set((c, t) for _, c, t in adds)) == len(adds)
report = dict(
    snapshot=snapshot,
    cacheSHA256=hashlib.sha256((base / "cache.json").read_bytes()).hexdigest(),
    source="C-22 45-1 Commons third reading 2026-06-18",
    sha256=hashlib.sha256(source).hexdigest(),
    clauses=len(clauses),
    units=len(ops),
    L1=dict(
        targets=targets,
        missing=missing(targets, before),
        added=adds,
        collisions=[r for r in adds if r[2] in before[r[1]]],
    ),
    L2=dict(edges=refs, missing=missing(refs, after)),
    L3=dict(
        wholeActSectionRepeals=repeals,
        coordination="C-16 s 43 in force July 18 2026. C-22 s 39(2) displaces s 17.",
        taggedReferencesTo17=[r for r in internal if r[1:] == ["Bill", "17"]],
    ),
    L4=dict(terms=terms, localMisses=flags, externalInventory="C-46"),
    L5=dict(edges=internal, missing=missing(internal, after)),
    december=dict(
        addedSection="SAAIA 8.1",
        newEdges=delta,
        missing=missing(refs + delta + internal, post),
    ),
    L6="Not computed in F5. No consolidated before/after rescan.",
)
for k, v in report.items():
    if isinstance(v, dict):
        print(
            k,
            {
                key: len(val) if isinstance(val, list) and len(val) > 6 else val
                for key, val in v.items()
            },
        )
Path("results/c22-f5.json").write_text(
    json.dumps(report, indent=2, ensure_ascii=False) + "\n"
)
with open("results/c22-operations.csv", "w") as out:
    writer = csv.DictWriter(out, fieldnames=ops[0], lineterminator="\n")
    writer.writeheader()
    for op in ops:
        writer.writerow(
            {k: "|".join(v) if isinstance(v, list) else v for k, v in op.items()}
        )

# Intern (act,label) pairs once. Project inventories onto queried labels only.
# Lean performs membership tests, without trusting Python's pass/fail flags.
lines = [
    "-- Generated by tools/lint_c22.py. C-22 45-1, section-level F5.",
    "namespace C22",
    "set_option maxRecDepth 8000",
    "set_option maxHeartbeats 0",
]


def keys(rows):
    return [(c, t) for _, c, t in rows]


legend = sorted(
    set(
        keys(targets + adds + refs + terms + internal + delta + flags)
        + [("C-46", t) for _, _, t in flags]
    )
)
for i, (c, t) in enumerate(legend):
    lines.append(f"-- {i} {c} / {t}")


def seq(name, pairs):
    lines.append(f"def {name} : List Nat := " + str([legend.index(p) for p in pairs]))


seq("prior", [p for p in legend if p[1] in before[p[0]]])
seq("targets", keys(targets))
seq("additions", keys(adds))
seq("bill", sorted(("Bill", v) for v in after["Bill"] if ("Bill", v) in legend))
seq("citations", keys(refs))
seq("internalRefs", keys(internal))
seq("newRefs", keys(delta))
seq("newSection", [("SAAIA", "8.1")])
seq("repeals", keys(repeals))
seq("terms", keys(terms))
seq("definitions", [p for p in legend if p[1] in defs[p[0]]])
seq("externalTerms", [("C-46", t) for _, _, t in flags])
seq("localMisses", keys(flags))
lines.append("""
def amended := (prior ++ additions ++ bill).filter (!repeals.contains ·)
theorem l1 : targets.all prior.contains = true ∧
    additions.any prior.contains = false ∧ additions.eraseDups = additions := by decide
theorem l2 : citations.all amended.contains = true := by decide
theorem l3 : repeals = [] := by decide
theorem l4 : terms.filter (!definitions.contains ·) = localMisses ∧
    externalTerms.all definitions.contains = true := by decide
theorem l5 : internalRefs.all amended.contains = true := by decide
theorem december : newSection.any amended.contains = false ∧
    newRefs.all (amended ++ newSection).contains = true := by decide
end C22
""")
Path("Bills/C22.lean").write_text("\n".join(lines))
