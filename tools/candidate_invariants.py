#!/usr/bin/env python3
"""Candidate invariant generator (Machinery M2; see docs/machinery.md).

Reads a block's rules JSON (`results/<block>-rules.json`), inspects every
typed `CaLaw.Rules.Expr` formula, and emits a structured list of
*candidate* properties in the property kinds of `CaLaw/Rules/Properties.lean`:

  - `Floor`          (from excess-topped, max-with-0, or nonnegatively floored shapes)
  - `Monotone`       (from phase-in and non-decreasing shapes)
  - `Antitone`       (from phase-out and non-increasing shapes)
  - `UpperBound`     (from `lesser(cap, ...)` and additive/reduced cap shapes)
  - `ClawbackBound`  (from recursive downward Lipschitz rate analysis on phase-outs
                      and combined two-component phase-outs)
  - `Abuts`          (from two floored phase-outs where component 1's exhaustion
                      point `T1 + C1/r1` meets component 2's threshold `T2`)
  - `Exclusive`      (pair candidate to test whether two components ever both pay)
  - `Band`           (from two phase-outs where component 2 outlasts a floored
                      component 1, recording any base-saturation assumptions)
  - `NoNetting`      (via `UsesOnly` / `varsOf`, when formula groups share no variables)

IMPORTANT: Every emitted item is a *candidate to test*, NEVER a proved
claim. Per `docs/machinery.md`, each candidate must still be tested on a
grid, checked at its boundaries, and proved or recorded as limited in the
block's `*Properties.lean` file before anything is claimed as established.

Usage:
  python3 tools/candidate_invariants.py --rules results/stage1-cwb-rules.json
  python3 tools/candidate_invariants.py --rules results/stage1-cwb-rules.json \\
      --out /tmp/cwb-candidates.json --md /tmp/cwb-candidates.md
"""

from __future__ import annotations

import argparse
import json
from fractions import Fraction
from pathlib import Path
from typing import Any


DISCLAIMER = (
    "CANDIDATES ONLY — NOT PROVED CLAIMS. Every item in this list was derived "
    "mechanically from typed Expr formula shapes (Machinery M2). Each candidate "
    "must be tested on a grid, checked at its boundaries, and formally proved "
    "(or refuted / recorded as limited) in the block's *Properties.lean file "
    "before it records any established fact."
)


# ------------------------------------------------------------------ Fraction helpers

def parse_frac(raw: Any) -> Fraction:
    """Parse JSON Expr numeric strings like '1395', '15/100', '7.5/100', '1/6'."""
    parts = str(raw).strip().split("/")
    val = Fraction(parts[0])
    for p in parts[1:]:
        val = val / Fraction(p)
    return val


def fmt_frac(val: Fraction, parens_if_frac: bool = False) -> str:
    """Format an exact Fraction cleanly without losing precision."""
    if val.denominator == 1:
        return str(val.numerator)
    s = f"{val.numerator}/{val.denominator}"
    return f"({s})" if parens_if_frac else s


def fmt_lean_amount(val: Fraction) -> str:
    """Format an exact Fraction as a Lean `Amount` literal `⟨n, d⟩`."""
    return f"⟨{val.numerator}, {val.denominator}⟩"


# ------------------------------------------------------------------ AST helpers

def op_of(node: Any) -> tuple[str | None, Any]:
    if isinstance(node, dict) and len(node) == 1:
        ((op, args),) = node.items()
        return op, args
    return None, None


def lit_value(node: Any) -> Fraction | None:
    op, args = op_of(node)
    if op == "lit":
        try:
            return parse_frac(args)
        except Exception:
            return None
    return None


def vars_of(node: Any) -> list[str]:
    """Return variables in traversal order, deduplicated (matches `varsOf`)."""
    seen: list[str] = []

    def walk(e: Any) -> None:
        op, args = op_of(e)
        if op is None:
            return
        if op == "var":
            if args not in seen:
                seen.append(args)
        elif op in ("add", "sub", "mul", "lesser", "greater", "excess"):
            walk(args[0])
            walk(args[1])
        elif op == "rate":
            walk(args[1])

    walk(node)
    return seen


def contains_op(node: Any, target_op: str) -> bool:
    op, args = op_of(node)
    if op is None:
        return False
    if op == target_op:
        return True
    if op in ("add", "sub", "mul", "lesser", "greater", "excess"):
        return contains_op(args[0], target_op) or contains_op(args[1], target_op)
    if op == "rate":
        return contains_op(args[1], target_op)
    return False


def sum_vars(node: Any) -> tuple[str, ...] | None:
    """If `node` is a single variable or an additive sum of variables, return sorted tuple."""
    op, args = op_of(node)
    if op == "var":
        return (args,)
    if op == "add":
        lv = sum_vars(args[0])
        rv = sum_vars(args[1])
        if lv is not None and rv is not None:
            return tuple(sorted(lv + rv))
    return None


def expr_label(node: Any) -> str:
    """Compact human-readable label for a variable or sum-of-variables expression."""
    op, args = op_of(node)
    if op == "var":
        return str(args)
    if op == "add":
        return f"{expr_label(args[0])} + {expr_label(args[1])}"
    return "expr"


def is_always_nonneg(node: Any) -> bool:
    """Return True if `node` is structurally guaranteed ≥ 0 for all inputs."""
    op, args = op_of(node)
    if op is None:
        return False
    if op == "lit":
        v = lit_value(node)
        return v is not None and v >= 0
    if op == "excess":
        return True
    if op == "add":
        return is_always_nonneg(args[0]) and is_always_nonneg(args[1])
    if op == "rate":
        r = parse_frac(args[0])
        return r >= 0 and is_always_nonneg(args[1])
    if op == "mul":
        return is_always_nonneg(args[0]) and is_always_nonneg(args[1])
    if op == "lesser":
        return is_always_nonneg(args[0]) and is_always_nonneg(args[1])
    if op == "greater":
        return is_always_nonneg(args[0]) or is_always_nonneg(args[1])
    return False


