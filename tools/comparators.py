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
  - a formula whose top operation is `excess`: the text must
    carry the floor words ("the amount, if any, determined by
    the formula"; French "la somme positive obtenue par la
    formule"). A formula whose top is a bare `sub` where the
    text carries those words is flagged (check C3): the floor
    is missing, the same defect class as Layer 1's T4, seen
    from the comparator side.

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


# ---------------------------------------------------------------- text

def en_amount(v):
    """How an integer dollar value appears in English text."""
    return f"{int(v):,}" if v.denominator == 1 else None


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
    ("cap", r"not more than \${A}\b"),
    ("cap", r"maximum of \${A}\b"),
    ("excess-base", r"exceeds \${A}\b"),
    ("excess-base", r"exceed \${A}\b"),
    ("excess-base", r"in excess of \${A}\b"),
    ("excess-base", r"excess over \${A}\b"),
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

EN_FLOOR = re.compile(r"amount, if any, determined by the formula")
FR_FLOOR = re.compile(r"somme positive obtenue par la formule")

EN_AMOUNTS = re.compile(r"\$([\d,]+(?:\.\d+)?)")
FR_AMOUNTS = re.compile(r"(\d{1,3}(?: \d{3})+|\d+)\s*\$")


def attachments(text, patterns, render, value):
    """The set of comparator kinds the text attaches to `value`."""
    a = render(value)
    if a is None:
        return set()
    kinds = set()
    for kind, pat in patterns:
        if re.search(pat.replace("{A}", re.escape(a)), text):
            kinds.add(kind)
    return kinds


def text_amounts(text, amount_re):
    vals = set()
    for m in amount_re.finditer(text):
        try:
            vals.add(Fraction(m.group(1).replace(",", "").replace(" ", "")))
        except Exception:
            pass
    return vals


# ---------------------------------------------------------------- packets

def packet_element_fr(section_el, parent, rule, en_term=None,
                      allow_quote_fallback=True):
    """French packet selection: directed navigation by provision
    path, then `<Definition>` matching via `<DefinedTermEn>` when
    the path stops at a definitions subsection/section."""
    provision = rule.get("provision") or ""
    section = rule.get("section") or ""
    rest = provision[len(section):] if provision.startswith(section) else ""
    path = re.findall(r"\(([\w.]+)\)", rest)
    cur = section_el
    for comp in path:
        nxt = acc.find_labelled(cur, comp)
        if nxt is None:
            cur = section_el
            break
        cur = nxt

    # Narrow to the specific <Definition> element using <DefinedTermEn>.
    # When the English pass already ran (allow_quote_fallback=False),
    # ordinary provisions carry no en_term and must stay at `cur`
    # instead of risking a quote-prefix match to a sibling <Definition>.
    defs = cur.findall(".//Definition")
    if defs:
        if en_term is not None:
            target = acc.norm(en_term)
            if target:
                for d in defs:
                    te = d.find(".//DefinedTermEn")
                    if te is not None and acc.elem_text(te) == target:
                        return d
            return cur
        if allow_quote_fallback and rule.get("kind") in (None, "definition"):
            quote_norm = acc.norm(rule.get("quote") or "").lower()
            if quote_norm:
                best = None
                best_len = 0
                for d in defs:
                    te = d.find(".//DefinedTermEn")
                    if te is not None:
                        t = acc.elem_text(te)
                        if t and quote_norm.startswith(t) and len(t) > best_len:
                            best = d
                            best_len = len(t)
                if best is not None:
                    return best
    return cur


# ---------------------------------------------------------------- main

def run(rules, xml_path, lang, en_terms=None):
    if lang == "en":
        patterns, render, floor_re = EN_PATTERNS, en_amount, EN_FLOOR
        amount_re = EN_AMOUNTS
    else:
        patterns, render, floor_re = FR_PATTERNS, fr_amount, FR_FLOOR
        amount_re = FR_AMOUNTS

    wanted = {r["section"] for r in rules}
    sections, parent = acc.load_sections(xml_path, wanted)
    missing = wanted - set(sections)
    if missing:
        return None, f"sections not found in {lang} XML: {sorted(missing)}"

    packets, texts = {}, {}
    for r in rules:
        if lang == "en":
            el = acc.packet_element(sections[r["section"]], parent, r)
            if en_terms is not None and el is not None and el.tag == "Definition":
                te = el.find(".//DefinedTermEn")
                if te is not None:
                    en_terms[r["id"]] = acc.elem_text(te)
        else:
            term = en_terms.get(r["id"]) if en_terms is not None else None
            el = packet_element_fr(
                sections[r["section"]], parent, r,
                en_term=term, allow_quote_fallback=(en_terms is None))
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
        # C3: the formula floor.
        top = formula_top(r["formula"])
        text_floor = bool(floor_re.search(text))
        if top == "sub" and text_floor:
            flag(rid, "C3",
                 "the text deems paid the amount, if any, determined "
                 "by the formula (a floor at zero), but the formula's "
                 "top operation is a bare subtraction (sub)")
        elif top == "excess" and not text_floor:
            # The 1.3 deeming rules carry their floor in the words
            # "the amount, if any, by which ... exceeds ...", not
            # in the formula preamble phrase; accept that shape.
            if not re.search(r"amount, if any, by which", text) \
                    and not re.search(r"somme positive|excédent", text):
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
    en_flags, en_err = run(rules, args.xml_en, "en", en_terms=en_terms)
    if en_err:
        print(en_err, file=sys.stderr)
        return 2
    all_flags.extend(en_flags)
    if args.xml_fr:
        fr_flags, fr_err = run(rules, args.xml_fr, "fr", en_terms=en_terms)
        if fr_err:
            print(fr_err, file=sys.stderr)
            return 2
        all_flags.extend(fr_flags)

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
