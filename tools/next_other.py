"""Generate local disposition correspondences for the pinned non-CC inventory.

The reference uses result records. The evaluator dispatches over the imported
Lean Rule values. Both concern disposition given the findings. A typed trigger,
if present, is an explicit shared dependency rather than a reproof of its logic.
Run from the project root before generating bindings.
"""

import json
import re
from pathlib import Path

blocks = json.load(open("results/meaning-pins.json"))["blocks"]
mods = {}
for f in [*Path("CaLaw/Rules").glob("*.lean"), Path("Rules/IncomeTaxAct.lean")]:
    s = f.read_text()
    for name, rid, body in re.findall(
        r'def (\w+) : Rule :=\s*\{\s*id := "([^"]+)"(.*?)(?=\ndef |\nend |\Z)', s, re.S
    ):
        mods.setdefault(rid, []).append((f.stem, name, body))


def gather():
    for b, ids in blocks.items():
        if b.startswith("cc-"):
            continue
        rows = (
            json.load(open("results/" + b + "-rules.json"))
            if b != "pilot-ita"
            else json.load(open("results/f6-rules.json"))["I-3.3"]
        )
        candidates = set.intersection(
            *[{m for m, n, t in mods.get(i, [])} for i in ids]
        )
        if len(candidates) != 1:
            raise ValueError(
                f"Expected a unique rule module for {b}, found {candidates}"
            )
        mod = candidates.pop()
        for r in rows:
            if r["id"] not in ids:
                continue
            name, body = next((n, t) for m, n, t in mods[r["id"]] if m == mod)
            yield b, mod, name, body, r


effects = {
    "duty": ("performed", "the required conduct was completed"),
    "prohibition": ("performed", "the forbidden conduct occurred"),
    "permission": ("invoked", "the person invokes the permission"),
    "power": ("invoked", "the actor seeks to exercise the power"),
    "definition": (
        "candidate",
        "the subject is being tested under this definition or deeming rule",
    ),
    "penalty": ("incident", "the triggering event is alleged"),
    "exemption": ("candidate", "the case is submitted for relief"),
    "applicationGate": ("candidate", "the case is submitted for application"),
    "saving": ("candidate", "the matter is submitted for preservation"),
}
quote = lambda s: json.dumps(s, ensure_ascii=False)
header = """import CaLaw.Rules

/-! Local disposition on supplied findings. Each premise includes its
internal alternatives. Only explicit defeaters count against the local
reading. Neither upstream findings nor amounts are inferred here. -/
namespace CaLaw.Semantics.NextOther
open CaLaw.Rules

structure Findings (α : Type) where
  facts : α
  actorInScope : String → Bool
  premise : String → Bool
  defeats : String → Bool
  performed : String → Bool
  invoked : String → Bool
  candidate : String → Bool
  incident : String → Bool

def disposition {α : Type} (r : Rule) (x : Findings α) : Bool :=
  if !(x.actorInScope r.actor) then false
  else if r.conditions.any (fun label => !(x.premise label)) then false
  else if r.overrides.any (fun edge => match edge.kind with
    | .subjectTo | .exception => x.defeats edge.target
    | _ => false) then false
  else match r.kind with
  | .duty => !(x.performed r.statement)
  | .prohibition => x.performed r.statement
  | .permission | .power => x.invoked r.statement
  | .penalty => x.incident r.statement
  | _ => x.candidate r.statement

end CaLaw.Semantics.NextOther
"""


def gate(body, rule):
    m = re.search(r"\b(\w+Cond|cond) := some", body)
    if not m:
        return "Unit", ""
    field = m[1]
    ty = field[0].upper() + field[1:]
    special = {
        "EiReviewCond": "EiReviewCase",
        "EiFishingCond": "List EiFishingFact",
        "IpiCond": "List IpiFact",
        "ImportedSupplyCond": "List ImportedSupplyFact",
    }
    if ty in special:
        return special[ty], f"evalRule{ty} {rule} x.facts"
    arg = re.search(r"def eval" + ty + r" \(\w+ : (\w+)\)", rules)[1]
    return arg, f"{rule}.{field}.any (eval{ty} x.facts)"


rules = Path("CaLaw/Rules.lean").read_text()


