#!/usr/bin/env python3
"""Comparator accounting: a Layer 1 extension (see docs/lawyer-agent.md).

Number accounting (tools/accounting.py, check N1) verifies that
every amount in a provision's text is carried by the encoding.
It does not verify the direction the amount is used in. A formula
can carry the right $5,000 with the wrong comparator ("at least"
where the statute says "more than") and pass number accounting
clean. This tool checks the comparators.

For every rule that carries a typed formula, the tool extracts
the formula's comparator facts:

  - an `excess` (or bare `sub`) node whose subtrahend is a
    literal T: T is an excess base; the text must attach an
    excess phrase to T ("by which X exceeds $T" in English,
    "l'excédent, sur T $, de ..." in French);
  - a `lesser` node with a literal C on either side: C is a cap;
    the text must attach a cap phrase ("the lesser of $C ...",
    "... and $C", "jusqu'à concurrence de C $" in French);
  - a `greater` node with a literal F: F is a floor value; the
    text must attach a "greater of" phrase;
  - a formula whose top operation is `excess` or bare `sub` is
    checked against statutory nil-floor evidence (check C3) on the
    provision text outside `<FormulaGroup>` subtrees (so inner
    component definitions cannot mask the outer formula):
    local bilingual floor phrases ("the amount, if any,
    determined by the formula", "the amount, if any, by which",
    "the amount by which ... exceeds", "the amount, if any,
    remaining when", "balance, if any", and their French
    equivalents including "somme positive" excluding "somme
    positive ou négative", "excédent", "somme qui reste/resterait",
    "montant qui peut rester") as well as Act-wide or Part-wide
    general nil-floor rules for algebraic formulas discovered in
    the XML (e.g., ITA s. 257 and ETA Part IX s. 125) when no
    express "positive or negative" ("positif ou négatif")
    opt-out is present. Expressly signed provisions flag `excess`
    just as floored provisions flag bare `sub`. Structurally
    bounded subtractions whose subtrahend is capped at the minuend
    (e.g., `a - lesser(x, a)`) are preserved.

Checks, run per language (English always, French when the
French source XML is given):

  C1 (forward): every comparator fact of every formula finds a
      text attachment of the same kind for the same amount in
      the rule's provision text. An attachment of a different
      kind for the same amount is reported as the mismatch it
      is (that is the flipped-comparator signature).
  C2 (reverse): every amount in a provision text that carries
      a comparator attachment, in a group of rules sharing that
      text where at least one rule carries a formula, is
      encoded by some formula of the group with the same kind.

Scope limits, stated plainly:

  - Only rules with typed formulas are checked. Rules whose
    computation is carried in prose (the F6 pilot slices) have
    no comparators to extract; the tool lists them as out of
    scope, it does not pass them.
  - Rates are not comparator facts: a rate's presence is number
    accounting's job (N1). What is checked here is thresholds,
    caps, floor values, and the formula floor.
  - Amounts are matched as dollar amounts, the shape the
    benefit and tax formulas use. A provision whose thresholds
    are counts or durations (days, weeks, years) carried in a
    formula would need its phrases added to the tables below;
    none of the current formula rules has one.
  - The reverse check can false-positive where an amount with
    a comparator phrase in a shared provision text is carried
    by a sibling rule's conditions rather than by any formula;
    branch rules sharing one text are the known shape. On the
    Canada Workers Benefit block the reverse check is clean
    (see results/seeded-defects-2026-12-09.json).
  - C2 groups formulas by the selected XML packet, so when a
    standalone cap provision (e.g., EI ss. 96(8.9), 96(8.93),
    96(8.96), whose formula is the literal 1000) caps a
    companion calculation encoded in a separate subsection
    (EI-96-8-7, EI-96-8-91, EI-96-8-94, which compute the
    lesser of 1000 and the premium difference), C2 cannot see
    the companion lesser across packets and emits a `cap`
    warning on the standalone cap subsection.

Usage:
  python3 tools/comparators.py --rules results/stage1-cwb-rules.json \
      --xml-en src-data/laws-lois-xml/eng/acts/I-3.3.xml \
      --xml-fr src-data/laws-lois-xml/fra/lois/I-3.3.xml \
      [--out report.json]

Exit status is 0 when no comparator is unaccounted for, 1
otherwise, 2 on setup failure.
"""

