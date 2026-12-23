#!/usr/bin/env python3
"""Rules layer: Canada Pension Plan (C-8), block cpp-admin-review:
Part III, ss. 113.1 to 118: triennial financial review, provincial
consent and rate-change regulations, insufficient-rate fallback
formulas (ss. 113.1(11.05)-(11.15)), major-amendment coming-into-force
and two-thirds provincial consent formula (s. 114), Chief Actuary
triennial and Bill reports (s. 115), joint annual report (s. 117), and
federal government employer contributions (s. 118).

Block id: cpp-admin-review. Claim issue #1184 (Ref #1082; final slice
of the 3-way split of cpp-admin-appeals after cpp-admin-core and
cpp-admin-finance). Statement hash: stmt-5df0c641.
Depends on cpp-admin-core (done; s. 91 definitions reused by reference)
and sibling cpp-admin-finance (PR #1181).

Counting unit: one rule per operative subsection, splitting multi-year
phased formula paragraphs (ss. 113.1(11.09)(a)-(c) and 113.1(11.11)(a)-(c))
into one typed formula rule per year branch. Repealed provisions carry no
rule: ss. 113.1(11)-(11.04), 115(1.1)(c.1), 115(4)-(7), and 116.

Source: C-8.xml (EN and FR), pinned laws-lois-xml snapshot in src-data
(lims:pit-date 2024-12-17, lims:current-date 2026-10-19).

Golden expectations, fixed from the statute before the draft:
1. The block carries exactly 58 rules across the 5 live sections
   (113.1, 114, 115, 117, 118) and no rule for any repealed provision
   (113.1(11)-(11.04), 115(4)-(7), 116).
2. The insufficient-rate fallback formulas (ss. 113.1(11.07)-(11.11))
   carry 9 typed Expr formulas with exact rational constants (4.95%,
   1/6, 1/3, 1/2).
3. Section 113.1(8.1), 113.1(11.145), 113.1(15), and 114(4) each
   encode the 2/3 provinces and 2/3 population consent amounts.
4. Section 115(1.1) encodes the 30-year revenue/expenditure horizon
   and 75-year actuarial horizon; s. 115(8) encodes the 5-sitting-day
   tabling deadline; s. 117(2) encodes the 15-sitting-day tabling
   deadline.

Design Plan v2: 9 typed Expr formulas in ss. 113.1(11.07)-(11.11) with
full-range constructive Lean 4 kernel proofs in
CaLaw/Rules/CppAdminReviewProperties.lean. All conditions remain prose
debt (stage prose-encoded).

Run: python3 tools/rules_cpp-admin-review.py
Then: lake build CaLaw.Rules.CppAdminReview CaLaw.Rules.CppAdminReviewProperties

Drafter: Google Gemini (google/gemini-4-neon)
Reader: Google Gemini (google/gemini-4-neon, blind bilingual second-reading subagent)
"""

import json
import os
import re
import sys
import xml.etree.ElementTree as ET
from collections import Counter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_PATH = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts", "C-8.xml")
CHAPTER = "C-8"
BLOCK = "cpp-admin-review"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CppAdminReview.lean")
NAMESPACE = "CaLaw.Rules.CppAdminReview"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

VARS = {"rateA", "rateC", "rateD"}

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def lit(x):
    return {"lit": x}


def var(x):
    return {"var": x}


def add(a, b):
    return {"add": [a, b]}


def sub(a, b):
    return {"sub": [a, b]}


def rate(r, e):
    return {"rate": [r, e]}


def norm_text(s):
    s = re.sub(
        r"\s+", " ",
        s.replace("\u2019", "'").replace("\u2018", "'")
        .replace("\u201c", '"').replace("\u201d", '"')
        .replace("\u00a0", " "),
    ).strip()
    return re.sub(r"\s+([.,;:])", r"\1", s)


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def lean_name(rid):
    return "r_" + re.sub(r"[^A-Za-z0-9_]", "_", rid)


def load_xml_sections():
    tree = ET.parse(XML_PATH)
    root = tree.getroot()
    out = {}
    for sec in root.findall("Body/Section"):
        lbl = sec.findtext("Label")
        if lbl:
            out[lbl.strip()] = norm_text(" ".join(sec.itertext()))
    return out


def load_section_labels():
    if os.path.exists(CACHE):
        cache = json.load(open(CACHE, encoding="utf-8"))
        cpp_entry = next((a for a in cache.get("en-acts", [])
                          if a.get("chapter") == CHAPTER), None)
        if cpp_entry is not None:
            return [s["label"] for s in cpp_entry["sections"]
                    if s.get("ctx") == "body"]
    tree = ET.parse(XML_PATH)
    root = tree.getroot()
    body = root.find("Body")
    return [sec.findtext("Label").strip() for sec in body.iter("Section") if sec.findtext("Label")]


def R(rid, prov, sec, kind, actor, stmt, quote, conds=None, overrides=None, formula=None, amounts=None, def_links=None):
    return {
        "id": rid,
        "provision": prov,
        "section": sec,
        "kind": kind,
        "actor": actor,
        "statement": stmt,
        "conditions": conds or [],
        "overrides": overrides or [],
        "quote": quote,
        "formula": formula,
        "amounts": amounts or [],
        "defLinks": def_links or [],
    }


def O(kind, target, words, note=""):
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }


TWO_THIRDS_AMOUNTS = [
    ("minimum share of included provinces, fraction", 2, 3),
    ("minimum share of included provinces population, fraction", 2, 3),
]