def main():
    from itertools import groupby

    Path("CaLaw/Semantics/NextOther.lean").write_text(header)
    entries = []
    for b, rows in groupby(gather(), key=lambda row: row[0]):
        rows = list(rows)
        mod = rows[0][1]
        imp = "Rules.IncomeTaxAct" if b == "pilot-ita" else "CaLaw.Rules." + mod
        module = "CaLaw.Semantics.NextOther" + mod
        text = f"""import {imp}
import CaLaw.Semantics.NextOther

namespace {module}
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000
"""
        for _, m, n, t, r in rows:
            rid = r["id"]
            rule = ("_root_." if b == "pilot-ita" else imp + ".") + n
            ns = module + "." + n
            field, meaning = effects[r["kind"]]
            arg, typed = gate(t, rule)
            case = ns + ".CaseFacts"
            target = ns + ".evaluate"
            rhs = target + " x = true"
            actor = r.get("actor") or json.loads(re.search(r'actor := (".*")', t)[1])
            context = [
                "Actor in scope = "
                + actor
                + ". Each premise supplies the complete finding, including internal alternatives. Each defeat is a finding that the named exception or subject-to qualification displaces the local rule. Other edges are outside this test.",
                field
                + " means "
                + meaning
                + ". Duties and prohibitions test breach. Other categories test local consideration of a candidate. No final legal outcome is established.",
            ]
            mp = {"actor": "x.actorInScope " + quote(actor) + " = true"}
            for i, s in enumerate(r["conditions"], 1):
                mp["p" + str(i)] = "x.premise " + quote(s) + " = true"
                context.append("p" + str(i) + " = " + s)
            for i, v in enumerate(r.get("overrides", []), 1):
                if v["kind"] in ("exception", "subjectTo"):
                    mp["clear" + str(i)] = (
                        "x.defeats " + quote(v["target"]) + " = false"
                    )
                    context.append(
                        "clear" + str(i) + " excludes defeat by " + v["target"]
                    )
            mp[field if r["kind"] != "duty" else "omitted"] = (
                "x."
                + field
                + " "
                + quote(r["statement"])
                + " = "
                + ("false" if r["kind"] == "duty" else "true")
            )
            if typed:
                context.append(
                    "The additional typed condition uses the existing "
                    + arg
                    + " evaluator as an input to the disposition. Its internal correctness is outside this correspondence."
                )
                mp["typed"] = "x.typedGate = true"
            expr = " & ".join(mp)
            prop = " ∧\n    ".join(mp.values()).replace("x.typedGate", "typedGate x")
            assoc = ", and_assoc" if len(mp) > 3 else ""
            scope = f"{b} {r['provision']} ({rid}). Local {r['kind']} disposition on supplied findings subject to named defeaters, testing {expr}."
            text += f"""
namespace {n}

abbrev CaseFacts := Findings ({arg})
"""
            if typed:
                text += f"\ndef typedGate (x : CaseFacts) : Bool := {typed}\n"
                mp["typed"] = ns + ".typedGate x = true"
            text += f"""
def evaluate (x : CaseFacts) : Bool :=
  disposition {rule} x{" && typedGate x" if typed else ""}

def reference (x : CaseFacts) : Prop :=
  {prop}

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, {rule}{assoc}]

end {n}
"""
            entries.append(
                dict(
                    block=b,
                    rule=rid,
                    module=module,
                    case=case,
                    target=target,
                    rhs=rhs,
                    mp=mp,
                    ns=ns,
                    expr=expr,
                    context=context,
                    scope=scope,
                    statement=r["statement"],
                    # Exceptions can be broader than the named override edges.
                    # Preserve each source qualification for separate resolution.
                    unresolved=[
                        "Source qualification: " + exception
                        + ". Resolve its applicability separately in the supplied findings. "
                        + "Only the explicitly encoded override targets are tested as defeaters."
                        for exception in r.get("exceptions", [])
                    ],
                    provision=r["provision"],
                    imports=[imp],
                )
            )
        Path(module.replace(".", "/") + ".lean").write_text(
            text + "\nend " + module + "\n"
        )
    expected = {
        (b, rid) for b, ids in blocks.items() if not b.startswith("cc-") for rid in ids
    }
    if (
        len(entries) != len(expected)
        or {(r["block"], r["rule"]) for r in entries} != expected
    ):
        raise ValueError("Missing or duplicate correspondence in non-CC inventory")
    Path(".lake").mkdir(exist_ok=True)
    Path(".lake/next_other.json").write_text(json.dumps(entries, ensure_ascii=False))


if __name__ == "__main__":
    main()