import argparse
import json
import re
import sys
from fractions import Fraction

sys.path.insert(0, __file__.rsplit("/", 1)[0])
import accounting as acc  # packet selection and text normalization


# ---------------------------------------------------------------- facts

def lit_value(node):
    """The Fraction value of a {'lit': v} node, else None."""
    if isinstance(node, dict) and set(node) == {"lit"}:
        try:
            return Fraction(node["lit"])
        except Exception:
            return None
    return None


def formula_facts(e, facts):
    """Collect (value, kind) comparator facts from a formula AST.
    kinds: 'excess-base', 'cap', 'floor-value'."""
    if not isinstance(e, dict) or len(e) != 1:
        return facts
    (op, args), = e.items()
    if op in ("excess", "sub"):
        a, b = args
        v = lit_value(b)
        if v is not None:
            facts.append((v, "excess-base"))
        formula_facts(a, facts)
        formula_facts(b, facts)
    elif op == "lesser":
        a, b = args
        for side in (a, b):
            v = lit_value(side)
            if v is not None:
                facts.append((v, "cap"))
        formula_facts(a, facts)
        formula_facts(b, facts)
    elif op == "greater":
        a, b = args
        for side in (a, b):
            v = lit_value(side)
            if v is not None:
                facts.append((v, "floor-value"))
        formula_facts(a, facts)
        formula_facts(b, facts)
    elif op == "rate":
        formula_facts(args[1], facts)
    elif op in ("add", "mul"):
        formula_facts(args[0], facts)
        formula_facts(args[1], facts)
    return facts


def formula_top(e):
    if isinstance(e, dict) and len(e) == 1:
        return next(iter(e))
    return None


def is_bounded_sub(e):
    """True when a top-level `sub` structurally caps its subtrahend
    at its minuend (`a - lesser(x, a)` or `a - a`), so it cannot
    produce a negative result below zero."""
    if not isinstance(e, dict) or set(e) != {"sub"}:
        return False
    a, b = e["sub"]
    if a == b:
        return True
    if isinstance(b, dict) and set(b) == {"lesser"}:
        x, y = b["lesser"]
        return x == a or y == a
    return False


# ---------------------------------------------------------------- text

def en_amount(v):
    """How an integer dollar value appears in English text."""
    return f"{int(v):,}" if v.denominator == 1 else None


EN_MULTIPLIERS = {
    "million": 1_000_000,
    "billion": 1_000_000_000,
}


def en_amount_re(v):
    """Regex fragment matching `v` in English text, including '$N million/billion' forms."""
    a = en_amount(v)
    if a is None:
        return None
    forms = [re.escape(a) + r"(?:\.0+)?"]
    for unit, mult in EN_MULTIPLIERS.items():
        if v >= mult // 10 and v % (mult // 1_000) == 0:
            q, r = divmod(int(v), mult)
            if r == 0:
                forms.append(re.escape(f"{q:,}") + r"(?:\.0+)?\s+" + unit)
            else:
                dec = str(r).zfill(len(str(mult)) - 1).rstrip("0")
                forms.append(re.escape(f"{q:,}.{dec}") + r"0*\s+" + unit)
    units = "|".join(EN_MULTIPLIERS)
    return "(?:" + "|".join(forms) + rf")(?![.,]?\d)(?!\s+(?:{units})\b)"


def fr_amount(v):
    """How an integer dollar value appears in French text
    (space thousands separator, dollar sign after)."""
    return f"{int(v):,}".replace(",", " ") if v.denominator == 1 else None


# Attachment patterns: (kind, regex template with {A} the amount).
# The tempered window in the 'lesser of ... $V' pattern keeps the
# match from crossing another amount or a sentence boundary.
EN_PATTERNS = [
    ("cap", r"lesser of \${A}\b"),
    ("cap", r"lesser of (?:(?!\$)[^.;]){0,90}\${A}\b"),
    ("cap", r"not exceeding \${A}\b"),
    ("cap", r"\bnot (?:to )?exceed \${A}\b"),
    ("cap", r"not more than \${A}\b"),
    ("cap", r"maximum of \${A}\b"),
    ("excess-base", r"exceeds \${A}\b"),
    ("excess-base", r"(?<!\bnot )(?<!\bnot to )exceed \${A}\b"),
    ("excess-base", r"in excess of \${A}\b"),
    ("excess-base", r"excess over \${A}\b"),
    ("excess-base", r"\bc\s*[−–-]\s*\${A}\b"),
    ("floor-value", r"greater of \${A}\b"),
    ("floor-value", r"greater of (?:(?!\$)[^.;]){0,90}\${A}\b"),
    ("ge", r"at least \${A}\b"),
    ("ge", r"not less than \${A}\b"),
    ("lt", r"less than \${A}\b"),
    ("gt", r"more than \${A}\b"),
]