def is_nonneg_on_nonneg_inputs(node: Any) -> bool:
    """Return True if `node` is ≥ 0 whenever all referenced variables are ≥ 0."""
    op, args = op_of(node)
    if op is None:
        return False
    if op == "var":
        return True
    if op == "lit":
        v = lit_value(node)
        return v is not None and v >= 0
    if op == "excess":
        return True
    if op == "add":
        return is_nonneg_on_nonneg_inputs(args[0]) and is_nonneg_on_nonneg_inputs(args[1])
    if op == "rate":
        r = parse_frac(args[0])
        return r >= 0 and is_nonneg_on_nonneg_inputs(args[1])
    if op == "mul":
        return is_nonneg_on_nonneg_inputs(args[0]) and is_nonneg_on_nonneg_inputs(args[1])
    if op == "lesser":
        return is_nonneg_on_nonneg_inputs(args[0]) and is_nonneg_on_nonneg_inputs(args[1])
    if op == "greater":
        return is_nonneg_on_nonneg_inputs(args[0]) or is_nonneg_on_nonneg_inputs(args[1])
    return False


# ------------------------------------------------------------------ Polarity & Lipschitz bounds

def _combine_pol(p1: str, p2: str) -> str:
    if p1 == "zero":
        return p2
    if p2 == "zero":
        return p1
    if p1 == p2:
        return p1
    return "mixed"


def _neg_pol(p: str) -> str:
    if p == "pos":
        return "neg"
    if p == "neg":
        return "pos"
    return p


def polarity_of(node: Any, var_name: str) -> str:
    """Determine monotonic polarity of `node` with respect to `var_name`.

    Returns one of: 'zero', 'pos' (monotone), 'neg' (antitone), or 'mixed'.
    """
    op, args = op_of(node)
    if op is None or op == "lit":
        return "zero"
    if op == "var":
        return "pos" if args == var_name else "zero"
    if op == "add":
        return _combine_pol(polarity_of(args[0], var_name), polarity_of(args[1], var_name))
    if op in ("sub", "excess"):
        return _combine_pol(polarity_of(args[0], var_name), _neg_pol(polarity_of(args[1], var_name)))
    if op in ("lesser", "greater"):
        return _combine_pol(polarity_of(args[0], var_name), polarity_of(args[1], var_name))
    if op == "rate":
        r = parse_frac(args[0])
        inner = polarity_of(args[1], var_name)
        if r > 0:
            return inner
        if r < 0:
            return _neg_pol(inner)
        return "zero"
    if op == "mul":
        lv = lit_value(args[0])
        rv = lit_value(args[1])
        if lv is not None:
            inner = polarity_of(args[1], var_name)
            return inner if lv > 0 else (_neg_pol(inner) if lv < 0 else "zero")
        if rv is not None:
            inner = polarity_of(args[0], var_name)
            return inner if rv > 0 else (_neg_pol(inner) if rv < 0 else "zero")
        p0 = polarity_of(args[0], var_name)
        p1 = polarity_of(args[1], var_name)
        if p0 == "zero" and p1 == "zero":
            return "zero"
        if p0 == "zero" and is_always_nonneg(args[0]):
            return p1
        if p1 == "zero" and is_always_nonneg(args[1]):
            return p0
        return "mixed"
    return "mixed"


def lipschitz_bounds(node: Any, var_name: str) -> tuple[Fraction, Fraction] | None:
    """Compute sound `(up_rate, down_rate)` Lipschitz bounds with respect to `var_name`.

    For all `x <= y` (with other variables fixed):
      - `f(y) - f(x) <= up_rate * (y - x)`
      - `f(x) - f(y) <= down_rate * (y - x)`   (the `ClawbackBound` rate!)

    Returns `None` if an unbounded non-constant multiplier prevents a literal rate bound.
    Soundness for `excess` follows directly from Machinery M1 (`excess_lipschitz_left`
    and `excess_lipschitz_right`).
    """
    op, args = op_of(node)
    if op is None or op == "lit":
        return (Fraction(0), Fraction(0))
    if op == "var":
        return (Fraction(1), Fraction(0)) if args == var_name else (Fraction(0), Fraction(0))
    if op == "add":
        b0 = lipschitz_bounds(args[0], var_name)
        b1 = lipschitz_bounds(args[1], var_name)
        if b0 is None or b1 is None:
            return None
        return (b0[0] + b1[0], b0[1] + b1[1])
    if op in ("sub", "excess"):
        b0 = lipschitz_bounds(args[0], var_name)
        b1 = lipschitz_bounds(args[1], var_name)
        if b0 is None or b1 is None:
            return None
        return (b0[0] + b1[1], b0[1] + b1[0])
    if op in ("lesser", "greater"):
        b0 = lipschitz_bounds(args[0], var_name)
        b1 = lipschitz_bounds(args[1], var_name)
        if b0 is None or b1 is None:
            return None
        return (max(b0[0], b1[0]), max(b0[1], b1[1]))
    if op == "rate":
        r = parse_frac(args[0])
        b = lipschitz_bounds(args[1], var_name)
        if b is None:
            return None
        if r >= 0:
            return (r * b[0], r * b[1])
        return ((-r) * b[1], (-r) * b[0])
    if op == "mul":
        lv = lit_value(args[0])
        rv = lit_value(args[1])
        if lv is not None:
            b = lipschitz_bounds(args[1], var_name)
            if b is None:
                return None
            return (lv * b[0], lv * b[1]) if lv >= 0 else ((-lv) * b[1], (-lv) * b[0])
        if rv is not None:
            b = lipschitz_bounds(args[0], var_name)
            if b is None:
                return None
            return (rv * b[0], rv * b[1]) if rv >= 0 else ((-rv) * b[1], (-rv) * b[0])
        # If neither factor depends on var_name, slope is 0
        if var_name not in vars_of(args[0]) and var_name not in vars_of(args[1]):
            return (Fraction(0), Fraction(0))
        return None
    return None


# ------------------------------------------------------------------ Static bounds