DATA = [
    # --- s. 113.1: Triennial review, rate regulations, insufficient-rate fallback ---
    R(
        "CPP-113.1-1", "113.1(1)", "113.1", "duty",
        "the Minister of Finance and ministers of the Crown from the included provinces",
        "Once every three years after 1997, the Minister of Finance and ministers of the Crown from the included provinces shall review the financial state of the Canada Pension Plan and may make recommendations as to whether benefits, contribution rates, first additional contribution rates, or second additional contribution rates should be changed.",
        "Once every three years after 1997, the Minister of Finance and ministers of the Crown from the included provinces shall review the financial state of the Canada Pension Plan and may make recommendations",
        amounts=[("review interval, years", 3, 1)],
        def_links=["CPP-113.1-16"],
    ),
    R(
        "CPP-113.1-2", "113.1(2)", "113.1", "duty",
        "the Minister of Finance and ministers of the Crown from the included provinces",
        "When the Chief Actuary specifies adjustment factors in a report under s. 115(1.11), the Minister of Finance and provincial ministers from the included provinces shall also review the adjustment factors fixed under s. 46(7) and may recommend changes.",
        "When the Chief Actuary of the Office of the Superintendent of Financial Institutions specifies adjustment factors in his or her report according to subsection 115(1.11), the Minister of Finance and ministers of the Crown from the included provinces shall, as part of their review, also review the adjustment factors fixed under subsection 46(7)",
        conds=["The Chief Actuary specifies adjustment factors in a report under subsection 115(1.11)"],
        def_links=["CPP-113.1-16"],
    ),
    R(
        "CPP-113.1-3", "113.1(3)", "113.1", "duty",
        "the Minister of Finance and ministers of the Crown from the included provinces",
        "If possible, the triennial review must be completed in time for the Minister of Finance to make recommendations to the Governor in Council before the end of the second year of the three-year period.",
        "If possible, the review in each three year period must be completed in time to permit the Minister of Finance to make recommendations to the Governor in Council before the end of the second year of the three year period.",
        amounts=[("review period, years", 3, 1), ("target completion year within period, year", 2, 1)],
    ),
    R(
        "CPP-113.1-4", "113.1(4)", "113.1", "duty",
        "the Minister of Finance and ministers of the Crown from the included provinces",
        "In conducting a s. 113.1 review and making recommendations, ministers shall consider: (a) the most recent Chief Actuary s. 115 report and changes from earlier reports; (b) recent estimates of Account balances, revenues, payments, asset-to-expenditure ratios, and demographic/economic changes; (c) the base CPP steady-state financing objective (lowest constant rate from 2003 maintaining generally constant asset-to-expenditure ratio); (d) the additional CPP full-funding objective (lowest constant rates from 2024); and (e) full funding of any new or increased benefits via permanent plus temporary rate increases.",
        "In conducting any review required by this section and in making any recommendations, ministers shall consider",
    ),
    R(
        "CPP-113.1-5", "113.1(5)", "113.1", "power", "the Minister of Finance",
        "On completion of a s. 113.1(1) review, the Minister of Finance may recommend regulations under s. 113.1(6) to amend Schedule 1 or 2; if the recommendation is that no changes be made, the Minister of Finance shall publish those recommendations in the Canada Gazette.",
        "On the completion of a review required by subsection (1), the Minister of Finance may recommend to the Governor in Council that the Governor in Council make regulations under subsection (6) to amend Schedule 1 or 2 to give effect to any recommendations made under subsection (1).",
    ),
    R(
        "CPP-113.1-6", "113.1(6)", "113.1", "power", "the Governor in Council",
        "Subject to ss. 113.1(7) and (8), the Governor in Council may, on the Minister of Finance's recommendation under s. 113.1(5), by regulation amend Schedule 1 or 2 to change contribution rates, first additional contribution rates, or second additional contribution rates for any or all years following the review.",
        "Subject to subsections (7) and (8), the Governor in Council may, on the recommendation of the Minister of Finance made under subsection (5), by regulation amend Schedule 1 or 2 to change the contribution rates, first additional contribution rates or second additional contribution rates for any or all of the years following the review.",
        conds=["The Minister of Finance makes a recommendation under subsection 113.1(5)"],
        overrides=[
            O("subjectTo", "113.1(7)", "Subject to subsections (7) and (8)"),
            O("subjectTo", "113.1(8)", "Subject to subsections (7) and (8)"),
        ],
    ),
    R(
        "CPP-113.1-7", "113.1(7)", "113.1", "prohibition", "the Governor in Council",
        "Rate changes under s. 113.1(6) must satisfy: (a) identical rates for employees and employers; (b) self-employed rate equal to sum of employee and employer rates; (c) annual increase for employees and employers capped at 0.1 percentage points; and (d) annual increase for self-employed persons capped at 0.2 percentage points.",
        "The following shall apply with respect to any changes to and setting of the rates under subsection (6):",
        amounts=[
            ("max annual employee/employer rate increase, percentage points", 1, 10),
            ("max annual self-employed rate increase, percentage points", 2, 10),
        ],
    ),
    R(
        "CPP-113.1-8", "113.1(8)", "113.1", "applicationGate", "the Governor in Council",
        "Where a s. 113.1(1) review takes place and a s. 113.1(6) regulation is made before October 1 of the third year of the three-year period, the regulation shall, by order of the Governor in Council, come into force (or is deemed to have come into force) on January 1 of the year after that period.",
        "Where a review takes place in a three year period as required by subsection (1) and the Governor in Council before October 1 of the third year of that period makes a regulation under subsection (6), the regulation shall, by order made by the Governor in Council, come into force, or is deemed to have come into force, on January 1 of the year after that period.",
        conds=[
            "A review takes place in a three-year period under subsection 113.1(1)",
            "The Governor in Council makes a regulation under subsection 113.1(6) before October 1 of the third year of that period",
        ],
        overrides=[
            O("deeming", "regulation under 113.1(6)", "is deemed to have come into force, on January 1 of the year after that period", "Deems the s. 113.1(6) regulation to come into force on January 1 of the year after the review period."),
        ],
        amounts=[("review period, years", 3, 1)],
    ),
    R(
        "CPP-113.1-8.1", "113.1(8.1)", "113.1", "prohibition", "the Governor in Council",
        "An order under s. 113.1(8) may not be made unless the lieutenant governor in council of each of at least two-thirds of the included provinces, having in total at least two-thirds of the population of all included provinces, has signified consent before October 1.",
        "An order made under subsection (8) may not be made unless the lieutenant governor in council of each of at least two thirds of the included provinces, having in total not less than two thirds of the population of all of the included provinces, has, before the October 1 date referred to in that subsection, signified the consent of that province to the coming into force of the regulation.",
        amounts=TWO_THIRDS_AMOUNTS,
        def_links=["CPP-113.1-16"],
    ),
    R(
        "CPP-113.1-9", "113.1(9)", "113.1", "exemption", "the Act",
        "A regulation made under s. 113.1(6) is exempt from sections 3, 5, and 11 of the Statutory Instruments Act.",
        "A regulation made pursuant to subsection (6) is exempt from the application of sections 3, 5 and 11 of the Statutory Instruments Act.",
        overrides=[
            O("exception", "Statutory Instruments Act ss. 3, 5 and 11", "is exempt from the application of sections 3, 5 and 11 of the Statutory Instruments Act"),
        ],
    ),
    R(
        "CPP-113.1-10", "113.1(10)", "113.1", "duty", "the Minister of Finance",
        "Forthwith on the coming into force of a regulation under s. 113.1(6), the Minister of Finance shall cause a copy to be published in the Canada Gazette.",
        "Forthwith on the coming into force of any regulation made pursuant to subsection (6), the Minister of Finance shall cause a copy thereof to be published in the Canada Gazette.",
    ),
    R(
        "CPP-113.1-11.05", "113.1(11.05)", "113.1", "applicationGate", "the Act",
        "Subject to ss. 113.1(11.12) and (11.13), if at October 1 before a three-year review period the scheduled self-employed rate minus the s. 115(1.1)(c)(ii) rate is less than the s. 115(1.1)(c)(i) rate: (a) base CPP benefit indexation ratios in ss. 45(2)(b), 56(2)(c), 58(1.1), and 59(c)(ii) are frozen at 1 during the three-year period; and (b) Schedule 1 is deemed amended on October 2 to set employee/employer rates under ss. 113.1(11.07)-(11.11) and self-employed rates at twice the employer rate.",
        "Subject to subsections (11.12) and (11.13), if, at October 1 of the year before a three-year period for which a review is required by subsection (1), the contribution rate for self-employed persons for the years in that three-year period less the contribution rate most recently calculated under subparagraph 115(1.1)(c)(ii) is less than the contribution rate most recently calculated under subparagraph 115(1.1)(c)(i) for self-employed persons for those years,",
        conds=[
            "At October 1 of the year before a three-year review period, the scheduled self-employed rate less the s. 115(1.1)(c)(ii) rate is less than the s. 115(1.1)(c)(i) rate",
        ],
        overrides=[
            O("subjectTo", "113.1(11.12)", "Subject to subsections (11.12) and (11.13)"),
            O("subjectTo", "113.1(11.13)", "Subject to subsections (11.12) and (11.13)"),
            O("deeming", "Schedule 1", "Schedule 1 is deemed to have been amended as of the next day after that October 1"),
        ],
        amounts=[("frozen indexation ratio, ratio", 1, 1), ("self-employed multiplier, times", 2, 1)],
    ),
    R(
        "CPP-113.1-11.06", "113.1(11.06)", "113.1", "definition", "the Act",
        "Defines variables A, B, C, and D for ss. 113.1(11.07) to (11.11): A = 1/2 of s. 115(1.1)(c)(i) self-employed rate; B = employee/employer rate at October 1 of year 3 of last period where rates were set by Act or s. 113.1(6) regulation; C = 1/2 of s. 115(1.1)(c)(ii) self-employed rate; D = B - C.",
        "In the calculations under subsections (11.07) to (11.11), A is one half of the contribution rate most recently calculated under subparagraph 115(1.1)(c)(i)",
        amounts=[("half share for A and C, fraction", 1, 2)],
    ),
    R(
        "CPP-113.1-11.07", "113.1(11.07)", "113.1", "definition", "the Act",
        "Insufficient-rate 1st case: if neither A nor D exceeds 4.95% and A > D, the employee/employer contribution rate for each year after October 1 is A + C.",
        "If neither A nor D is greater than 4.95% and A is greater than D, the contribution rate for employees and employers for each year after the October 1 date referred to in subsection (11.05) is A plus C.",
        conds=["Neither A nor D is greater than 4.95%", "A is greater than D"],
        formula=add(var("rateA"), var("rateC")),
        amounts=[("base rate threshold, %", 495, 10000)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.08", "113.1(11.08)", "113.1", "definition", "the Act",
        "Insufficient-rate 2nd case: if A > 4.95%, D <= 4.95%, and 1/2(A - D) <= 0.1%, the employee/employer rate for each year after October 1 is 4.95% + 1/2(A - 4.95%) + C.",
        "If A is greater than 4.95%, D is less than or equal to 4.95% and the percentage determined by the formula 1/2(A - D) is less than or equal to 0.1%, then the contribution rate for employees and employers for each year after the October 1 date referred to in subsection (11.05) is the rate determined by the formula 4.95% + 1/2(A - 4.95%) + C",
        conds=["A is greater than 4.95%", "D is less than or equal to 4.95%", "1/2(A - D) is less than or equal to 0.1%"],
        formula=add(add(lit("495/10000"), rate("1/2", sub(var("rateA"), lit("495/10000")))), var("rateC")),
        amounts=[
            ("base rate threshold, %", 495, 10000),
            ("half-gap step limit, %", 1, 1000),
            ("phase-in fraction, fraction", 1, 2),
        ],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.09-A", "113.1(11.09)(a)", "113.1", "definition", "the Act",
        "Insufficient-rate 3rd case (year 1): if A > 4.95%, D <= 4.95%, and 1/2(A - D) > 0.1%, the employee/employer rate for the first year after October 1 is 4.95% + 1/6(A - 4.95%) + C.",
        "If A is greater than 4.95%, D is less than or equal to 4.95% and the percentage determined by the formula 1/2(A - D) is greater than 0.1%, then the contribution rate for employees and employers is (a) for the first year after the October 1 date referred to in subsection (11.05), the rate determined by the formula 4.95% + 1/6(A - 4.95%) + C",
        conds=["A is greater than 4.95%", "D is less than or equal to 4.95%", "1/2(A - D) is greater than 0.1%", "First year after the October 1 date"],
        formula=add(add(lit("495/10000"), rate("1/6", sub(var("rateA"), lit("495/10000")))), var("rateC")),
        amounts=[("base rate threshold, %", 495, 10000), ("half-gap step threshold, %", 1, 1000), ("year 1 phase-in fraction, fraction", 1, 6)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.09-B", "113.1(11.09)(b)", "113.1", "definition", "the Act",
        "Insufficient-rate 3rd case (year 2): if A > 4.95%, D <= 4.95%, and 1/2(A - D) > 0.1%, the employee/employer rate for the second year after October 1 is 4.95% + 1/3(A - 4.95%) + C.",
        "(b) for the next year, the rate determined by the formula 4.95% + 1/3(A - 4.95%) + C",
        conds=["A is greater than 4.95%", "D is less than or equal to 4.95%", "1/2(A - D) is greater than 0.1%", "Second year after the October 1 date"],
        formula=add(add(lit("495/10000"), rate("1/3", sub(var("rateA"), lit("495/10000")))), var("rateC")),
        amounts=[("base rate threshold, %", 495, 10000), ("half-gap step threshold, %", 1, 1000), ("year 2 phase-in fraction, fraction", 1, 3)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.09-C", "113.1(11.09)(c)", "113.1", "definition", "the Act",
        "Insufficient-rate 3rd case (subsequent years): if A > 4.95%, D <= 4.95%, and 1/2(A - D) > 0.1%, the employee/employer rate for each subsequent year is 4.95% + 1/2(A - 4.95%) + C.",
        "(c) for each subsequent year, the rate determined by the formula 4.95% + 1/2(A - 4.95%) + C",
        conds=["A is greater than 4.95%", "D is less than or equal to 4.95%", "1/2(A - D) is greater than 0.1%", "Third or subsequent year after the October 1 date"],
        formula=add(add(lit("495/10000"), rate("1/2", sub(var("rateA"), lit("495/10000")))), var("rateC")),
        amounts=[("base rate threshold, %", 495, 10000), ("half-gap step threshold, %", 1, 1000), ("subsequent year phase-in fraction, fraction", 1, 2)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.1", "113.1(11.1)", "113.1", "definition", "the Act",
        "Insufficient-rate 4th case: if ss. 113.1(11.07)-(11.09) do not apply and 1/2(A - D) <= 0.1%, the employee/employer rate for each year after October 1 is D + 1/2(A - D) + C.",
        "If subsections (11.07) to (11.09) do not apply and the percentage determined by the formula 1/2(A - D) is less than or equal to 0.1%, then the contribution rate for employees and employers for each year after the October 1 date referred to in subsection (11.05) is the rate determined by the formula D + 1/2(A - D) + C",
        conds=["Subsections 113.1(11.07) to (11.09) do not apply", "1/2(A - D) is less than or equal to 0.1%"],
        formula=add(add(var("rateD"), rate("1/2", sub(var("rateA"), var("rateD")))), var("rateC")),
        amounts=[("half-gap step limit, %", 1, 1000), ("phase-in fraction, fraction", 1, 2)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.11-A", "113.1(11.11)(a)", "113.1", "definition", "the Act",
        "Insufficient-rate 5th case (year 1): if ss. 113.1(11.07)-(11.1) do not apply, the employee/employer rate for the first year after October 1 is D + 1/6(A - D) + C.",
        "If subsections (11.07) to (11.1) do not apply, then the contribution rate for employees and employers is (a) for the first year after the October 1 date referred to in subsection (11.05), the rate determined by the formula D + 1/6(A - D) + C",
        conds=["Subsections 113.1(11.07) to (11.1) do not apply", "First year after the October 1 date"],
        formula=add(add(var("rateD"), rate("1/6", sub(var("rateA"), var("rateD")))), var("rateC")),
        amounts=[("year 1 phase-in fraction, fraction", 1, 6)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.11-B", "113.1(11.11)(b)", "113.1", "definition", "the Act",
        "Insufficient-rate 5th case (year 2): if ss. 113.1(11.07)-(11.1) do not apply, the employee/employer rate for the second year after October 1 is D + 1/3(A - D) + C.",
        "(b) for the next year, the rate determined by the formula D + 1/3(A - D) + C",
        conds=["Subsections 113.1(11.07) to (11.1) do not apply", "Second year after the October 1 date"],
        formula=add(add(var("rateD"), rate("1/3", sub(var("rateA"), var("rateD")))), var("rateC")),
        amounts=[("year 2 phase-in fraction, fraction", 1, 3)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.11-C", "113.1(11.11)(c)", "113.1", "definition", "the Act",
        "Insufficient-rate 5th case (subsequent years): if ss. 113.1(11.07)-(11.1) do not apply, the employee/employer rate for each subsequent year is D + 1/2(A - D) + C.",
        "(c) for each subsequent year, the rate determined by the formula D + 1/2(A - D) + C",
        conds=["Subsections 113.1(11.07) to (11.1) do not apply", "Third or subsequent year after the October 1 date"],
        formula=add(add(var("rateD"), rate("1/2", sub(var("rateA"), var("rateD")))), var("rateC")),
        amounts=[("subsequent year phase-in fraction, fraction", 1, 2)],
        def_links=["CPP-113.1-11.06"],
    ),
    R(
        "CPP-113.1-11.12", "113.1(11.12)", "113.1", "exemption", "the Act",
        "The benefit indexation freeze in s. 113.1(11.05)(a) does not apply if s. 113.1(11.07) applies.",
        "Paragraph (11.05)(a) does not apply if subsection (11.07) applies.",
        conds=["Subsection 113.1(11.07) applies"],
        overrides=[O("exception", "113.1(11.05)", "Paragraph (11.05)(a) does not apply if subsection (11.07) applies.")],
    ),
    R(
        "CPP-113.1-11.13", "113.1(11.13)", "113.1", "exemption", "the Act",
        "Section 113.1(11.05) does not apply where (a) a recommendation to increase rates was implemented before October 1 by Act of Parliament or s. 113.1(6) regulation, or (b) a recommendation not to increase rates was published by the Minister of Finance in the Canada Gazette before October 1.",
        "Subsection (11.05) does not apply where",
        overrides=[O("exception", "113.1(11.05)", "Subsection (11.05) does not apply where")],
    ),
    R(
        "CPP-113.1-11.14", "113.1(11.14)", "113.1", "definition", "the Act",
        "Any contribution rate determined under ss. 113.1(11.07) to (11.11) that is not a multiple of 0.005% is rounded to the nearest multiple of 0.005%.",
        "If a contribution rate determined under any of subsections (11.07) to (11.11) is not a multiple of 0.005%, the contribution rate is to be rounded to the nearest multiple of 0.005%.",
        amounts=[("rounding increment, %", 5, 100000)],
    ),
    R(
        "CPP-113.1-11.141", "113.1(11.141)", "113.1", "applicationGate", "the Act",
        "Subject to s. 113.1(11.143), if at October 1 before a three-year review period any of the prescribed-range divergence conditions in paragraphs (a) to (d) is met for first or second additional contribution rates, Schedule 2 is deemed amended on October 2 in accordance with regulations.",
        "Subject to subsection (11.143), if, at October 1 of the year before a three-year period for which a review is required by subsection (1), any of the following conditions is met, Schedule 2 is deemed to have been amended as of the next day after that October 1 to change the first additional contribution rates or second additional contribution rates for each year after that October 1, if required, in accordance with the calculations set out in the regulations:",
        conds=["Any of the prescribed-range conditions in paragraphs 113.1(11.141)(a) to (d) is met at October 1 before a three-year review period"],
        overrides=[
            O("subjectTo", "113.1(11.143)", "Subject to subsection (11.143)"),
            O("deeming", "Schedule 2", "Schedule 2 is deemed to have been amended as of the next day after that October 1"),
        ],
    ),
    R(
        "CPP-113.1-11.142", "113.1(11.142)", "113.1", "applicationGate", "the Act",
        "Subject to s. 113.1(11.143), if any of the conditions in ss. 113.1(11.141)(a) to (d) is met at October 1 before a three-year review period, the additional CPP portions of benefits for each year after October 1 shall be determined in accordance with regulations.",
        "Subject to subsection (11.143), if, at October 1 of the year before a three-year period for which a review is required by subsection (1), any of the conditions set out in paragraphs (11.141)(a) to (d) is met, the portions of benefits under this Act in respect of the additional Canada Pension Plan, for each year after that October 1, shall be determined in accordance with the regulations.",
        conds=["Any of the conditions in paragraphs 113.1(11.141)(a) to (d) is met at October 1 before a three-year review period"],
        overrides=[O("subjectTo", "113.1(11.143)", "Subject to subsection (11.143)")],
    ),
    R(
        "CPP-113.1-11.143", "113.1(11.143)", "113.1", "exemption", "the Act",
        "Subsections 113.1(11.141) and (11.142) do not apply if (a) a recommendation to change additional contribution rates was implemented before October 1 by Act or s. 113.1(6) regulation, or (b) a recommendation not to change them was published in the Canada Gazette before October 1.",
        "Subsections (11.141) and (11.142) do not apply if",
        overrides=[
            O("exception", "113.1(11.141)", "Subsections (11.141) and (11.142) do not apply if"),
            O("exception", "113.1(11.142)", "Subsections (11.141) and (11.142) do not apply if"),
        ],
    ),
    R(
        "CPP-113.1-11.144", "113.1(11.144)", "113.1", "power", "the Governor in Council",
        "On the Minister of Finance's recommendation, the Governor in Council may make regulations respecting (a) calculation of deemed rate changes under s. 113.1(11.141), (b) determination of ranges in ss. 113.1(11.141)(a)-(d), and (c) determination of benefit portions under s. 113.1(11.142).",
        "The Governor in Council may, on the recommendation of the Minister of Finance, make regulations respecting",
        conds=["The Minister of Finance makes a recommendation"],
    ),
    R(
        "CPP-113.1-11.145", "113.1(11.145)", "113.1", "prohibition", "the Governor in Council",
        "Regulations under s. 113.1(11.144) may only be made with the consent of at least two-thirds of the included provinces having at least two-thirds of the population of all included provinces.",
        "Regulations under subsection (11.144) may only be made if the lieutenant governor in council of each of at least two thirds of the included provinces, having in total not less than two thirds of the population of all of the included provinces, has signified the consent of that province.",
        amounts=TWO_THIRDS_AMOUNTS,
        def_links=["CPP-113.1-16"],
    ),
    R(
        "CPP-113.1-11.146", "113.1(11.146)", "113.1", "duty",
        "the Minister of Finance and ministers of the Crown from the included provinces",
        "In the first s. 113.1(1) review after 2027 and every third review thereafter, the Minister of Finance and provincial ministers from the included provinces shall review regulations under s. 113.1(11.144) and ss. 115(1.1)(d)-(e) and may recommend amendments.",
        "In the first review required by subsection (1) after 2027 and every third review that follows, the Minister of Finance and ministers of the Crown from the included provinces shall, as part of the review, also review the regulations made under subsection 113.1(11.144) and the regulations made for the purposes of paragraphs 115(1.1)(d) and (e)",
        amounts=[("review cadence, reviews", 3, 1)],
        def_links=["CPP-113.1-16"],
    ),
    R(
        "CPP-113.1-11.15", "113.1(11.15)", "113.1", "duty", "the Minister of Finance",
        "The Minister of Finance shall publish in the Canada Gazette any amendment to Schedule 1 or 2 deemed to have been made under s. 113.1.",
        "The Minister of Finance shall publish in the Canada Gazette any amendment to Schedule 1 or 2 deemed to have been made under this section.",
    ),
    R(
        "CPP-113.1-12", "113.1(12)", "113.1", "exemption", "the Act",
        "For greater certainty, s. 114(2) (delayed coming into force of major amendments) does not apply to any amendment to Schedule 1 or 2 made under s. 113.1(6), (11.05) to (11.11), or (11.141).",
        "For greater certainty, subsection 114(2) does not apply to any amendment to Schedule 1 or 2 made under subsection (6), (11.05) to (11.11) or (11.141).",
        overrides=[
            O("forGreaterCertainty", "114(2)", "For greater certainty, subsection 114(2) does not apply to any amendment to Schedule 1 or 2"),
        ],
    ),
    R(
        "CPP-113.1-13", "113.1(13)", "113.1", "power", "the Minister of Finance",
        "On completion of a s. 113.1(2) adjustment-factor review, the Minister of Finance may recommend amending the s. 46(7) regulations; if no changes are recommended, the Minister of Finance shall publish those recommendations in the Canada Gazette.",
        "On the completion of a review required by subsection (2), the Minister of Finance may recommend to the Governor in Council that the Governor in Council amend the regulations made under subsection 46(7) to give effect to any recommendations made under subsection (2).",
    ),
    R(
        "CPP-113.1-14", "113.1(14)", "113.1", "power", "the Governor in Council",
        "On the Minister of Finance's recommendation under s. 113.1(13), the Governor in Council may amend the s. 46(7) regulations to change adjustment factors or calculation methods.",
        "The Governor in Council may, on the recommendation of the Minister of Finance made under subsection (13), amend the regulations to change one or more adjustment factors or the methods of calculating them.",
        conds=["The Minister of Finance makes a recommendation under subsection 113.1(13)"],
    ),
    R(
        "CPP-113.1-15", "113.1(15)", "113.1", "prohibition", "the Governor in Council",
        "The s. 46(7) regulations may only be amended under s. 113.1(14) with the consent of at least two-thirds of the included provinces having at least two-thirds of the population of all included provinces.",
        "The regulations may only be amended if the lieutenant governor in council of each of at least two thirds of the included provinces, having in total not less than two thirds of the population of all of the included provinces, has signified the consent of that province to the amendment.",
        amounts=TWO_THIRDS_AMOUNTS,
        def_links=["CPP-113.1-16"],
    ),
    R(
        "CPP-113.1-16", "113.1(16)", "113.1", "definition", "the Act",
        "In s. 113.1, 'included province' has the same meaning as in s. 114(1).",
        "In this section, included province has the same meaning as in subsection 114(1).",
        def_links=["CPP-114-1"],
    ),

    # --- s. 114: Amendments and provincial consent ---
    R(
        "CPP-114-1", "114(1)", "114", "definition", "the Act",
        "Defines 'included province' in s. 114 as a province other than Yukon, the Northwest Territories, or Nunavut, excluding a province providing a comprehensive pension plan unless a s. 4(3) agreement is in force with that province.",
        "In this section, included province means a province other than Yukon, the Northwest Territories or Nunavut, except a province providing a comprehensive pension plan unless at the time in respect of which the description is relevant there is in force an agreement entered into under subsection 4(3) with the government of that province.",
    ),
    R(
        "CPP-114-2", "114(2)", "114", "applicationGate", "the Act",
        "Any Act of Parliament altering the general level of CPP benefits or any contribution rate is deemed to come into force only by Governor in Council order on a day no earlier than January 1 of the third year following the year notice of intention was laid before Parliament.",
        "If any enactment of Parliament contains any provision that alters, or the effect of which is to alter, either directly or indirectly and either immediately or in the future, the general level of benefits provided by this Act or the contribution rate, first additional contribution rate or second additional contribution rate for employees, employers or self-employed persons for any year, it shall be deemed to be a term of that enactment, whether or not it is expressly stated in the enactment, that the provision shall come into force only on a day to be fixed by order of the Governor in Council, which day shall not in any case be earlier than the first day of the third year following the year in which any notice of intention to introduce a measure containing a provision to that effect was laid before Parliament.",
        overrides=[
            O("deeming", "major CPP amending enactment", "it shall be deemed to be a term of that enactment, whether or not it is expressly stated in the enactment"),
        ],
        amounts=[("minimum delay after notice year, years", 3, 1)],
    ),
    R(
        "CPP-114-3", "114(3)", "114", "duty", "the Minister",
        "A s. 114(2) notice of intention must sufficiently indicate the nature of the provision, and on its being laid before Parliament, the Minister shall forthwith send a copy to the lieutenant governor in council of each included province.",
        "A notice of intention described in subsection (2) shall be in such form as is sufficient to indicate the nature of the provision contained or proposed to be contained in the measure referred to in subsection (2) to the effect described in that subsection, and on any such notice being laid before Parliament the Minister shall forthwith cause a copy thereof to be sent to the lieutenant governor in council of each included province.",
        def_links=["CPP-114-1"],
    ),
    R(
        "CPP-114-4", "114(4)", "114", "applicationGate", "the Governor in Council",
        "Any Act of Parliament altering (a) general benefit levels, (b) classes of benefits, (c) contribution rates, (d) contribution/benefit formulae, (e) management/operation of either CPP Account, or (f) the CPPIB Act is deemed to come into force only by Governor in Council order, which may not be made and has no effect without consent of at least two-thirds of included provinces having at least two-thirds of their combined population.",
        "Where any enactment of Parliament contains any provision that alters, or the effect of which is to alter, either directly or indirectly and either immediately or in the future,",
        overrides=[
            O("deeming", "substantive CPP amending enactment", "it shall be deemed to be a term of that enactment, whether or not it is expressly stated in the enactment"),
        ],
        amounts=TWO_THIRDS_AMOUNTS,
        def_links=["CPP-114-1", "CPP-114-5"],
    ),
    R(
        "CPP-114-4.1", "114(4.1)", "114", "exemption", "the Act",
        "Subsections 114(2) and (4) do not apply to changes under ss. 113.1(11.05)-(11.11), (11.141), or (11.142) to benefits or contribution rates.",
        "Subsections (2) and (4) do not apply in respect of changes under any of subsections 113.1(11.05) to (11.11), (11.141) or (11.142) to benefits, contribution rates, first additional contribution rates or second additional contribution rates.",
        overrides=[
            O("exception", "114(2)", "Subsections (2) and (4) do not apply in respect of changes"),
            O("exception", "114(4)", "Subsections (2) and (4) do not apply in respect of changes"),
        ],
    ),
    R(
        "CPP-114-5", "114(5)", "114", "definition", "the Act",
        "For s. 114, the population of a province in a relevant year is its population on June 1 of that year as estimated by the Chief Statistician of Canada.",
        "For the purposes of this section, the population of a province at any time in a year in respect of which the determination thereof is relevant means the population thereof on June 1 of that year, as estimated by the Chief Statistician of Canada.",
    ),

    # --- s. 115: Chief Actuary reports ---
    R(
        "CPP-115-1", "115(1)", "115", "duty", "the Chief Actuary",
        "During the first year of each three-year review period under s. 113.1(1), the Chief Actuary of OSFI shall prepare an actuarial examination report as at a date not earlier than December 31 of the preceding year, based on both CPP Accounts and Investment Board investments.",
        "The Chief Actuary of the Office of the Superintendent of Financial Institutions shall, during the first year of each three-year period for which a review is required by subsection 113.1(1), prepare a report setting out, as at a date not earlier than December 31 of the year before the three-year period, the results of an actuarial examination of the operation of this Act",
        amounts=[("review period, years", 3, 1)],
    ),
    R(
        "CPP-115-1.1", "115(1.1)", "115", "duty", "the Chief Actuary",
        "In the s. 115(1) report, the Chief Actuary shall state: (a) 30-year annual estimated revenues, investment income, and payments for both base and additional CPP; (b) pay-as-you-go contribution percentages for every 5th year over at least 75 years; (c)-(e) self-employed base, first additional, and second additional contribution rates over at least 75 years; and (f) component rates and calculation methods.",
        "The Chief Actuary shall, in the report, (a) state, for each of the 30 years immediately following the date of the examination,",
        amounts=[
            ("annual projection horizon, years", 30, 1),
            ("pay-as-you-go reporting step, years", 5, 1),
            ("long-term actuarial horizon, years", 75, 1),
        ],
    ),
    R(
        "CPP-115-1.11", "115(1.11)", "115", "duty", "the Chief Actuary",
        "In the first report after 2015 and every third report thereafter, the Chief Actuary shall specify s. 46(7) adjustment factors calculated by an appropriate methodology, and may also specify them in any other s. 115(1) report if considered necessary.",
        "In the first report prepared after 2015 and in every third report that follows, the Chief Actuary shall specify, in reference to the adjustment factors fixed under subsection 46(7), the factors as calculated according to a methodology that he or she considers appropriate",
        amounts=[("adjustment-factor reporting cadence, reports", 3, 1)],
    ),
    R(
        "CPP-115-1.2", "115(1.2)", "115", "duty", "the Chief Actuary",
        "For the rate calculations under ss. 115(1.1)(c) to (e), (a) employee and employer rates for a year must be identical, and (b) self-employed rates must equal the sum of employee and employer rates.",
        "For the purposes of the calculations referred to in paragraphs (1.1)(c) to (e), (a) the rates for employees and employers for a year must be identical; and (b) the rates for self-employed persons for a year must be equal to the sum of the rates for employees and employers for that year.",
    ),
    R(
        "CPP-115-1.3", "115(1.3)", "115", "applicationGate", "the Act",
        "Subsection 114(4) (two-thirds provincial consent) applies, with necessary modifications, to making or changing regulations prescribing the calculation manner for ss. 115(1.1)(c) to (e).",
        "Subsection 114(4) applies, with any modifications that the circumstances require, to the making of the regulations prescribing the manner of the calculation referred to in paragraphs (1.1)(c) to (e) and to the making of any regulation changing that manner of calculation.",
    ),
    R(
        "CPP-115-2", "115(2)", "115", "duty", "the Chief Actuary",
        "On request of the Minister of Finance, whenever a Bill is introduced in the House of Commons to amend the Act in a manner the Chief Actuary considers would materially affect estimates in the most recent s. 115(1) report, the Chief Actuary shall prepare a s. 115(3) report.",
        "In addition to any report required under subsection (1) and in accordance with a request of the Minister of Finance, whenever any Bill is introduced in the House of Commons to amend this Act in a manner that would in the opinion of the Chief Actuary materially affect any of the estimates contained in the most recent report made under that subsection, the Chief Actuary shall prepare a report as set out in subsection (3).",
        conds=[
            "The Minister of Finance requests the report",
            "A Bill is introduced in the House of Commons to amend this Act in a manner that in the Chief Actuary's opinion would materially affect estimates in the most recent s. 115(1) report",
        ],
    ),
    R(
        "CPP-115-3", "115(3)", "115", "duty", "the Chief Actuary",
        "A s. 115(2) report on a Bill shall set out the extent to which enactment would materially affect estimates in the most recent s. 115(1) report, using the same actuarial assumptions/basis and, where more accurate for demographic/economic changes, additional assumptions/basis.",
        "A report that is prepared under subsection (2) in respect of a Bill shall set out the extent to which the Bill would, if enacted by Parliament, materially affect any of the estimates contained in the most recent report made under subsection (1)",
    ),
    R(
        "CPP-115-8", "115(8)", "115", "duty", "the Chief Actuary and the Minister of Finance",
        "Forthwith on completion of a s. 115 report, the Chief Actuary shall transmit it to the Minister of Finance, who shall lay it before the House of Commons forthwith (or within the first 5 sitting days if Parliament is not sitting, or publish it forthwith in the Canada Gazette if Parliament is dissolved).",
        "Forthwith on the completion of any report under this section, the Chief Actuary shall transmit the report to the Minister of Finance, who shall cause the report to be laid before the House of Commons forthwith on its receipt if Parliament is then sitting, or if Parliament is not then sitting, on any of the first five days next thereafter that Parliament is sitting",
        amounts=[("tabling deadline when Parliament resumes, sitting days", 5, 1)],
    ),

    # --- s. 116: Repealed [1997, c. 40, s. 97] ---

    # --- s. 117: Annual report ---
    R(
        "CPP-117-1", "117(1)", "117", "duty",
        "the Minister of Finance and the Minister of Employment and Social Development",
        "As soon as possible after each fiscal year-end, the Minister of Finance and the Minister of Employment and Social Development shall jointly prepare an annual report on the administration of the Act including (a) s. 112 financial statements and Auditor General report, (b) numbers of contributors and beneficiaries, and (c) any other information the Ministers and participating provincial Ministers consider appropriate.",
        "The Minister of Finance and the Minister of Employment and Social Development shall, as soon as possible after the end of each fiscal year, together prepare a report on the administration of this Act during that year",
        def_links=["CPP-117-4"],
    ),
    R(
        "CPP-117-2", "117(2)", "117", "duty",
        "the Minister of Finance and the Minister of Employment and Social Development",
        "The Ministers shall cause the s. 117(1) annual report to be laid before each House of Parliament on any of the first 15 sitting days of that House after preparation.",
        "The Ministers shall cause the report to be laid before each House of Parliament on any of the first 15 days on which that House is sitting after the report is prepared.",
        amounts=[("Parliamentary tabling deadline, sitting days", 15, 1)],
    ),
    R(
        "CPP-117-3", "117(3)", "117", "duty",
        "the Minister of Finance and the Minister of Employment and Social Development",
        "As soon as possible after the s. 117(1) annual report is prepared, the Ministers shall send it to the appropriate provincial Minister of every province.",
        "As soon as possible after the report is prepared, the Ministers shall send the report to the appropriate provincial Minister of every province.",
        def_links=["CPP-117-4"],
    ),
    R(
        "CPP-117-4", "117(4)", "117", "definition", "the Act",
        "Defines 'appropriate provincial Minister' in s. 117 as the province's minister of the Crown with primary responsibility for that province's finances.",
        "In this section, appropriate provincial Minister, in respect of a province, means the province's minister of the Crown who has primary responsibility for that province's finances.",
    ),

    # --- s. 118: Federal government employer contributions ---
    R(
        "CPP-118-1", "118(1)", "118", "duty", "the Government of Canada",
        "An amount equal to (a) Crown employer contributions under s. 9(1) for non-excepted federal employment and (b) Crown amounts payable under s. 21(2) for failure to deduct/remit s. 8(1) employee contributions is to be charged to the Consolidated Revenue Fund and credited to the Canada Pension Plan Account.",
        "There is to be charged to the Consolidated Revenue Fund and credited to the Canada Pension Plan Account an amount equal to (a) the contributions required to be made by Her Majesty in right of Canada under subsection 9(1)",
    ),
    R(
        "CPP-118-1.1", "118(1.1)", "118", "duty", "the Government of Canada",
        "An amount equal to (a) Crown employer contributions under ss. 9(1.1)-(1.2) for non-excepted federal employment and (b) Crown amounts payable under s. 21(2) for failure to deduct/remit ss. 8(1.1)-(1.2) employee contributions is to be charged to the Consolidated Revenue Fund and credited to the Additional Canada Pension Plan Account.",
        "There is to be charged to the Consolidated Revenue Fund and credited to the Additional Canada Pension Plan Account an amount equal to (a) the contributions required to be made by Her Majesty in right of Canada under subsections 9(1.1) and (1.2)",
    ),
    R(
        "CPP-118-2", "118(2)", "118", "duty", "the Government of Canada",
        "An amount equal to (a) Crown employer contributions under a s. 4(3) provincial agreement and (b) Crown amounts payable for failure to deduct/remit employee contributions under that agreement shall be charged to the Consolidated Revenue Fund and paid to the appropriate provincial authority.",
        "There shall be charged to the Consolidated Revenue Fund and paid to the appropriate authority in a province with which an agreement has been entered into under subsection 4(3) an amount equal to",
    ),
]

COMBOS = [
    ("CPP-113.1-6", "113.1(7)", "subjectTo"),
    ("CPP-113.1-6", "113.1(8)", "subjectTo"),
    ("CPP-113.1-11.05", "113.1(11.12)", "subjectTo"),
    ("CPP-113.1-11.05", "113.1(11.13)", "subjectTo"),
    ("CPP-113.1-11.12", "113.1(11.05)", "exception"),
    ("CPP-113.1-11.13", "113.1(11.05)", "exception"),
    ("CPP-113.1-11.141", "113.1(11.143)", "subjectTo"),
    ("CPP-113.1-11.142", "113.1(11.143)", "subjectTo"),
    ("CPP-113.1-11.143", "113.1(11.141)", "exception"),
    ("CPP-113.1-11.143", "113.1(11.142)", "exception"),
    ("CPP-113.1-12", "114(2)", "forGreaterCertainty"),
    ("CPP-114-4.1", "114(2)", "exception"),
    ("CPP-114-4.1", "114(4)", "exception"),
]

EVALUATOR = """
def rateCase1 (a c : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c)]
    (r_CPP_113_1_11_07.formula.getD (.lit (Amount.ofInt 0)))

def rateCase2 (a c : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c)]
    (r_CPP_113_1_11_08.formula.getD (.lit (Amount.ofInt 0)))

def rateCase3Y1 (a c : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c)]
    (r_CPP_113_1_11_09_A.formula.getD (.lit (Amount.ofInt 0)))

def rateCase3Y2 (a c : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c)]
    (r_CPP_113_1_11_09_B.formula.getD (.lit (Amount.ofInt 0)))

def rateCase3Y3 (a c : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c)]
    (r_CPP_113_1_11_09_C.formula.getD (.lit (Amount.ofInt 0)))

def rateCase4 (a c d : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c), ("rateD", d)]
    (r_CPP_113_1_11_1.formula.getD (.lit (Amount.ofInt 0)))

def rateCase5Y1 (a c d : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c), ("rateD", d)]
    (r_CPP_113_1_11_11_A.formula.getD (.lit (Amount.ofInt 0)))

def rateCase5Y2 (a c d : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c), ("rateD", d)]
    (r_CPP_113_1_11_11_B.formula.getD (.lit (Amount.ofInt 0)))

def rateCase5Y3 (a c d : Amount) : Amount :=
  evalExpr [("rateA", a), ("rateC", c), ("rateD", d)]
    (r_CPP_113_1_11_11_C.formula.getD (.lit (Amount.ofInt 0)))
"""

GOLDEN = [
    ("golden_rule_count", "rules.length = 58"),
    ("golden_case1_sample",
     "amountEq (rateCase1 ⟨490, 10000⟩ ⟨10, 10000⟩) ⟨500, 10000⟩ = true"),
    ("golden_case2_sample",
     "amountEq (rateCase2 ⟨515, 10000⟩ ⟨0, 1⟩) ⟨505, 10000⟩ = true"),
    ("golden_case3_y1_sample",
     "amountEq (rateCase3Y1 ⟨555, 10000⟩ ⟨0, 1⟩) ⟨505, 10000⟩ = true"),
    ("golden_case4_sample",
     "amountEq (rateCase4 ⟨520, 10000⟩ ⟨0, 1⟩ ⟨500, 10000⟩) ⟨510, 10000⟩ = true"),
    ("golden_case5_y1_sample",
     "amountEq (rateCase5Y1 ⟨560, 10000⟩ ⟨0, 1⟩ ⟨500, 10000⟩) ⟨510, 10000⟩ = true"),
]


def parse_rat(s):
    if "/" in s:
        n, d = s.split("/", 1)
        return int(n), int(d)
    return int(s), 1


def render_expr(e):
    (k, v), = e.items()
    if k == "lit":
        n, d = parse_rat(str(v))
        return f".lit ⟨{n}, {d}⟩"
    if k == "var":
        return f".var {lean_str(v)}"
    if k == "rate":
        n, d = parse_rat(v[0])
        return f".rate ⟨{n}, {d}⟩ ({render_expr(v[1])})"
    a, b = v
    return f".{k} ({render_expr(a)}) ({render_expr(b)})"


def check_expr(e, rid, failures):
    if not isinstance(e, dict) or len(e) != 1:
        failures.append(f"{rid}: malformed formula node {e!r}")
        return
    (k, v), = e.items()
    if k == "lit":
        parse_rat(str(v))
    elif k == "var":
        if v not in VARS:
            failures.append(f"{rid}: undeclared variable {v!r}")
    elif k == "rate":
        parse_rat(v[0])
        check_expr(v[1], rid, failures)
    elif k in ("add", "sub", "mul", "excess", "lesser", "greater"):
        check_expr(v[0], rid, failures)
        check_expr(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown formula node {k!r}")


def render(rules, labels, definition_ids, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Canada Pension Plan (C-8): rules block cpp-admin-review,",
        "-- Part III, ss. 113.1 to 118: triennial review, amendments, Chief Actuary reports, annual report, Crown contributions.",
        "import CaLaw.Rules",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in labels)}]",
        "",
        f"def definitionIds : List String := [{', '.join(lean_str(x) for x in definition_ids)}]",
        "",
    ]
    names = []
    for r in rules:
        name = lean_name(r["id"])
        names.append(name)
        lines.append(f"def {name} : Rule :=")
        lines.append(f"  {{ id := {lean_str(r['id'])},")
        lines.append(f"    provision := {lean_str(r['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(r['section'])},")
        lines.append(f"    kind := .{r['kind']},")
        lines.append(f"    actor := {lean_str(r['actor'])},")
        lines.append(f"    statement := {lean_str(r['statement'])},")
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        lines.append(f"    conditions := [{conds}],")
        if r["overrides"]:
            lines.append("    overrides := [")
            for o in r["overrides"]:
                lines.append(
                    f"      {{ kind := .{o['kind']}, "
                    f"target := {lean_str(o['target'])}, "
                    f"targetEncoded := {'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, "
                    f"note := {lean_str(o['note'])} }},")
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        if r["formula"] is not None:
            lines.append(f"    formula := some ({render_expr(r['formula'])}),")
        else:
            lines.append("    formula := none,")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines += [
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ]
    for i, (rid, target, kind) in enumerate(combos):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(target)} .{kind} = true := by decide")
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines += ["", f"end {NAMESPACE}", ""]
    formula_names = [lean_name(r["id"]) for r in rules if r["formula"] is not None]
    if formula_names:
        lines.append("namespace CaLaw.Rules")
        lines.append(f"export {NAMESPACE} ({' '.join(formula_names)})")
        lines.append("end CaLaw.Rules")
        lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    labels = load_section_labels()
    texts = load_xml_sections()
    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(r["id"]) for r in rules]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: section {r['section']} not in structural layer for {CHAPTER}")
        if not (r["provision"] == r["section"]
                or r["provision"].startswith(r["section"] + "(")):
            failures.append(f"{r['id']}: provision {r['provision']} does not match section {r['section']}")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if not r["quote"] or norm_text(r["quote"]) not in text:
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if norm_text(o["words"]) not in text:
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text")
            o["targetEncoded"] = (o["kind"] != "deeming"
                                  and o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        if r["formula"] is not None:
            check_expr(r["formula"], r["id"], failures)
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    for rid, target, kind in COMBOS:
        if not any(r["id"] == rid and any(
                o["target"] == target and o["kind"] == kind
                for o in r["overrides"]) for r in rules):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")
    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, COMBOS, SLICE)
    os.makedirs(os.path.dirname(EXPORT), exist_ok=True)
    with open(EXPORT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    total_links = sum(len(r["defLinks"]) for r in rules)
    n_formula = sum(1 for r in rules if r["formula"] is not None)
    n_conds = sum(len(r["conditions"]) for r in rules)
    kinds = Counter(r["kind"] for r in rules)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules "
        f"({len(definition_ids)} definitions; kinds: "
        f"{dict(sorted(kinds.items()))}), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {total_links} defLinks, "
        f"{n_formula} typed formulas, {n_conds} prose conditions, "
        f"{len(COMBOS)} combination theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