FR_PATTERNS = [
    ("cap", r"moins élevé des montants (?:(?!\$)[^.;]){0,140}{A} \$"),
    ("cap", r"moindre des sommes (?:(?!\$)[^.;]){0,90}{A} \$"),
    ("cap", r"moins élevée des sommes (?:(?!\$)[^.;]){0,90}{A} \$"),
    ("cap", r"jusqu'à concurrence de {A} \$"),
    ("cap", r"plafond de {A} \$"),
    ("cap", r"au plus {A} \$"),
    ("excess-base", r"excédent, sur {A} \$"),
    ("excess-base", r"excédent sur {A} \$"),
    ("excess-base", r"excède {A} \$"),
    ("excess-base", r"dépasse {A} \$"),
    ("ge", r"au moins {A}\b"),
    ("ge", r"pas moins de {A}\b"),
    ("lt", r"moins de {A}\b"),
    ("lt", r"inférieur à {A}\b"),
    ("gt", r"plus de {A}\b"),
]

_C = r"(?:[^.;]|\.(?=\S))"

EN_FLOOR = re.compile(
    rf"\bamount, if any, determined\b{_C}{{0,150}}?\bby (?:or in accordance with )?the (?:following )?formula\b"
    r"|\bamount, if any, by which\b"
    rf"|\bamount(?:\s*,\s*if any\s*,)?\s+by\s+which(?:\s|\u200d)+{_C}{{1,700}}?\bexceed(?:s|ed)?\b"
    rf"|\bexceed(?:s|ed|ing)?\b{_C}{{1,700}}?\b(?:the|that) excess\b(?![\w-])"
    r"|\bamount(?:, if any,)? remaining(?:, if any,)? when\b"
    r"|\bbalance, if any\b"
    rf"|\bportion\b{_C}{{0,80}}?\bthat exceed(?:s|ed)?\b"
)
FR_FLOOR = re.compile(
    r"\bsomme positive(?!,?\s+ou négative)\b"
    r"|\bexcédent\b"
    r"|\b(?:somme qui reste(?:rait)?|montant qui peut rester)\b"
    rf"|\breliquat\b{_C}{{0,40}}\bs'il en est\b"
    rf"|\bmontant\b{_C}{{0,80}}?\bqui excède\b"
)

EN_SIGNED = re.compile(
    r"\bpositive or negative\b"
    r"|\bpositive amounts?\b[^.;]{0,40}\bnegative amounts?\b"
)
FR_SIGNED = re.compile(
    r"\bpositifs? ou négatifs?\b"
    r"|\bpositives? ou négatives?\b"
    r"|\bmontants? positifs?\b[^.;]{0,80}\bmontants? négatifs?\b"
)

EN_FORMULA = re.compile(
    rf"\b(?:determined|calculated|obtained)(?:{_C}{{0,150}}?)\bby (?:or in accordance with )?the (?:following )?formula\b"
)
FR_FORMULA = re.compile(
    rf"\b(?:obtenue?|s'obtient|calculée?|déterminée?|établie?)(?:{_C}{{0,150}}?)\b(?:par|selon) la formule\b"
    r"|\brésultat(?:,? positif ou négatif,?)? du calcul suivant\b"
    rf"|\b(?:obtenue?|calculée?|déterminée?)(?:{_C}{{0,50}}?)\b(?:par|selon) le calcul suivant\b"
)

EN_GENERAL_FLOOR = re.compile(r"algebraic formula.*negative.*deemed to be nil")
FR_GENERAL_FLOOR = re.compile(r"formule algébrique.*négatif.*égal à zéro")