def static_upper_bound(node: Any) -> tuple[Fraction, bool] | None:
    """Return `(upper_bound, requires_nonneg_inputs)` if structurally bounded above."""
    op, args = op_of(node)
    if op == "lit":
        v = lit_value(node)
        return (v, False) if v is not None else None
    if op == "lesser":
        l = static_upper_bound(args[0])
        r = static_upper_bound(args[1])
        if l is not None and r is not None:
            return (l[0], l[1]) if l[0] <= r[0] else (r[0], r[1])
        return l if l is not None else r
    if op == "greater":
        l = static_upper_bound(args[0])
        r = static_upper_bound(args[1])
        if l is not None and r is not None:
            return (max(l[0], r[0]), l[1] or r[1])
        return None
    if op == "add":
        l = static_upper_bound(args[0])
        r = static_upper_bound(args[1])
        if l is not None and r is not None:
            return (l[0] + r[0], l[1] or r[1])
        return None
    if op == "rate":
        r = parse_frac(args[0])
        if r == 0:
            return (Fraction(0), False)
        if r > 0:
            ub = static_upper_bound(args[1])
            return (r * ub[0], ub[1]) if ub is not None else None
        return None
    if op == "mul":
        lv = lit_value(args[0])
        rv = lit_value(args[1])
        if lv is not None and lv >= 0:
            ub = static_upper_bound(args[1])
            return (lv * ub[0], ub[1]) if ub is not None else None
        if rv is not None and rv >= 0:
            ub = static_upper_bound(args[0])
            return (rv * ub[0], ub[1]) if ub is not None else None
        return None
    if op == "excess":
        ub = static_upper_bound(args[0])
        if ub is not None and is_nonneg_on_nonneg_inputs(args[1]):
            req = ub[1] or (not is_always_nonneg(args[1]))
            # `excess` is always >= 0, so clamp any negative upper bound to 0
            return (max(Fraction(0), ub[0]), req)
        return None
    if op == "sub":
        ub = static_upper_bound(args[0])
        if ub is not None and is_nonneg_on_nonneg_inputs(args[1]):
            req = ub[1] or (not is_always_nonneg(args[1]))
            return (ub[0], req)
        return None
    return None


def static_lower_bound(node: Any) -> Fraction | None:
    """Return a sound static lower bound for `node` (assuming nonnegative inputs)."""
    op, args = op_of(node)
    if op == "lit":
        return lit_value(node)
    if op == "var":
        return Fraction(0)
    if op == "excess":
        return Fraction(0)
    if op == "add":
        l = static_lower_bound(args[0])
        r = static_lower_bound(args[1])
        if l is not None and r is not None:
            return l + r
        return None
    if op == "lesser":
        l = static_lower_bound(args[0])
        r = static_lower_bound(args[1])
        if l is not None and r is not None:
            return min(l, r)
        return None
    if op == "greater":
        l = static_lower_bound(args[0])
        r = static_lower_bound(args[1])
        if l is not None and r is not None:
            return max(l, r)
        return l if l is not None else r
    if op == "rate":
        r = parse_frac(args[0])
        lb = static_lower_bound(args[1])
        if r >= 0 and lb is not None:
            return r * lb
        return None
    return None


# ------------------------------------------------------------------ Shape detectors

def extract_rate_excess(node: Any) -> dict[str, Any] | None:
    """Match `rate(r, excess(E, T))`, nested `rate(r1, rate(r2, ...))`, `rate(r, E)`, or `excess(E, T)`.

    Also supports non-literal thresholds `excess(E, var)` (with `threshold = None`).
    """
    op, args = op_of(node)
    if op == "rate":
        r = parse_frac(args[0])
        if r <= 0:
            return None
        inner = args[1]
        iop, iargs = op_of(inner)
        if iop == "rate":
            nested = extract_rate_excess(inner)
            if nested is not None:
                return {**nested, "rate": r * nested["rate"]}
            return None
        if iop == "excess":
            sv = sum_vars(iargs[0])
            if sv is not None:
                t = lit_value(iargs[1])
                return {
                    "rate": r,
                    "threshold": t,
                    "thresholdExpr": fmt_frac(t) if t is not None else expr_label(iargs[1]),
                    "vars": sv,
                    "inputExpr": expr_label(iargs[0]),
                    "floored": True,
                }
        sv = sum_vars(inner)
        if sv is not None:
            return {
                "rate": r,
                "threshold": Fraction(0),
                "thresholdExpr": "0",
                "vars": sv,
                "inputExpr": expr_label(inner),
                "floored": False,
            }
    elif op == "excess":
        sv = sum_vars(args[0])
        if sv is not None:
            t = lit_value(args[1])
            return {
                "rate": Fraction(1),
                "threshold": t,
                "thresholdExpr": fmt_frac(t) if t is not None else expr_label(args[1]),
                "vars": sv,
                "inputExpr": expr_label(args[0]),
                "floored": True,
            }
    return None


def extract_cap(node: Any) -> dict[str, Any] | None:
    """Detect a literal or variable upper cap anywhere structurally bounding `node`."""
    # First check direct variable cap `lesser(var, body)` / `excess(lesser(var, body), nonneg)`
    op, args = op_of(node)
    if op == "lesser":
        lv = lit_value(args[0])
        rv = lit_value(args[1])
        if lv is None and rv is None:
            lop, largs = op_of(args[0])
            rop, rargs = op_of(args[1])
            if lop == "var":
                return {
                    "capKind": "var",
                    "capValue": None,
                    "capExpr": str(largs),
                    "requiresNonnegInputs": False,
                    "shape": "cap-lesser-var",
                }
            if rop == "var":
                return {
                    "capKind": "var",
                    "capValue": None,
                    "capExpr": str(rargs),
                    "requiresNonnegInputs": False,
                    "shape": "cap-lesser-var",
                }
    if op == "excess" and not contains_op(args[0], "lit"):
        base_cap = extract_cap(args[0])
        if base_cap is not None and base_cap["capKind"] == "var" and is_nonneg_on_nonneg_inputs(args[1]):
            # `excess(lesser(z, w), b) <= z` holds only when z >= 0 (excess floors at 0)
            base_cap["requiresNonnegInputs"] = True
            base_cap["shape"] = "cap-lesser-var-under-excess"
            return base_cap

    # Structural literal upper bound whenever a `lesser` cap is present in the formula
    if contains_op(node, "lesser"):
        ub = static_upper_bound(node)
        if ub is not None:
            val, req_nonneg = ub
            shape = "cap-lesser"
            if op == "excess":
                shape = "cap-lesser-under-excess"
            elif op == "sub":
                shape = "cap-lesser-under-sub"
            elif op == "add":
                shape = "cap-additive-lesser"
            elif op == "rate":
                shape = "cap-scaled-lesser"
            return {
                "capKind": "literal",
                "capValue": val,
                "capExpr": fmt_frac(val),
                "requiresNonnegInputs": req_nonneg,
                "shape": shape,
            }
    return None


