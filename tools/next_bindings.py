"""Register scoped Route C proofs for the bilingual source index."""
import hashlib
import json
from pathlib import Path
import re

def read(path):
    return json.loads(Path(path).read_text())

def put(path, data):
    raw = (json.dumps(data, indent=2, ensure_ascii=False) + "\n").encode()
    Path(path).write_bytes(raw)
    return hashlib.sha256(raw).hexdigest()

pins = read(".lake/next_sources.json")
rows = read(".lake/next_cc.json") + read(".lake/next_other.json")
expected = {(b, i) for b, ids in pins["blocks"].items() for i in ids}
if len(rows) != len(expected) or {(r["block"], r["rule"]) for r in rows} != expected:
    raise ValueError("proof inventory differs from the source index")
revision = Path("docs/source-commit.txt").read_text().strip()[:7]
bf = "semantic/bindings.json"
tf = "semantic/targets.json"
cf = "semantic/bundles/contexts.json"
bindings, targets, contexts = map(read, (bf, tf, cf))
added, modules, rules = set(), set(), set()
for r in sorted(rows, key=lambda x: (x["block"], x["rule"])):
    block, rule = r["block"], r["rule"]
    source = pins["blocks"][block][rule]
    spans = [pins["spans"][source][lang] for lang in ("en", "fr")]
    sid = "calaw-" + re.sub("[^a-z0-9.-]+", "-", (block + "-" + rule).lower()) + "-gate"
    key = "interp-" + sid[6:] + "-v1"
    if sid in added or (sid in targets and (targets[sid]["block"], targets[sid]["rule"]) != (block, rule)):
        raise ValueError(sid)
    added.add(sid)
    if r["module"] not in modules:
        modules.add(r["module"])
        text = Path(r["module"].replace(".", "/") + ".lean").read_text()
        rules.update(re.findall(r"^import CaLaw\.Rules\.(\w+)", text, re.M))
    scope, context = r["scope"], r["context"]
    unresolved = [
        "Independent bilingual review, factual findings, external dependencies and ultimate legal effect remain outside this proof.",
        *r.get("unresolved", []),
    ]
    bundle = dict(interpretation_bundle_id=key, provision=source.split(":")[1]+" "+r["provision"],
                  snapshot_revision=revision, spans=spans, assumptions=context,
                  readings=dict(encoded_statement=r["statement"], formal_gate=r["expr"], scope=scope),
                  unresolved=unresolved, authorities=[])
    digest = put("semantic/interpretations/" + sid[6:] + ".json", bundle)
    sources = [dict(source_id=source, language=s["language"], sha256=s["sha256"], revision=revision) for s in spans]
    theorem = r["ns"] + ".correct"
    reference = dict(binder="x : "+r["case"], proposition=r["ns"]+".reference x", target=r["rhs"], relation="iff")
    targets.setdefault(sid, dict(block=block, rule=rule, competing=[]))
    contexts[sid] = dict(bundle=key, sha256=digest, input_context=context, original_domain={},
                         evaluator=r["target"], correspondence=theorem)
    bindings.append(dict(protocol="semantica-binding/1", semantic_id=sid, project_id="lean-canadian-law",
        project_revision="calaw-semantics-v2", lean_module=r["module"], declaration=r["target"],
        sources=sources, interpretation_bundle_id=key, reference_representation=reference,
        variable_mapping=r["mp"], domain={}, assumptions=[], adapter_id=None, adapter=None,
        native_theorem=theorem, route="C", dependencies=[], expected_scope=scope))
put(bf, [b for b in bindings[:-len(rows)] if b["semantic_id"] not in added] + bindings[-len(rows):])
put(tf, targets)
put(cf, contexts)
for path, anchor, lines in [
    ("tools/semantic_ci_verdict.py", "REQUIRED = {\n", [f'    "{i}",\n' for i in sorted(added)]),
    ("CaLaw/Semantics/Adapters.lean", "", [f"import {m}\n" for m in sorted(modules) if m != "CaLaw.Semantics.NextOtherIncomeTaxAct"]),
    ("tools/semantics/v2.py", '         "EiBenefitRepayment",\n', [f'         "{m}",\n' for m in sorted(rules)])]:
    p = Path(path)
    old = p.read_text()
    pos = old.index(anchor) + len(anchor)
    p.write_text(old[:pos] + "".join(line for line in lines if line not in old) + old[pos:])
print(len(added), "proofs across", len(modules), "modules")