EN_AMOUNTS = re.compile(
    rf"\$([\d,]+(?:\.\d+)?)(?:\s+({'|'.join(EN_MULTIPLIERS)}))?\b"
)
FR_AMOUNTS = re.compile(r"(\d{1,3}(?: \d{3})+|\d+)\s*\$")


def attachments(text, patterns, render, value):
    """The set of comparator kinds the text attaches to `value`."""
    a_re = en_amount_re(value) if render is en_amount else (
        re.escape(render(value)) if render(value) is not None else None
    )
    if a_re is None:
        return set()
    kinds = set()
    for kind, pat in patterns:
        if re.search(pat.replace("{A}", a_re), text):
            kinds.add(kind)
    return kinds


def text_amounts(text, amount_re):
    vals = set()
    for m in amount_re.finditer(text):
        try:
            val = Fraction(m.group(1).replace(",", "").replace(" ", ""))
            if m.lastindex and m.lastindex >= 2 and m.group(2):
                val *= EN_MULTIPLIERS[m.group(2).lower()]
            vals.add(val)
        except Exception:
            pass
    return vals


# ---------------------------------------------------------------- packets

def outer_formula_text(el):
    """Normalized text of `el` outside <FormulaGroup> subtrees.
    Prevents inner-component floor or signed phrases inside a
    FormulaGroup from masking the outer formula's floor posture."""
    if el is None:
        return ""
    parts = []

    def walk(node):
        if node.tag == "FormulaGroup":
            return
        if node.text:
            parts.append(node.text)
        for ch in node:
            walk(ch)
            if ch.tail:
                parts.append(ch.tail)

    walk(el)
    return acc.norm(" ".join(parts))


def _fr_definition_element(scope, rule):
    """Match the specific French <Definition> element inside `scope`
    using the bilingual <DefinedTermEn> tag, avoiding whole-subsection
    bleed across sibling definitions."""
    fr_defs = list(scope.iter("Definition"))
    if not fr_defs:
        return None
    q = acc.norm(rule.get("quote") or "")
    st = acc.norm(rule.get("statement") or "")
    raw_st = acc.norm((rule.get("statement") or "").lower())

    def own_en_terms(d):
        t_el = d.find("Text")
        terms = [
            acc.norm(t.text)
            for t in (t_el.findall(".//DefinedTermEn") if t_el is not None else [])
            if acc.norm(t.text)
        ]
        if not terms:
            terms = [acc.norm(t.text) for t in d.findall(".//DefinedTermEn") if acc.norm(t.text)]
        return terms

    for pred in (
        lambda term: q.startswith(term),
        lambda term: st.startswith(term),
        lambda term: bool(re.search(
            r"['\"\u201c\u2018]" + re.escape(term) + r"['\"\u201d\u2019]", raw_st
        )),
        lambda term: bool(re.search(
            r"\bdefinition (?:of )?" + re.escape(term) + r"\b", st
        )),
    ):
        best, best_len = None, -1
        for d in fr_defs:
            for term in own_en_terms(d):
                if pred(term) and len(term) > best_len:
                    best, best_len = d, len(term)
        if best is not None:
            return best
    return None


def packet_element_fr(section_el, parent, rule, en_term=None,
                      allow_quote_fallback=True):
    """French packet selection: directed navigation by provision
    path (with <Definition> isolation via <DefinedTermEn> when
    kind == 'definition' in a definitions subsection). Falls back
    to the whole section element."""
    provision = rule.get("provision") or ""
    section = rule.get("section") or ""
    rest = provision[len(section):] if provision.startswith(section) else ""
    path = re.findall(r"\(([\w.]+)\)", rest)
    if rule.get("kind") == "definition" and len(path) <= 1:
        scope = section_el
        if path:
            sub = acc.find_labelled(section_el, path[0])
            if sub is not None:
                scope = sub
        if en_term is not None:
            target = acc.norm(en_term)
            for candidate in scope.iter("Definition"):
                terms = candidate.findall(".//DefinedTermEn")
                if any(acc.norm(term.text) == target for term in terms):
                    return candidate
            return scope
        if allow_quote_fallback:
            defn = _fr_definition_element(scope, rule)
            if defn is not None:
                return defn
    if not path:
        return section_el
    cur = section_el
    for comp in path:
        nxt = acc.find_labelled(cur, comp)
        if nxt is None:
            return section_el
        cur = nxt
    return cur