def extract_phase_in(node: Any) -> dict[str, Any] | None:
    """Detect a phase-in component inside `node`."""
    op, args = op_of(node)
    if op == "rate":
        r = parse_frac(args[0])
        if r > 0:
            inner_pi = extract_phase_in(args[1])
            if inner_pi is not None:
                return {
                    **inner_pi,
                    "rate": r * inner_pi["rate"],
                    "cap": r * inner_pi["cap"] if inner_pi["cap"] is not None else None,
                }
    if op in ("excess", "sub"):
        left_pi = extract_phase_in(args[0])
        if left_pi is not None:
            return left_pi
    if op == "greater":
        lv = lit_value(args[0])
        rv = lit_value(args[1])
        if lv is not None:
            return extract_phase_in(args[1])
        if rv is not None:
            return extract_phase_in(args[0])
    if op == "add":
        l_pi = extract_phase_in(args[0])
        if l_pi is not None:
            return l_pi
        r_pi = extract_phase_in(args[1])
        if r_pi is not None:
            return r_pi
    if op == "lesser":
        lv = lit_value(args[0])
        rv = lit_value(args[1])
        if lv is not None:
            re_match = extract_rate_excess(args[1])
            if re_match is not None and re_match["floored"] and re_match["threshold"] is not None:
                crossing = re_match["threshold"] + lv / re_match["rate"]
                return {**re_match, "cap": lv, "capCrossing": crossing}
        if rv is not None:
            re_match = extract_rate_excess(args[0])
            if re_match is not None and re_match["floored"] and re_match["threshold"] is not None:
                crossing = re_match["threshold"] + rv / re_match["rate"]
                return {**re_match, "cap": rv, "capCrossing": crossing}
    re_match = extract_rate_excess(node)
    if re_match is not None and re_match["floored"]:
        return {**re_match, "cap": None, "capCrossing": None}
    return None


def _unwrap_zero_floor(node: Any) -> tuple[Any, bool]:
    """Unwrap `greater(0, inner)` or `greater(inner, 0)` indicating an explicit 0 floor."""
    op, args = op_of(node)
    if op == "greater":
        if lit_value(args[0]) == Fraction(0):
            return args[1], True
        if lit_value(args[1]) == Fraction(0):
            return args[0], True
    return node, False


def extract_phase_out(node: Any, outer_floored: bool = False) -> dict[str, Any] | None:
    """Detect a phase-out (root, scaled by `rate`, floored by `greater(0, ...)`, or nested in `sub(..., other)`)."""
    inner, has_zero_floor = _unwrap_zero_floor(node)
    if has_zero_floor:
        return extract_phase_out(inner, outer_floored=True)

    op, args = op_of(node)
    if op == "rate":
        s = parse_frac(args[0])
        if s > 0:
            sub_po = extract_phase_out(args[1], outer_floored=outer_floored)
            if sub_po is not None and sub_po["shape"] == "phase-out":
                return {
                    **sub_po,
                    "rate": s * sub_po["rate"] if sub_po["rate"] is not None else None,
                    "baseCap": s * sub_po["baseCap"] if sub_po["baseCap"] is not None else None,
                    "baseMin": s * sub_po["baseMin"] if sub_po["baseMin"] is not None else None,
                }
        return None

    if op not in ("excess", "sub"):
        return None

    base, reduction = args[0], args[1]
    is_floored = (op == "excess") or outer_floored
    re_match = extract_rate_excess(reduction)

    if re_match is None:
        # Handle `sub(sub(base, phase_out), prior_offset)` where the outer subtrahend is an
        # unrelated variable/expression (e.g. ITA s. 122.5(3.001)-(3.004) subtracting prior credit)
        nested = extract_phase_out(base, outer_floored=False)
        if nested is not None and nested["shape"] == "phase-out":
            red_vars = set(vars_of(reduction))
            if not (red_vars & set(nested["vars"])):
                # Outer `sub(..., reduction)` without an excess/max-0 wrapper is unfloored
                return {
                    **nested,
                    "floored": is_floored and nested["floored"],
                    "exhaustion": None,  # shifted by subtracted `reduction`
                    "unconditionalExhaustion": None,
                }

        # Also handle `excess(base, lesser(var, lit))` (e.g., CWB secondary earner exemption)
        rop, rargs = op_of(reduction)
        if rop == "lesser":
            lv = lit_value(rargs[0])
            rv = lit_value(rargs[1])
            if rv is not None:
                sv = sum_vars(rargs[0])
                if sv is not None:
                    return {
                        "rate": Fraction(1),
                        "threshold": Fraction(0),
                        "thresholdExpr": "0",
                        "vars": sv,
                        "inputExpr": expr_label(rargs[0]),
                        "floored": is_floored,
                        "baseCap": lit_value(base),
                        "baseMin": None,
                        "baseVars": vars_of(base),
                        "reductionCap": rv,
                        "exhaustion": None,
                        "unconditionalExhaustion": None,
                        "shape": "capped-deduction",
                    }
            if lv is not None:
                sv = sum_vars(rargs[1])
                if sv is not None:
                    return {
                        "rate": Fraction(1),
                        "threshold": Fraction(0),
                        "thresholdExpr": "0",
                        "vars": sv,
                        "inputExpr": expr_label(rargs[1]),
                        "floored": is_floored,
                        "baseCap": lit_value(base),
                        "baseMin": None,
                        "baseVars": vars_of(base),
                        "reductionCap": lv,
                        "exhaustion": None,
                        "unconditionalExhaustion": None,
                        "shape": "capped-deduction",
                    }
        return None

    # Use sound recursive Lipschitz rate so if `base` also falls in `vars`, the total rate is exact
    base_vars = vars_of(base)
    base_cap_res = static_upper_bound(base)
    base_cap = base_cap_res[0] if base_cap_res is not None else None
    base_min = static_lower_bound(base)

    # Compute exact rate via recursive Lipschitz analysis on the full node.
    # If `lipschitz_bounds` is None (e.g., base is nonlinear in the phase-out variable),
    # leave `rate` as None so we never emit an unsound fallback rate.
    lip = lipschitz_bounds(node, re_match["vars"][0])
    total_rate = lip[1] if (lip is not None and lip[1] > 0) else None

    # Exhaustion at zero is ONLY valid when the phase-out is floored AND `base` does not depend on `vars`
    base_independent = not (set(base_vars) & set(re_match["vars"]))
    exhaustion = None
    unconditional_exhaustion = None
    if is_floored and base_independent and re_match["threshold"] is not None and re_match["rate"] > 0:
        if base_cap is not None:
            exhaustion = re_match["threshold"] + max(Fraction(0), base_cap) / re_match["rate"]
        if base_min is not None and base_min > 0:
            unconditional_exhaustion = re_match["threshold"] + base_min / re_match["rate"]

    return {
        "rate": total_rate,
        "outerRate": re_match["rate"],
        "threshold": re_match["threshold"],
        "thresholdExpr": re_match["thresholdExpr"],
        "vars": re_match["vars"],
        "inputExpr": re_match["inputExpr"],
        "floored": is_floored,
        "baseCap": base_cap,
        "baseMin": base_min,
        "baseVars": base_vars,
        "baseIndependent": base_independent,
        "reductionCap": None,
        "exhaustion": exhaustion,
        "unconditionalExhaustion": unconditional_exhaustion,
        "shape": "phase-out",
    }