def general_floor_sections(sections, parent, wanted, lang):
    """Return the subset of `wanted` section labels governed by a general
    negative-amount nil-floor section for algebraic formulas in the XML
    (e.g., ITA s. 257 Act-wide, ETA s. 125 Part IX)."""
    floor_pat = EN_GENERAL_FLOOR if lang == "en" else FR_GENERAL_FLOOR
    act_phrase = "under this act" if lang == "en" else "la présente loi"
    part_phrase = "under this part" if lang == "en" else "la présente partie"

    covered = set()
    for cand in ("257", "125"):
        sec_el = sections.get(cand)
        if sec_el is None:
            continue
        t = acc.elem_text(sec_el)
        if not floor_pat.search(t):
            continue
        if act_phrase in t:
            return set(wanted)
        if part_phrase in t:
            body = parent.get(sec_el)
            if body is None:
                continue
            children = list(body)
            sec_idx = next((i for i, ch in enumerate(children) if ch is sec_el), None)
            if sec_idx is None:
                continue
            part_indices = [
                i for i, ch in enumerate(children)
                if ch.tag == "Heading"
                and re.match(r"PART(?:IE)?\b", (ch.findtext("Label") or "").strip(), re.I)
            ]
            lo = max((p for p in part_indices if p <= sec_idx), default=0)
            hi = min((p for p in part_indices if p > sec_idx), default=len(children))
            for ch in children[lo:hi]:
                if ch.tag == "Section":
                    lbl = acc.norm(ch.findtext("Label"))
                    if lbl in wanted:
                        covered.add(lbl)
    return covered


# ---------------------------------------------------------------- main