# ------------------------------------------------------------------ Candidate generator

def generate_candidates(rules_data: Any, source_path: str = "") -> dict[str, Any]:
    """Generate the full candidate invariant report for a block's rules JSON."""
    if isinstance(rules_data, list):
        rules = rules_data
        block_id = Path(source_path).stem.removesuffix("-rules") if source_path else "unknown"
    else:
        rules = rules_data.get("rules", [])
        block_id = rules_data.get("block") or (
            Path(source_path).stem.removesuffix("-rules") if source_path else "unknown"
        )

    formula_rules = [r for r in rules if r.get("formula")]
    candidates: list[dict[str, Any]] = []
    phase_outs: list[dict[str, Any]] = []
    rule_vars: list[tuple[dict[str, Any], list[str]]] = []

    def add_cand(
        kind: str,
        rules_involved: list[str],
        provisions: list[str],
        shape: str,
        statement: str,
        details: dict[str, Any],
    ) -> None:
        candidates.append({
            "id": f"M2-{len(candidates) + 1:03d}",
            "status": "candidate",
            "propertyKind": kind,
            "rules": rules_involved,
            "provisions": provisions,
            "shape": shape,
            "statement": statement,
            "details": details,
        })

    # ---- Per-rule candidates ----
    for r in formula_rules:
        rid = r["id"]
        prov = r.get("provision", "")
        expr = r["formula"]
        vs = vars_of(expr)
        rule_vars.append((r, vs))
        root_op, _ = op_of(expr)

        # 1. Floor candidates
        if is_always_nonneg(expr):
            shape_desc = "excess-topped" if root_op == "excess" else f"nonneg-{root_op}"
            add_cand(
                kind="Floor",
                rules_involved=[rid],
                provisions=[prov],
                shape=shape_desc,
                statement=f"Floor ({rid}): computed amount is never negative (unconditional).",
                details={"unconditional": True, "rootOp": root_op},
            )
        elif is_nonneg_on_nonneg_inputs(expr) and vs:
            add_cand(
                kind="Floor",
                rules_involved=[rid],
                provisions=[prov],
                shape=f"nonneg-on-nonneg-inputs ({root_op})",
                statement=(
                    f"Floor ({rid}): computed amount is nonnegative whenever "
                    f"inputs ({', '.join(vs)}) are nonnegative."
                ),
                details={"unconditional": False, "requiresNonnegVars": vs, "rootOp": root_op},
            )

        # 2. Upper-bound cap candidates
        cap = extract_cap(expr)
        if cap is not None:
            cap_str = cap["capExpr"]
            cond = (
                " (holding when subtracted / reduction terms are nonnegative)"
                if cap["requiresNonnegInputs"]
                else ""
            )
            add_cand(
                kind="UpperBound",
                rules_involved=[rid],
                provisions=[prov],
                shape=cap["shape"],
                statement=f"UpperBound ({rid}): computed amount is at most {cap_str}{cond}.",
                details={
                    "capKind": cap["capKind"],
                    "cap": cap_str,
                    "leanCap": fmt_lean_amount(cap["capValue"]) if cap["capValue"] is not None else cap_str,
                    "requiresNonnegInputs": cap["requiresNonnegInputs"],
                },
            )

        # 3. Phase-in / Monotone & Phase-out / Antitone + ClawbackBound per variable
        pi = extract_phase_in(expr)
        po = extract_phase_out(expr)
        if po is not None and po["shape"] == "phase-out":
            phase_outs.append({"rule": r, "po": po, "pi": pi, "vars": vs})

        for v in vs:
            pol = polarity_of(expr, v)
            if pol == "pos":
                is_pi_var = pi is not None and v in pi["vars"]
                shape_desc = "phase-in" if is_pi_var else "monotone-expr"
                det: dict[str, Any] = {"variable": v}
                if is_pi_var and pi is not None:
                    det["rate"] = fmt_frac(pi["rate"])
                    det["threshold"] = pi["thresholdExpr"]
                    if pi["cap"] is not None:
                        det["cap"] = fmt_frac(pi["cap"])
                        det["capCrossing"] = fmt_frac(pi["capCrossing"])
                add_cand(
                    kind="Monotone",
                    rules_involved=[rid],
                    provisions=[prov],
                    shape=shape_desc,
                    statement=f"Monotone ({rid} in {v}): computed amount never falls as {v} rises.",
                    details=det,
                )
            elif pol == "neg":
                is_po_var = po is not None and v in po["vars"]
                shape_desc = po["shape"] if is_po_var and po is not None else "antitone-expr"
                det = {"variable": v}
                if is_po_var and po is not None:
                    if po["rate"] is not None:
                        det["rate"] = fmt_frac(po["rate"])
                    det["threshold"] = po["thresholdExpr"]
                    if po["exhaustion"] is not None:
                        det["exhaustionPoint"] = fmt_frac(po["exhaustion"])
                add_cand(
                    kind="Antitone",
                    rules_involved=[rid],
                    provisions=[prov],
                    shape=shape_desc,
                    statement=f"Antitone ({rid} in {v}): computed amount never rises as {v} rises.",
                    details=det,
                )

                # Emit ClawbackBound using sound recursive downward Lipschitz rate
                lip = lipschitz_bounds(expr, v)
                if lip is not None and lip[1] > 0:
                    down_rate = lip[1]
                    # Only emit ClawbackBound for phase-out shapes or explicit rate-driven drops
                    # (avoid noisy rate-1 bounds on simple capped deductions like secondary-earner exemption)
                    emit_cb = (is_po_var and po is not None and po["shape"] == "phase-out") or (
                        contains_op(expr, "rate") and down_rate != Fraction(1)
                    )
                    if emit_cb:
                        cb_det: dict[str, Any] = {
                            "variable": v,
                            "rate": fmt_frac(down_rate),
                            "leanRate": fmt_lean_amount(down_rate),
                        }
                        if is_po_var and po is not None:
                            cb_det["inputExpr"] = po["inputExpr"]
                            cb_det["threshold"] = po["thresholdExpr"]
                            cb_det["floored"] = po["floored"]
                            if po["baseCap"] is not None:
                                cb_det["baseCap"] = fmt_frac(po["baseCap"])
                            if po["exhaustion"] is not None:
                                cb_det["exhaustionPoint"] = fmt_frac(po["exhaustion"])
                        add_cand(
                            kind="ClawbackBound",
                            rules_involved=[rid],
                            provisions=[prov],
                            shape="single-phase-out" if is_po_var else "antitone-lipschitz",
                            statement=(
                                f"ClawbackBound ({rid} in {v}, rate {fmt_frac(down_rate)}): "
                                f"as {v} rises from x to y, {rid} falls by at most "
                                f"{fmt_frac(down_rate)} * (y - x)."
                            ),
                            details=cb_det,
                        )

    # ---- Two-component regime pair candidates ----
    for i in range(len(phase_outs)):
        for j in range(i + 1, len(phase_outs)):
            a = phase_outs[i]
            b = phase_outs[j]
            po_a, po_b = a["po"], b["po"]
            if po_a["vars"] != po_b["vars"]:
                continue

            # Order by literal threshold when both have literal thresholds
            def sort_key(item: dict[str, Any]) -> tuple[int, Fraction, Fraction]:
                p = item["po"]
                t = p["threshold"]
                ex = p["exhaustion"]
                return (0 if t is not None else 1, t if t is not None else Fraction(0), ex if ex is not None else Fraction(0))

            first, second = (a, b) if sort_key(a) <= sort_key(b) else (b, a)
            r1, po1 = first["rule"], first["po"]
            r2, po2 = second["rule"], second["po"]
            id1, id2 = r1["id"], r2["id"]
            p1, p2 = r1.get("provision", ""), r2.get("provision", "")

            # Skip mutually exclusive branches of the same subsection at the exact same literal threshold
            # (e.g., CWB-122.7-3b vs CWB-122.7-3c both in s. 122.7(3) at 42,197)
            if p1 == p2 and po1["threshold"] is not None and po1["threshold"] == po2["threshold"]:
                continue

            t1, r_1, ex1 = po1["threshold"], po1["rate"], po1["exhaustion"]
            t2, r_2, ex2 = po2["threshold"], po2["rate"], po2["exhaustion"]
            inp = po1["inputExpr"]
            rates_known = (r_1 is not None) and (r_2 is not None)

            # Case 1: first component is floored with an exact exhaustion point and t1 < t2
            if po1["floored"] and ex1 is not None and t1 is not None and t2 is not None and t1 < t2:
                if ex1 == t2:
                    if rates_known:
                        max_r = max(r_1, r_2)
                        add_cand(
                            kind="Abuts",
                            rules_involved=[id1, id2],
                            provisions=[p1, p2],
                            shape="exact-abutment",
                            statement=(
                                f"Abuts ({id1}, {id2} on {inp} at {fmt_frac(t2)}): "
                                f"{id1} exhausts its cap {fmt_frac(po1['baseCap'])} at "
                                f"{fmt_frac(t1)} + {fmt_frac(po1['baseCap'])}/{fmt_frac(r_1, True)} = "
                                f"{fmt_frac(ex1)}, matching {id2}'s phase-out threshold {fmt_frac(t2)}."
                            ),
                            details={
                                "inputExpr": inp,
                                "variables": list(po1["vars"]),
                                "abutmentPoint": fmt_frac(t2),
                                "leanPoint": fmt_lean_amount(t2),
                                "firstThreshold": fmt_frac(t1),
                                "firstCap": fmt_frac(po1["baseCap"]),
                                "firstRate": fmt_frac(r_1),
                                "secondThreshold": fmt_frac(t2),
                                "secondRate": fmt_frac(r_2),
                            },
                        )
                        add_cand(
                            kind="ClawbackBound",
                            rules_involved=[id1, id2],
                            provisions=[p1, p2],
                            shape="combined-abutting-phase-outs",
                            statement=(
                                f"ClawbackBound ({id1} + {id2} on {inp}, rate {fmt_frac(max_r)}): "
                                f"because the two phase-outs abut at {fmt_frac(t2)} without stacking, "
                                f"their combined clawback rate is bounded by max({fmt_frac(r_1)}, "
                                f"{fmt_frac(r_2)}) = {fmt_frac(max_r)}."
                            ),
                            details={
                                "inputExpr": inp,
                                "variables": list(po1["vars"]),
                                "stacks": False,
                                "abutmentPoint": fmt_frac(t2),
                                "combinedRate": fmt_frac(max_r),
                                "leanCombinedRate": fmt_lean_amount(max_r),
                            },
                        )
                elif ex1 > t2 and rates_known:
                    sum_r = r_1 + r_2
                    overlap_hi = min(ex1, ex2) if ex2 is not None else ex1
                    add_cand(
                        kind="ClawbackBound",
                        rules_involved=[id1, id2],
                        provisions=[p1, p2],
                        shape="combined-stacking-phase-outs",
                        statement=(
                            f"ClawbackBound / Stacking ({id1} + {id2} on {inp}): "
                            f"{id1} exhausts at {fmt_frac(ex1)} > {id2}'s threshold {fmt_frac(t2)}, "
                            f"so the two phase-outs overlap on [{fmt_frac(t2)}, {fmt_frac(overlap_hi)}] "
                            f"with candidate stacked rate {fmt_frac(r_1)} + {fmt_frac(r_2)} = {fmt_frac(sum_r)}."
                        ),
                        details={
                            "inputExpr": inp,
                            "variables": list(po1["vars"]),
                            "stacks": True,
                            "overlapLo": fmt_frac(t2),
                            "overlapHi": fmt_frac(overlap_hi),
                            "stackedRate": fmt_frac(sum_r),
                            "leanStackedRate": fmt_lean_amount(sum_r),
                        },
                    )
                elif ex1 < t2 and rates_known:
                    max_r = max(r_1, r_2)
                    add_cand(
                        kind="ClawbackBound",
                        rules_involved=[id1, id2],
                        provisions=[p1, p2],
                        shape="combined-separated-phase-outs",
                        statement=(
                            f"ClawbackBound ({id1} + {id2} on {inp}, rate {fmt_frac(max_r)}): "
                            f"{id1} exhausts at {fmt_frac(ex1)} before {id2}'s phase-out starts at "
                            f"{fmt_frac(t2)} (non-overlapping); combined rate bounded by {fmt_frac(max_r)}."
                        ),
                        details={
                            "inputExpr": inp,
                            "variables": list(po1["vars"]),
                            "stacks": False,
                            "gapLo": fmt_frac(ex1),
                            "gapHi": fmt_frac(t2),
                            "combinedRate": fmt_frac(max_r),
                            "leanCombinedRate": fmt_lean_amount(max_r),
                        },
                    )

                # Residual / second-only Band candidate (only when first is floored, second has positive base cap, and ex1 < ex2)
                if po2["floored"] and po2["baseCap"] is not None and po2["baseCap"] > 0 and ex2 is not None and ex1 < ex2:
                    band_lo = ex1
                    base2_vars = [v for v in po2["baseVars"] if v not in po2["vars"]]
                    assumes_cap = len(base2_vars) > 0
                    uncond_hi = po2["unconditionalExhaustion"]
                    note_parts = []
                    if assumes_cap:
                        note_parts.append(
                            f"assumes {id2}'s base reaches its cap (depends on {', '.join(base2_vars)})"
                        )
                        if uncond_hi is not None and uncond_hi > band_lo:
                            note_parts.append(
                                f"unconditional floor-base upper end is {fmt_frac(uncond_hi)}"
                            )
                    note_str = f" [{'; '.join(note_parts)}]" if note_parts else ""
                    band_det: dict[str, Any] = {
                        "inputExpr": inp,
                        "variables": list(po1["vars"]),
                        "lo": fmt_frac(band_lo),
                        "hi": fmt_frac(ex2),
                        "leanLo": fmt_lean_amount(band_lo),
                        "leanHi": fmt_lean_amount(ex2),
                        "assumesSecondBaseAtCap": assumes_cap,
                        "secondBaseVars": base2_vars,
                    }
                    if uncond_hi is not None and uncond_hi > band_lo:
                        band_det["unconditionalHi"] = fmt_frac(uncond_hi)
                        band_det["leanUnconditionalHi"] = fmt_lean_amount(uncond_hi)
                    add_cand(
                        kind="Band",
                        rules_involved=[id1, id2],
                        provisions=[p1, p2],
                        shape="component-only-band",
                        statement=(
                            f"Band ({id1} = 0, {id2} > 0 on {inp} in [{fmt_frac(band_lo)}, "
                            f"{fmt_frac(ex2)})): {id1} is exhausted at {fmt_frac(band_lo)} while "
                            f"{id2} remains positive up to {fmt_frac(ex2)}{note_str}."
                        ),
                        details=band_det,
                    )
            elif rates_known:
                # Case 2: equal thresholds, unfloored first component, variable threshold, or unbounded first base ->
                # emit conservative stacking rate r1 + r2 (never false Abuts or Band!)
                sum_r = r_1 + r_2
                if t1 is not None and t1 == t2:
                    reason = "both phase-outs share the same threshold"
                elif t1 is None or t2 is None:
                    reason = "at least one phase-out has a non-literal threshold"
                elif not po1["floored"]:
                    reason = "first phase-out is unfloored (does not stop at zero)"
                else:
                    reason = "first component has no static cap/exhaustion bound"
                add_cand(
                    kind="ClawbackBound",
                    rules_involved=[id1, id2],
                    provisions=[p1, p2],
                    shape="combined-stacking-phase-outs",
                    statement=(
                        f"ClawbackBound / Stacking ({id1} + {id2} on {inp}): {reason}, "
                        f"so both phase-outs can operate concurrently with combined rate "
                        f"{fmt_frac(r_1)} + {fmt_frac(r_2)} = {fmt_frac(sum_r)}."
                    ),
                    details={
                        "inputExpr": inp,
                        "variables": list(po1["vars"]),
                        "stacks": True,
                        "reason": reason,
                        "stackedRate": fmt_frac(sum_r),
                        "leanStackedRate": fmt_lean_amount(sum_r),
                    },
                )

            # Always emit Exclusive pair candidate (to test / prove or refute)
            add_cand(
                kind="Exclusive",
                rules_involved=[id1, id2],
                provisions=[p1, p2],
                shape="two-component-pair",
                statement=(
                    f"Exclusive ({id1}, {id2} on {inp}): test whether at most one of "
                    f"{id1} and {id2} is positive at every input (prove Exclusive or "
                    f"refute with a witness where both pay)."
                ),
                details={
                    "inputExpr": inp,
                    "variables": list(po1["vars"]),
                },
            )

    # ---- No-netting / variable-disjointness candidates ----
    if len(rule_vars) >= 2:
        n = len(rule_vars)
        visited = [False] * n
        components: list[list[int]] = []
        var_sets = [set(vs) for _, vs in rule_vars]
        for start in range(n):
            if visited[start] or not var_sets[start]:
                continue
            comp: list[int] = []
            stack = [start]
            visited[start] = True
            while stack:
                cur = stack.pop()
                comp.append(cur)
                for nxt in range(n):
                    if not visited[nxt] and (var_sets[cur] & var_sets[nxt]):
                        visited[nxt] = True
                        stack.append(nxt)
            components.append(sorted(comp))

        if len(components) == 2:
            grp1, grp2 = components[0], components[1]
            ids1 = [rule_vars[k][0]["id"] for k in grp1]
            ids2 = [rule_vars[k][0]["id"] for k in grp2]
            provs1 = sorted({rule_vars[k][0].get("provision", "") for k in grp1})
            provs2 = sorted({rule_vars[k][0].get("provision", "") for k in grp2})
            vs1 = sorted(set().union(*(var_sets[k] for k in grp1)))
            vs2 = sorted(set().union(*(var_sets[k] for k in grp2)))
            add_cand(
                kind="NoNetting",
                rules_involved=ids1 + ids2,
                provisions=provs1 + provs2,
                shape="disjoint-variable-groups",
                statement=(
                    f"NoNetting / UsesOnly: formula group {ids1} (vars {vs1}) and "
                    f"formula group {ids2} (vars {vs2}) share no variables, so neither "
                    f"group nets the other's computed amount inside these formulas."
                ),
                details={
                    "group1Rules": ids1,
                    "group1Vars": vs1,
                    "group2Rules": ids2,
                    "group2Vars": vs2,
                },
            )
        elif len(components) > 2:
            groups_info = []
            all_ids: list[str] = []
            all_provs: list[str] = []
            for grp in components:
                g_ids = [rule_vars[k][0]["id"] for k in grp]
                g_vars = sorted(set().union(*(var_sets[k] for k in grp)))
                all_ids.extend(g_ids)
                for k in grp:
                    p = rule_vars[k][0].get("provision", "")
                    if p and p not in all_provs:
                        all_provs.append(p)
                groups_info.append({"rules": g_ids, "vars": g_vars})
            add_cand(
                kind="NoNetting",
                rules_involved=all_ids,
                provisions=all_provs,
                shape="disjoint-variable-partition",
                statement=(
                    f"NoNetting / UsesOnly: the block's {len(all_ids)} variable-bearing "
                    f"formulas partition into {len(components)} pairwise variable-disjoint "
                    f"groups, so no group references another group's variables inside these formulas."
                ),
                details={"groups": groups_info},
            )

    counts_by_kind: dict[str, int] = {}
    for c in candidates:
        k = c["propertyKind"]
        counts_by_kind[k] = counts_by_kind.get(k, 0) + 1

    return {
        "tool": "tools/candidate_invariants.py",
        "machinery": "M2",
        "disclaimer": DISCLAIMER,
        "block": block_id,
        "source": source_path,
        "rulesTotal": len(rules),
        "formulaRulesTotal": len(formula_rules),
        "candidatesTotal": len(candidates),
        "countsByKind": counts_by_kind,
        "candidates": candidates,
    }


def render_markdown(report: dict[str, Any]) -> str:
    lines: list[str] = []
    lines.append(f"# Candidate Invariants — `{report['block']}` (Machinery M2)\n")
    lines.append(f"> **{report['disclaimer']}**\n")
    lines.append(f"- **Source:** `{report['source']}`")
    lines.append(f"- **Formula rules scanned:** {report['formulaRulesTotal']} of {report['rulesTotal']} rules")
    lines.append(f"- **Candidates emitted:** {report['candidatesTotal']}")
    if report["countsByKind"]:
        summary = ", ".join(f"`{k}`: {v}" for k, v in sorted(report["countsByKind"].items()))
        lines.append(f"- **By property kind:** {summary}")
    lines.append("")

    by_kind: dict[str, list[dict[str, Any]]] = {}
    for c in report["candidates"]:
        by_kind.setdefault(c["propertyKind"], []).append(c)

    order = ["Floor", "UpperBound", "Monotone", "Antitone", "ClawbackBound", "Abuts", "Band", "Exclusive", "NoNetting"]
    seen_kinds = set()
    for k in order + sorted(by_kind.keys()):
        if k in seen_kinds or k not in by_kind:
            continue
        seen_kinds.add(k)
        items = by_kind[k]
        noun = "candidate" if len(items) == 1 else "candidates"
        lines.append(f"## `{k}` ({len(items)} {noun})\n")
        for c in items:
            rlist = ", ".join(f"`{x}`" for x in c["rules"])
            lines.append(f"- **{c['id']}** ({rlist}, `{c['shape']}`): {c['statement']}")
        lines.append("")

    return "\n".join(lines)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(
        description="Machinery M2: generate candidate invariant lists from a block's typed Expr formulas."
    )
    ap.add_argument("--rules", required=True, help="Path to results/<block>-rules.json")
    ap.add_argument("--out", help="Write JSON candidate report to this path (default: stdout unless --md only)")
    ap.add_argument("--md", help="Write Markdown candidate report to this path")
    args = ap.parse_args(argv)

    rules_path = Path(args.rules)
    data = json.loads(rules_path.read_text(encoding="utf-8"))
    report = generate_candidates(data, source_path=str(rules_path))

    if args.out:
        out_path = Path(args.out)
        out_path.parent.mkdir(parents=True, exist_ok=True)
        out_path.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    if args.md:
        md_path = Path(args.md)
        md_path.parent.mkdir(parents=True, exist_ok=True)
        md_path.write_text(render_markdown(report), encoding="utf-8")

    if not args.out and not args.md:
        print(json.dumps(report, indent=2, ensure_ascii=False))

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