def run(rules, xml_path, lang, en_terms=None):
    if lang == "en":
        patterns, render, floor_re = EN_PATTERNS, en_amount, EN_FLOOR
        signed_re, alg_re = EN_SIGNED, EN_FORMULA
        amount_re = EN_AMOUNTS
    else:
        patterns, render, floor_re = FR_PATTERNS, fr_amount, FR_FLOOR
        signed_re, alg_re = FR_SIGNED, FR_FORMULA
        amount_re = FR_AMOUNTS

    wanted = {r["section"] for r in rules}
    sections, parent = acc.load_sections(xml_path, wanted | {"125", "257"})
    missing = wanted - set(sections)
    if missing:
        return None, f"sections not found in {lang} XML: {sorted(missing)}"
    general_floor_secs = general_floor_sections(sections, parent, wanted, lang)

    packets, texts = {}, {}
    for r in rules:
        if lang == "en":
            el = acc.packet_element(sections[r["section"]], parent, r)
            if en_terms is not None and el is not None and el.tag == "Definition":
                term = el.find(".//DefinedTermEn")
                if term is not None:
                    en_terms[r["id"]] = acc.elem_text(term)
        else:
            if en_terms is not None and r["id"] not in en_terms:
                el = sections[r["section"]]
                provision = r.get("provision") or ""
                section = r.get("section") or ""
                rest = provision[len(section):] if provision.startswith(section) else ""
                for comp in re.findall(r"\(([\w.]+)\)", rest):
                    nxt = acc.find_labelled(el, comp)
                    if nxt is None:
                        el = sections[r["section"]]
                        break
                    el = nxt
            else:
                el = packet_element_fr(
                    sections[r["section"]], parent, r,
                    en_term=(en_terms.get(r["id"]) if en_terms is not None else None),
                    allow_quote_fallback=(en_terms is None))
        packets[r["id"]] = el
        texts[r["id"]] = acc.elem_text(el) if el is not None else None

    flags = []

    def flag(rule_id, check, evidence, value=None, kind=None):
        f = {"rule": rule_id, "lang": lang, "check": check,
             "evidence": evidence}
        if value is not None:
            f["value"] = str(value)
        if kind is not None:
            f["kind"] = kind
        flags.append(f)

    formula_rules = [r for r in rules if r.get("formula") is not None]

    # ---- C1 forward + C3 floor, per rule
    for r in formula_rules:
        rid = r["id"]
        text = texts.get(rid)
        if text is None:
            flag(rid, "C0", "packet text unavailable in this language")
            continue
        facts = formula_facts(r["formula"], [])
        seen = set()
        for (v, kind) in facts:
            if (v, kind) in seen:
                continue
            seen.add((v, kind))
            kinds = attachments(text, patterns, render, v)
            if kind not in kinds:
                if kinds:
                    flag(rid, "C1",
                         f"formula uses amount {v} as '{kind}' but the "
                         f"{lang} text attaches {sorted(kinds)} to it",
                         value=v, kind=kind)
                else:
                    flag(rid, "C1",
                         f"formula uses amount {v} as '{kind}' but no "
                         f"comparator phrase attaches to that amount in "
                         f"the {lang} provision text",
                         value=v, kind=kind)
        # C3: the formula floor (evaluated outside <FormulaGroup> subtrees
        # so inner component definitions cannot mask the outer formula).
        top = formula_top(r["formula"])
        c3_text = outer_formula_text(packets[rid])
        local_floor = bool(floor_re.search(c3_text))
        signed_opt_out = bool(signed_re.search(c3_text))
        general_floor = (
            r["section"] in general_floor_secs
            and bool(alg_re.search(c3_text))
            and not signed_opt_out
        )
        text_floor = local_floor or general_floor
        if top == "sub":
            if not is_bounded_sub(r["formula"]) and not signed_opt_out and text_floor:
                why = (
                    "the text carries statutory nil-floor words"
                    if local_floor
                    else "the provision states an unexcepted algebraic formula "
                         "governed by a general statutory nil floor"
                )
                flag(rid, "C3",
                     f"{why}, but the formula's top operation is a bare "
                     "subtraction (sub)")
        elif top == "excess":
            if signed_opt_out:
                flag(rid, "C3",
                     f"the {lang} provision text expressly permits a positive "
                     "or negative result, but the formula's top operation "
                     "is excess (floored at zero)")
            elif not text_floor:
                flag(rid, "C3",
                     "the formula's top operation is excess (floored "
                     "at zero) but no floor words were found in the "
                     f"{lang} provision text")

    # ---- C2 reverse, grouped by shared packet element
    groups = {}
    for r in formula_rules:
        el = packets.get(r["id"])
        if el is not None:
            groups.setdefault(id(el), []).append(r)
    for members in groups.values():
        text = texts[members[0]["id"]]
        group_facts = set()
        for r in members:
            group_facts |= set(formula_facts(r["formula"], []))
        for v in sorted(text_amounts(text, amount_re)):
            kinds = attachments(text, patterns, render, v)
            for kind in sorted(kinds):
                if kind in ("ge", "lt", "gt"):
                    continue  # condition comparators, not formula facts
                if (v, kind) not in group_facts:
                    flag(members[0]["id"], "C2",
                         f"the {lang} text attaches '{kind}' to amount "
                         f"{v} but no formula of the rules encoding "
                         f"this text ({', '.join(r['id'] for r in members)}) "
                         f"uses it as '{kind}'",
                         value=v, kind=kind)
    return flags, None


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--rules", required=True)
    ap.add_argument("--xml-en", required=True)
    ap.add_argument("--xml-fr")
    ap.add_argument("--out")
    args = ap.parse_args()

    data = json.load(open(args.rules))
    rules = data["rules"] if isinstance(data, dict) else data

    all_flags = []
    en_terms = {}
    en_flags, err = run(rules, args.xml_en, "en", en_terms=en_terms)
    if err:
        print(err, file=sys.stderr)
        return 2
    all_flags.extend(en_flags)
    if args.xml_fr:
        flags, err = run(rules, args.xml_fr, "fr", en_terms=en_terms)
        if err:
            print(err, file=sys.stderr)
            return 2
        all_flags.extend(flags)

    n_formula = len([r for r in rules if r.get("formula") is not None])
    report = {
        "rules": len(rules),
        "rules_with_formulas": n_formula,
        "rules_out_of_scope":
            [r["id"] for r in rules if r.get("formula") is None],
        "flags": all_flags,
        "unaccounted": len(all_flags),
    }
    if args.out:
        json.dump(report, open(args.out, "w"), indent=1)
    for f in all_flags:
        print(f"{f['rule']} [{f['lang']}/{f['check']}] {f['evidence']}")
    print(f"comparator accounting: {n_formula} formula rules, "
          f"{len(all_flags)} unaccounted items")
    return 1 if all_flags else 0


if __name__ == "__main__":
    sys.exit(main())
