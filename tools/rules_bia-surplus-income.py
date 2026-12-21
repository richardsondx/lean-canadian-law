#!/usr/bin/env python3
"""Rules block bia-surplus-income: Bankruptcy and Insolvency Act
(B-3), s. 68 in full (surplus income: the Superintendent's
standards, the definitions of surplus income and total income,
the trustee's determination, the official receiver's
recommendation, mediation, court orders, enforcement, and when
the obligation to pay ceases), closed over the s. 2 definition of
the date of the bankruptcy.

The rule data below is the encoding of record. It was drafted,
then read field by field by a separate run that saw only this
data, the official text of the provisions and docs/rule-shape.md;
its sustained corrections were applied and re-judged by the same
reader. The counts are in the pull request.

Marked gaps, stated once here and again in the rules they touch:

- The standards the surplus income computation applies are set by
  the Superintendent's directive under s. 68(1), not by the Act.
  The formula carries the standard as the named input
  `standardAmount`; no figure from the directive is encoded.
- The amount a bankrupt with surplus income must pay to the
  estate is also left by s. 68(1) to the directive. It is carried
  in prose, not as a formula.
- "Prescribed" manners, forms and procedures (the General Rules
  and directives) are named, not encoded. The lifted fact
  `inPrescribedForm` records only whether the request is in
  that form. The form's contents stay unencoded.
- Related persons (s. 4(2)), used by s. 68(11), and the s. 2
  actor terms (trustee, official receiver, Superintendent,
  creditor, court) are named, not encoded.
- First lift slice (claim #808, stmt-2b126e6f): nine rules
  carry an InsolvencyCond beside their prose. The other
  nineteen rules stay prose, recorded below as marked debt.
  "Without delay" in s. 68(6) is a fact, not a day count the
  Act does not state. The 30-day and five-day periods in
  s. 68(7) count whole days after the reference day and do
  not count that day. The Interpretation Act's holiday
  extension of those periods is not encoded.
- The claim's parenthetical calls BIA-2-DOB the date of the
  initial bankruptcy event. The rule, its quote and the three
  events are the s. 2 definition of the date of the bankruptcy.
  The date of the initial bankruptcy event is a different
  s. 2 term and is not this rule. That misnomer is left as
  found.

This tool is the checker and the renderer, not the encoder. Same
checks and rendering as tools/rules_cwb.py:

- every rule's section exists in the structural layer (the parse
  cache's body section labels for B-3);
- every quote, and every override's words, is a verbatim
  substring of the section's text in the official XML (same
  text-layer normalisation as tools/rules_pilot.py);
- every defLink names an encoded definition rule, and every
  formula is well formed over the declared variables;
- each override edge's targetEncoded flag is computed (the target
  is the provision of another encoded rule in the slice);
- it renders CaLaw/Rules/BiaSurplusIncome.lean, whose theorems
  kernel-prove the internal checks of CaLaw/Rules.lean over the
  rendered data, evaluate the encoded formula against the worked
  fact patterns (computed by hand from the statute before
  drafting), and prove the recorded combination facts;
- it writes results/bia-surplus-income-rules.json.

Run: python3 tools/rules_bia-surplus-income.py
Then: lake build CaLaw (the slice is imported by CaLaw.lean)
"""

import json
import os
import re
import html
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "B-3"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "BiaSurplusIncome.lean")
JSON_OUT = os.path.join(ROOT, "results", "bia-surplus-income-rules.json")

STD = ("The standards are set by the Superintendent's directive under "
       "subsection 68(1), outside the Act, and is not encoded.")


def E(kind, target, words, note=""):
    """An override edge; targetEncoded is computed by main()."""
    return {"kind": kind, "target": target, "targetEncoded": False,
            "words": words, "note": note}


DATA = [
    # ---- s. 2: the definition the total income window uses ----
    {
        "id": "BIA-2-DOB", "provision": "2", "section": "2",
        "kind": "definition", "actor": "the Act",
        "statement": "The date of the bankruptcy, in respect of a person, "
                     "is the date of the granting of a bankruptcy order "
                     "against the person, the filing of an assignment in "
                     "respect of the person, or the event that causes an "
                     "assignment by the person to be deemed.",
        "conditions": [
            "Three alternative events: a bankruptcy order granted against "
            "the person, an assignment filed in respect of the person, or "
            "the event that causes an assignment to be deemed",
        ],
        "overrides": [],
        "quote": "date of the bankruptcy , in respect of a person, means "
                 "the date of (a) the granting of a bankruptcy order "
                 "against the person, (b) the filing of an assignment in "
                 "respect of the person, or (c) the event that causes an "
                 "assignment by the person to be deemed;",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(1): the Superintendent's standards ----
    {
        "id": "BIA-68-1", "provision": "68(1)", "section": "68",
        "kind": "duty", "actor": "the Superintendent",
        "statement": "The Superintendent must, by directive, establish the "
                     "standards for determining the surplus income of an "
                     "individual bankrupt and the amount a bankrupt who has "
                     "surplus income is required to pay to the estate. The "
                     "standards themselves are not in the Act and are not "
                     "encoded; the surplus income formula carries the "
                     "amount necessary for a reasonable standard of "
                     "living, determined having regard to them, as the "
                     "input standardAmount.",
        "conditions": [
            "Established by directive",
            "In respect of the provinces, or one or more bankruptcy "
            "districts or parts of bankruptcy districts",
        ],
        "overrides": [],
        "quote": "The Superintendent shall, by directive, establish in "
                 "respect of the provinces or one or more bankruptcy "
                 "districts or parts of bankruptcy districts, the standards "
                 "for determining the surplus income of an individual "
                 "bankrupt and the amount that a bankrupt who has surplus "
                 "income is required to pay to the estate of the bankrupt.",
        "formula": None, "amounts": [], "defLinks": ["BIA-68-2-SI"],
    },
    # ---- s. 68(2): definitions ----
    {
        "id": "BIA-68-2-SI", "provision": "68(2)", "section": "68",
        "kind": "definition", "actor": "the Act",
        "statement": "Surplus income is the portion of a bankrupt "
                     "individual's total income that exceeds the amount "
                     "necessary to enable the bankrupt to maintain a "
                     "reasonable standard of living, that amount being "
                     "determined having regard to the applicable "
                     "standards: total income less the necessary amount "
                     "(the input standardAmount), and nothing where total "
                     "income does not exceed it. " + STD + " The Act also "
                     "fixes no period over which the comparison is made "
                     "(total income itself runs from the date of the "
                     "bankruptcy to discharge); the period is not "
                     "encoded.",
        "conditions": [
            "The bankrupt is an individual",
            "Having regard to the applicable standards established under "
            "subsection 68(1)",
        ],
        "overrides": [],
        "quote": "surplus income means the portion of a bankrupt "
                 "individual’s total income that exceeds that which is "
                 "necessary to enable the bankrupt individual to maintain "
                 "a reasonable standard of living, having regard to the "
                 "applicable standards established under subsection (1).",
        "formula": {"excess": [{"var": "totalIncome"},
                               {"var": "standardAmount"}]},
        "amounts": [], "defLinks": ["BIA-68-2-TI"],
    },
    {
        "id": "BIA-68-2-TI", "provision": "68(2)", "section": "68",
        "kind": "definition", "actor": "the Act",
        "statement": "Total income includes, despite paragraphs 67(1)(b) "
                     "and (b.3), a bankrupt's revenues of whatever nature or "
                     "source earned or received between the date of the "
                     "bankruptcy and the date of discharge, including "
                     "damages for wrongful dismissal, a pay equity "
                     "settlement, and amounts under workers' compensation "
                     "legislation; it does not include gifts, legacies, "
                     "inheritances or other windfalls received in that "
                     "period.",
        "conditions": [
            "Earned or received between the date of the bankruptcy and the "
            "date of the bankrupt's discharge",
            "Includes damages for wrongful dismissal, a pay equity "
            "settlement, and amounts under federal or provincial workers' "
            "compensation legislation",
            "Excludes amounts received in the same period as a gift, a "
            "legacy, an inheritance or any other windfall",
        ],
        "overrides": [
            E("notwithstanding", "67(1)(b)",
              "despite paragraphs 67(1)(b) and (b.3)",
              "Paragraphs 67(1)(b) and (b.3) take certain property out of "
              "the property divisible among creditors; total income "
              "reaches those revenues regardless. Section 67 is outside "
              "this block."),
            E("notwithstanding", "67(1)(b.3)",
              "despite paragraphs 67(1)(b) and (b.3)"),
        ],
        "quote": "includes, despite paragraphs 67(1)(b) and (b.3), a "
                 "bankrupt’s revenues of whatever nature or from whatever "
                 "source that are earned or received by the bankrupt "
                 "between the date of the bankruptcy and the date of the "
                 "bankrupt’s discharge",
        "formula": None, "amounts": [], "defLinks": ["BIA-2-DOB"],
    },
    # ---- s. 68(3): the trustee's determination ----
    {
        "id": "BIA-68-3", "provision": "68(3)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "The trustee must determine whether the bankrupt has "
                     "surplus income, having regard to the applicable "
                     "standards and the bankrupt's personal and family "
                     "situation, and must make the determination again "
                     "whenever the trustee becomes aware of a material "
                     "change in the bankrupt's financial situation and "
                     "whenever the trustee must prepare a report under "
                     "subsection 170(1). Bilingual note (s. 68(3)): EN directs "
                     "the trustee to act having regard to the applicable "
                     "standards and lists two re-determination triggers "
                     "(whenever); FR directs the trustee to act conformément "
                     "aux normes applicables (in accordance with the applicable "
                     "standards) and introduces the triggers illustratively "
                     "(notamment).",
        "conditions": [
            "EN: having regard to the applicable standards (FR: conformément "
            "aux normes applicables) and to the personal and family situation "
            "of the bankrupt",
            "Again whenever (FR: notamment lorsqu'il) the trustee becomes "
            "aware of a material change in the bankrupt's financial situation",
            "Again whenever (FR: notamment lorsqu'il) the trustee is required "
            "to prepare a report referred to in subsection 170(1)",
        ],
        "overrides": [],
        "quote": "The trustee shall, having regard to the applicable "
                 "standards and to the personal and family situation of the "
                 "bankrupt, determine whether the bankrupt has surplus "
                 "income.",
        "formula": None, "amounts": [], "defLinks": ["BIA-68-2-SI"],
    },
    # ---- s. 68(4): duties on a determination ----
    {
        "id": "BIA-68-4-a-i", "provision": "68(4)(a)(i)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "If the trustee determines that there is surplus "
                     "income, the trustee must fix, having regard to the "
                     "applicable standards, the amount the bankrupt is "
                     "required to pay to the estate. How the amount is "
                     "computed from surplus income is set by the directive, "
                     "not the Act, and is not encoded. Bilingual note "
                     "(s. 68(4)(a)(i)): EN reads having regard to the "
                     "applicable standards; FR reads conformément aux normes "
                     "applicables (in accordance with the applicable "
                     "standards).",
        "conditions": [
            "The trustee is required to determine whether the bankrupt has "
            "surplus income",
            "The trustee determines that there is surplus income",
            "EN: having regard to the applicable standards; FR: conformément "
            "aux normes applicables (in accordance with the applicable "
            "standards)",
        ],
        "overrides": [],
        "quote": "fix, having regard to the applicable standards, the "
                 "amount that the bankrupt is required to pay to the estate "
                 "of the bankrupt,",
        "formula": None, "amounts": [], "defLinks": ["BIA-68-2-SI"],
    },
    {
        "id": "BIA-68-4-a-ii", "provision": "68(4)(a)(ii)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "If the trustee determines that there is surplus "
                     "income, the trustee must inform the official "
                     "receiver, and every creditor who has requested it, of "
                     "the amount fixed, in the prescribed manner (not "
                     "encoded).",
        "conditions": [
            "The trustee is required to determine whether the bankrupt has "
            "surplus income",
            "The trustee determines that there is surplus income",
            "Creditors are informed only if they have requested the "
            "information",
            "In the prescribed manner",
        ],
        "overrides": [],
        "quote": "inform, in the prescribed manner, the official receiver, "
                 "and every creditor who has requested such information, of "
                 "the amount fixed under subparagraph (i), and",
        "formula": None, "amounts": [], "defLinks": ["BIA-68-2-SI"],
    },
    {
        "id": "BIA-68-4-a-iii", "provision": "68(4)(a)(iii)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "If the trustee determines that there is surplus "
                     "income, the trustee must take reasonable measures to "
                     "ensure that the bankrupt complies with the requirement "
                     "to pay.",
        "conditions": [
            "The trustee is required to determine whether the bankrupt has "
            "surplus income",
            "The trustee determines that there is surplus income",
            "Reasonable measures",
        ],
        "overrides": [],
        "quote": "take reasonable measures to ensure that the bankrupt "
                 "complies with the requirement to pay; and",
        "formula": None, "amounts": [], "defLinks": ["BIA-68-2-SI"],
    },
    {
        "id": "BIA-68-4-b", "provision": "68(4)(b)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "If the trustee determines that there is no surplus "
                     "income, the trustee must inform the official receiver, "
                     "and every creditor who has requested it, of that "
                     "determination, in the prescribed manner (not "
                     "encoded).",
        "conditions": [
            "The trustee is required to determine whether the bankrupt has "
            "surplus income",
            "The trustee determines that there is no surplus income",
            "Creditors are informed only if they have requested the "
            "information",
            "In the prescribed manner",
        ],
        "overrides": [],
        "quote": "if the trustee determines that there is no surplus "
                 "income, inform, in the prescribed manner, the official "
                 "receiver, and every creditor who has requested such "
                 "information, of that determination.",
        "formula": None, "amounts": [], "defLinks": ["BIA-68-2-SI"],
    },
    # ---- s. 68(5) and (5.1): official receiver's recommendation ----
    {
        "id": "BIA-68-5", "provision": "68(5)", "section": "68",
        "kind": "duty", "actor": "the official receiver",
        "statement": "If the official receiver determines that the amount "
                     "the bankrupt is required to pay is substantially not "
                     "in accordance with the applicable standards, the "
                     "official receiver must recommend to the trustee and to "
                     "the bankrupt an amount that is in accordance with "
                     "them.",
        "conditions": [
            "The official receiver determines that the amount required to "
            "be paid is substantially not in accordance with the applicable "
            "standards",
            "The recommended amount is one the official receiver determines "
            "is in accordance with the applicable standards",
        ],
        "overrides": [],
        "quote": "If the official receiver determines that the amount "
                 "required to be paid by the bankrupt is substantially not "
                 "in accordance with the applicable standards, the official "
                 "receiver shall recommend to the trustee and to the "
                 "bankrupt an amount required to be paid that the official "
                 "receiver determines is in accordance with the applicable "
                 "standards.",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-5.1", "provision": "68(5.1)", "section": "68",
        "kind": "permission", "actor": "the trustee",
        "statement": "On receiving the official receiver's recommendation, "
                     "the trustee may fix, having regard to the applicable "
                     "standards, another amount as the amount the bankrupt "
                     "is required to pay to the estate. Bilingual note "
                     "(s. 68(5.1)): EN reads having regard to the applicable "
                     "standards; FR reads conformément aux normes applicables "
                     "(in accordance with the applicable standards).",
        "conditions": [
            "The trustee has received the official receiver's "
            "recommendation under subsection 68(5)",
            "EN: having regard to the applicable standards; FR: conformément "
            "aux normes applicables (in accordance with the applicable "
            "standards)",
        ],
        "overrides": [],
        "quote": "On receipt of the official receiver’s recommendation, the "
                 "trustee may fix, having regard to the applicable "
                 "standards, another amount as the amount that the bankrupt "
                 "is required to pay to the estate of the bankrupt,",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-5.1-a", "provision": "68(5.1)(a)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "If the trustee fixes another amount under subsection "
                     "68(5.1), the trustee must inform the official receiver "
                     "and every creditor of that amount, in the prescribed "
                     "manner (not encoded).",
        "conditions": [
            "The trustee has fixed another amount under subsection 68(5.1)",
            "Every creditor, not only those who requested it",
            "In the prescribed manner",
        ],
        "overrides": [],
        "quote": "inform the official receiver and every creditor, in the "
                 "prescribed manner, of the amount fixed under this "
                 "subsection; and",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-5.1-b", "provision": "68(5.1)(b)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "If the trustee fixes another amount under subsection "
                     "68(5.1), the trustee must take reasonable measures to "
                     "ensure that the bankrupt complies with the requirement "
                     "to pay.",
        "conditions": [
            "The trustee has fixed another amount under subsection 68(5.1)",
        ],
        "overrides": [],
        "quote": "take reasonable measures to ensure that the bankrupt "
                 "complies with the requirement to pay.",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(6)-(9): mediation ----
    {
        "id": "BIA-68-6", "provision": "68(6)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "If the trustee and the bankrupt do not agree on the "
                     "amount the bankrupt is required to pay under "
                     "subsection 68(4) or (5.1), the trustee must, without "
                     "delay and in the prescribed form, send the official "
                     "receiver a request that the matter be determined by "
                     "mediation, and send a copy to the bankrupt.",
        "conditions": [
            "The trustee and the bankrupt are not in agreement with the "
            "amount fixed under subsection 68(4) or (5.1)",
            "Without delay",
            "In the prescribed form",
        ],
        "overrides": [],
        "quote": "If the trustee and the bankrupt are not in agreement with "
                 "the amount that the bankrupt is required to pay under "
                 "subsection (4) or (5.1), the trustee shall, without delay, "
                 "in the prescribed form, send to the official receiver a "
                 "request that the matter be determined by mediation and "
                 "send a copy of the request to the bankrupt.",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-7", "provision": "68(7)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "On a creditor's request made within 30 days after the "
                     "trustee informed the creditor of the amount fixed "
                     "under subsection 68(4) or (5.1), the trustee must, "
                     "within five days after the 30-day period ends, send "
                     "the official receiver a request in the prescribed form "
                     "that the amount be determined by mediation, and send a "
                     "copy to the bankrupt and the creditor.",
        "conditions": [
            "A creditor requests mediation within 30 days after the day the "
            "trustee informed the creditor of the amount fixed under "
            "subsection 68(4) or (5.1)",
            "The trustee sends the request within five days after the day "
            "the 30-day period ends",
            "In the prescribed form",
        ],
        "overrides": [],
        "quote": "On a creditor’s request made within 30 days after the day "
                 "on which the trustee informed the creditor of the amount "
                 "fixed under subsection (4) or (5.1), the trustee shall, "
                 "within five days after the day on which the 30-day period "
                 "ends, send to the official receiver a request, in the "
                 "prescribed form, that the matter of the amount that the "
                 "bankrupt is required to pay be determined by mediation",
        "formula": None,
        "amounts": [["creditor request window (days)", 30, 1],
                    ["trustee sending window (days)", 5, 1]],
        "defLinks": [],
    },
    {
        "id": "BIA-68-8", "provision": "68(8)", "section": "68",
        "kind": "duty", "actor": "the parties to a mediation under s. 68",
        "statement": "A mediation must be conducted in accordance with the "
                     "prescribed procedures, which are not encoded.",
        "conditions": ["In accordance with prescribed procedures"],
        "overrides": [],
        "quote": "A mediation shall be in accordance with prescribed "
                 "procedures.",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-9", "provision": "68(9)", "section": "68",
        "kind": "definition", "actor": "the Act",
        "statement": "Documents in a file on the mediation of a matter under "
                     "section 68 form part of the records referred to in "
                     "subsection 11.1(2), which is not encoded.",
        "conditions": ["Documents contained in a file on a mediation under "
                       "section 68"],
        "overrides": [],
        "quote": "Documents contained in a file on the mediation of a "
                 "matter under this section form part of the records "
                 "referred to in subsection 11.1(2).",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(10): application to court ----
    {
        "id": "BIA-68-10", "provision": "68(10)", "section": "68",
        "kind": "permission", "actor": "the trustee",
        "statement": "The trustee may apply to the court to fix, by order, "
                     "in accordance with the applicable standards and having "
                     "regard to the bankrupt's personal and family "
                     "situation, the amount the bankrupt is required to pay "
                     "to the estate, if the trustee has not implemented the "
                     "official receiver's recommendation under subsection "
                     "68(5), if mediation has not resolved the matter, or if "
                     "the bankrupt has failed to comply with the requirement "
                     "to pay. Bilingual note (s. 68(10)): inverting ss. 68(3), "
                     "(4)(a)(i) and (5.1), EN reads in accordance with the "
                     "applicable standards while FR reads compte tenu des normes "
                     "fixées par le surintendant (having regard to the "
                     "standards fixed by the Superintendent).",
        "conditions": [
            "(a) the trustee has not implemented a recommendation of the "
            "official receiver under subsection 68(5); or",
            "(b) the matter submitted to mediation has not been resolved by "
            "the mediation; or",
            "(c) the bankrupt has failed to comply with the requirement to "
            "pay as determined under section 68",
            "The court fixes the amount EN: in accordance with the applicable "
            "standards (FR: compte tenu des normes fixées par le surintendant) "
            "and having regard to the personal and family situation of the "
            "bankrupt",
        ],
        "overrides": [],
        "quote": "apply to the court to fix, by order, in accordance with "
                 "the applicable standards, and having regard to the "
                 "personal and family situation of the bankrupt, the amount "
                 "that the bankrupt is required to pay to the estate of the "
                 "bankrupt:",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-10-D", "provision": "68(10)", "section": "68",
        "kind": "duty", "actor": "the trustee",
        "statement": "The trustee must apply to the court to fix the amount "
                     "if the official receiver requests it, where the "
                     "trustee has not implemented the official receiver's "
                     "recommendation under subsection 68(5).",
        "conditions": [
            "The official receiver requests the application",
            "Only in the circumstance of paragraph (a): the trustee has not "
            "implemented a recommendation under subsection 68(5)",
        ],
        "overrides": [],
        "quote": "and shall apply if requested to do so by the official "
                 "receiver in the circumstances referred to in paragraph (a)",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(11): related persons ----
    {
        "id": "BIA-68-11", "provision": "68(11)", "section": "68",
        "kind": "power", "actor": "the court",
        "statement": "The court may fix a fair and reasonable amount as "
                     "remuneration for services a bankrupt performs for an "
                     "employer, or as payment or commission for services a "
                     "bankrupt performs for a person, where the person is "
                     "related to the bankrupt (the text does not settle "
                     "whether that condition governs the employment branch "
                     "as well as the payment branch; the marginal note, "
                     "not enacted text, speaks of related persons for "
                     "both), and may order the part of it, on the basis "
                     "of the amount fixed, that is to be paid to the "
                     "trustee. Related persons are defined in subsection "
                     "4(2), which is not encoded.",
        "conditions": [
            "(a) salary, wages or other remuneration for services performed "
            "by the bankrupt for a person employing the bankrupt, or (b) "
            "payment or commission for services performed by the bankrupt "
            "for a person",
            "Where the person is related to the bankrupt (the words close "
            "paragraph (b) in the text; the text layer does not settle "
            "whether they also govern paragraph (a))",
            "Not where it appears to the court that the services have been "
            "performed for the benefit of the bankrupt and are not of any "
            "substantial benefit to the person for whom they were performed",
        ],
        "overrides": [],
        "quote": "the court may, by order, determine the part of the "
                 "salary, wages or other remuneration, or the part of the "
                 "payment or commission, that shall be paid to the trustee "
                 "on the basis of the amount so fixed by the court",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(12): modification ----
    {
        "id": "BIA-68-12", "provision": "68(12)", "section": "68",
        "kind": "power", "actor": "the court",
        "statement": "On the application of any interested person, the "
                     "court may at any time amend an order made under "
                     "section 68 to take into account material changes in "
                     "the bankrupt's financial situation.",
        "conditions": [
            "On the application of any interested person",
            "At any time",
            "To take into account material changes that have occurred in "
            "the financial situation of the bankrupt",
        ],
        "overrides": [],
        "quote": "On the application of any interested person, the court "
                 "may, at any time, amend an order made under this section "
                 "to take into account material changes that have occurred "
                 "in the financial situation of the bankrupt.",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(13): third parties ----
    {
        "id": "BIA-68-13", "provision": "68(13)", "section": "68",
        "kind": "permission", "actor": "a party serving a s. 68 order",
        "statement": "An order made under section 68 may be served on a "
                     "person from whom the bankrupt is entitled to receive "
                     "money.",
        "conditions": ["The person served is one from whom the bankrupt is "
                       "entitled to receive money"],
        "overrides": [],
        "quote": "An order of the court made under this section may be "
                 "served on a person from whom the bankrupt is entitled to "
                 "receive money",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-13-a", "provision": "68(13)(a)", "section": "68",
        "kind": "duty",
        "actor": "a person served with a s. 68 order from whom the bankrupt "
                 "is entitled to receive money",
        "statement": "A person served with the order is bound to pay to the "
                     "estate the amount fixed by the order.",
        "conditions": ["The order has been served on the person under "
                       "subsection 68(13)"],
        "overrides": [],
        "quote": "the order binds the person to pay to the estate of the "
                 "bankrupt the amount fixed by the order; and",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-13-b", "provision": "68(13)(b)", "section": "68",
        "kind": "power", "actor": "the court",
        "statement": "If the person served fails to comply with the order, "
                     "the court may, on the trustee's application, order the "
                     "person to pay the trustee the amount the estate would "
                     "have received had the person complied. Bilingual note "
                     "(s. 68(13)(b)): EN specifies the counterfactual estate-"
                     "loss quantum (the amount of money that the estate of the "
                     "bankrupt would have received had the person complied with "
                     "the terms of the order); FR reads lui ordonner de verser "
                     "la somme au syndic (FR uses 'la somme' after introducing the debt to the "
                     "bankrupt and requiring compliance with the order).",
        "conditions": [
            "The person served has failed to comply with the terms of the "
            "order",
            "On the application of the trustee",
        ],
        "overrides": [],
        "quote": "if the person fails to comply with the terms of the "
                 "order, the court may, on the application of the trustee, "
                 "order the person to pay the trustee the amount of money "
                 "that the estate of the bankrupt would have received had "
                 "the person complied with the terms of the order.",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(14): deeming ----
    {
        "id": "BIA-68-14", "provision": "68(14)", "section": "68",
        "kind": "definition", "actor": "the Act",
        "statement": "For the purposes of section 38, an application under "
                     "subsection 68(10) is deemed to be a proceeding for the "
                     "benefit of the estate. Section 38 is not encoded.",
        "conditions": ["For the purposes of section 38 only"],
        "overrides": [
            E("deeming",
              "an application referred to in subsection (10), deemed a "
              "proceeding for the benefit of the estate",
              "is deemed to be a proceeding for the benefit of the estate",
              "The deemed thing is a subject matter, not a provision; the "
              "deeming operates for section 38, outside this block."),
        ],
        "quote": "For the purposes of section 38, an application referred "
                 "to in subsection (10) is deemed to be a proceeding for the "
                 "benefit of the estate.",
        "formula": None, "amounts": [], "defLinks": [],
    },
    # ---- s. 68(15): enforcement ----
    {
        "id": "BIA-68-15", "provision": "68(15)", "section": "68",
        "kind": "definition", "actor": "the Act",
        "statement": "For the purpose of section 68, a requirement that a "
                     "bankrupt pay an amount to the estate is enforceable "
                     "against the bankrupt's total income.",
        "conditions": ["For the purpose of section 68"],
        "overrides": [],
        "quote": "For the purpose of this section, a requirement that a "
                 "bankrupt pay an amount to the estate is enforceable "
                 "against the bankrupt’s total income.",
        "formula": None, "amounts": [], "defLinks": ["BIA-68-2-TI"],
    },
    # ---- s. 68(16): when the obligation ceases ----
    {
        "id": "BIA-68-16", "provision": "68(16)", "section": "68",
        "kind": "exemption", "actor": "a bankrupt individual required to "
                                       "pay an amount to the estate",
        "statement": "If an opposition to the automatic discharge of a "
                     "bankrupt individual who is required to pay an amount "
                     "to the estate is filed, the bankrupt's obligation "
                     "under section 68 ceases on the day the bankrupt would "
                     "have been automatically discharged had the opposition "
                     "not been filed. Automatic discharge (s. 168.1) is in "
                     "the bia-discharge block, not this one.",
        "conditions": [
            "The bankrupt individual is required to pay an amount to the "
            "estate",
            "An opposition to the bankrupt's automatic discharge is filed",
            "Ceases on the day the bankrupt would have been automatically "
            "discharged had the opposition not been filed",
        ],
        "overrides": [
            E("exception", "68(4)(a)(i)",
              "the bankrupt’s obligation under this section ceases",
              "The obligation to pay under s. 68 may have been fixed by the "
              "trustee under (4)(a)(i), by the trustee under (5.1), or by "
              "the court under (10); the cessation reaches each. The edge "
              "to (10) reaches the obligation fixed by the court's order, "
              "not the trustee's permission or duty to apply. The Act "
              "creates the bankrupt's obligation to pay only by "
              "implication from these provisions, so no rule encodes it "
              "on its own."),
            E("exception", "68(5.1)",
              "the bankrupt’s obligation under this section ceases"),
            E("exception", "68(10)",
              "the bankrupt’s obligation under this section ceases"),
        ],
        "quote": "If an opposition to the automatic discharge of a bankrupt "
                 "individual who is required to pay an amount to the estate "
                 "is filed, the bankrupt’s obligation under this section "
                 "ceases on the day on which the bankrupt would have been "
                 "automatically discharged had the opposition not been "
                 "filed,",
        "formula": None, "amounts": [], "defLinks": [],
    },
    {
        "id": "BIA-68-16-S", "provision": "68(16)", "section": "68",
        "kind": "saving", "actor": "the court",
        "statement": "The cessation in subsection 68(16) does not prevent "
                     "the court from determining that the bankrupt is "
                     "required to pay to the estate an amount the court "
                     "considers appropriate.",
        "conditions": ["An amount the court considers appropriate"],
        "overrides": [
            E("exception",
              "the court’s power to determine that the bankrupt is "
              "required to pay to the estate an amount that the court "
              "considers appropriate",
              "nothing in this subsection precludes the court from "
              "determining that the bankrupt is required to pay to the "
              "estate an amount that the court considers appropriate",
              "Saving: preserves this power against the cessation in "
              "BIA-68-16 (the first part of subsection 68(16))."),
        ],
        "quote": "but nothing in this subsection precludes the court from "
                 "determining that the bankrupt is required to pay to the "
                 "estate an amount that the court considers appropriate.",
        "formula": None, "amounts": [], "defLinks": [],
    },
]

KINDS = {"duty", "prohibition", "permission", "power", "definition",
         "penalty", "exemption", "applicationGate", "saving"}
OKINDS = {"subjectTo", "notwithstanding", "forGreaterCertainty",
          "exception", "deeming"}
VARS = {"totalIncome", "standardAmount"}

# Edge-existence combination theorems (rule id, target, kind).
COMBOS = [
    ("BIA-68-2-TI", "67(1)(b)", "notwithstanding"),
    ("BIA-68-2-TI", "67(1)(b.3)", "notwithstanding"),
    ("BIA-68-16", "68(4)(a)(i)", "exception"),
    ("BIA-68-16", "68(10)", "exception"),
    ("BIA-68-16", "68(5.1)", "exception"),
    ("BIA-68-16-S", "the court’s power to determine that the bankrupt is "
     "required to pay to the estate an amount that the court considers "
     "appropriate", "exception"),
]


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
    """First Section element per label, in document order (the
    body section; schedules come later in the file)."""
    xml = open(path, encoding="utf-8").read()
    out = {}
    for m in re.finditer(r"<Section [^>]*>(.*?)</Section>", xml, re.S):
        body = m.group(1)
        lm = re.search(r"<Label>([^<]+)</Label>", body)
        if lm:
            label = lm.group(1).strip()
            if label not in out:
                out[label] = strip_tags(body)
    return out


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def parse_rate(s):
    """'27/100' or '7.5/100' -> (num, den) as integers."""
    a, b = s.split("/")
    if "." in a:
        ip, fp = a.split(".")
        scale = 10 ** len(fp)
        return (int(ip) * scale + int(fp), int(b) * scale)
    return (int(a), int(b))


def parse_lit(s):
    if "/" in s:
        return parse_rate(s)
    return (int(s), 1)


def render_expr(e):
    (k, v), = e.items()
    if k == "lit":
        n, d = parse_lit(v)
        return f"Expr.lit ⟨{n}, {d}⟩"
    if k == "var":
        return f"Expr.var {lean_str(v)}"
    if k == "rate":
        n, d = parse_rate(v[0])
        return f"Expr.rate ⟨{n}, {d}⟩ ({render_expr(v[1])})"
    a, b = v
    return f"Expr.{k} ({render_expr(a)}) ({render_expr(b)})"


def check_expr(e, rid, failures):
    if not isinstance(e, dict) or len(e) != 1:
        failures.append(f"{rid}: malformed formula node {e!r}")
        return
    (k, v), = e.items()
    if k == "lit":
        try:
            parse_lit(v)
        except Exception:
            failures.append(f"{rid}: bad lit {v!r}")
    elif k == "var":
        if v not in VARS:
            failures.append(f"{rid}: undeclared variable {v!r}")
    elif k == "rate":
        try:
            parse_rate(v[0])
        except Exception:
            failures.append(f"{rid}: bad rate {v[0]!r}")
        check_expr(v[1], rid, failures)
    elif k in ("add", "sub", "mul", "lesser", "greater", "excess"):
        check_expr(v[0], rid, failures)
        check_expr(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown formula node {k!r}")


EVALUATOR = r'''
/-- Whole dollars as an amount, for the worked fact patterns. -/
def d (n : Int) : Amount := Amount.ofInt n

/-- A rule's formula, or zero where the rule does not compute. -/
def ruleFormula (r : Rule) : Expr := r.formula.getD (Expr.lit (d 0))

/-- The s. 68(2) surplus income, evaluated from the encoded
    rule's own formula. `ti` is total income for the period;
    `std` is the amount the Superintendent's standards treat as
    necessary for a reasonable standard of living (an input from
    the directive, not a figure in the Act). -/
def surplusIncome (ti std : Amount) : Amount :=
  evalExpr [("totalIncome", ti), ("standardAmount", std)]
    (ruleFormula rule_BIA_68_2_SI)
'''

# Worked fact patterns W1-W4, computed by hand from s. 68(2) before
# drafting (notes: closure and golden cases). The standard amounts are
# illustrative inputs, not the directive's figures.
GOLDEN = [
    ("golden_w1_surplus",
     "amountEq (surplusIncome (d 3500) (d 2300)) (d 1200) = true"),
    ("golden_w2_below_standard_is_nil",
     "amountEq (surplusIncome (d 2000) (d 2300)) (d 0) = true"),
    # W3: the inheritance is removed from total income by hand (s. 68(2)
    # "total income" para. (b), carried in prose); the formula sees only
    # the 3,000 that remains. This checks the subtraction, not the
    # exclusion.
    ("golden_w3_after_windfall_removed",
     "amountEq (surplusIncome (d 3000) (d 2500)) (d 500) = true"),
    ("golden_w4_at_standard_is_nil",
     "amountEq (surplusIncome (d 2300) (d 2300)) (d 0) = true"),
]

INTERACTIONS = [
    # One dollar above the standard is one dollar of surplus income.
    ("combo_one_dollar_over",
     "amountEq (surplusIncome (d 2301) (d 2300)) (d 1) = true"),
    # A higher standard never raises surplus income (sampled; the
    # full-range property is proved in BiaSurplusIncomeProperties).
    ("combo_higher_standard_lowers",
     "amountLe (surplusIncome (d 3500) (d 2800)) "
     "(surplusIncome (d 3500) (d 2300)) = true"),
]


# First lift slice. Each value is an InsolvencyCond. Prose
# conditions on these rules stay in `conditions`. The other
# nineteen rules are not in this map and render insolvencyCond := none.
def _and(*parts):
    out = parts[-1]
    for p in reversed(parts[:-1]):
        out = {"and": [p, out]}
    return out


def _or(*parts):
    out = parts[-1]
    for p in reversed(parts[:-1]):
        out = {"or": [p, out]}
    return out


def fact(name):
    return {"fact": name}


FACTS = {
    "bankruptcyOrderGranted",
    "assignmentFiled",
    "assignmentDeemed",
    "earnedOrReceivedBetweenBankruptcyAndDischarge",
    "revenueOfWhateverNature",
    "wrongfulDismissalDamages",
    "payEquitySettlement",
    "workersCompensationAmount",
    "giftLegacyInheritanceOrOtherWindfall",
    "trusteeFixedAnotherAmountUnder68_5_1",
    "trusteeAndBankruptNotInAgreement",
    "sentWithoutDelay",
    "inPrescribedForm",
    "trusteeInformedCreditorOfFixedAmount",
    "creditorRequestedMediation",
    "trusteeSentMediationRequest",
    "officialReceiverRequestedApplication",
    "trusteeHasNotImplementedRecommendationUnder68_5",
    "bankruptEntitledToReceiveMoneyFromPerson",
    "orderServedUnder68_13",
    "bankruptIndividualRequiredToPayEstate",
    "oppositionToAutomaticDischargeFiled",
    "onDayWouldHaveBeenAutomaticallyDischarged",
}

# s. 2 "date of the bankruptcy": the date of one of the three events.
DOB = _or(
    fact("bankruptcyOrderGranted"),
    fact("assignmentFiled"),
    fact("assignmentDeemed"))

# s. 68(2) "total income": a revenue earned or received in the
# bankruptcy-to-discharge period, including the three named classes,
# and not a gift, legacy, inheritance or other windfall received in
# that period. The "despite paragraphs 67(1)(b) and (b.3)" words are
# the rule's notwithstanding edges, not a further leaf.
TOTAL_INCOME = _and(
    fact("earnedOrReceivedBetweenBankruptcyAndDischarge"),
    {"not": fact("giftLegacyInheritanceOrOtherWindfall")},
    _or(
        fact("revenueOfWhateverNature"),
        fact("wrongfulDismissalDamages"),
        fact("payEquitySettlement"),
        fact("workersCompensationAmount")))

# s. 68(6): the duty arises if the trustee and the bankrupt are not
# in agreement. "Without delay" and "in the prescribed form" are how
# the trustee must send the request, not conditions of the duty.
# They stay prose. The form's contents are not encoded.
MEDIATION_TRUSTEE = fact("trusteeAndBankruptNotInAgreement")

# s. 68(7): the duty arises on a creditor's request made within 30
# days after the day the trustee informed the creditor. Day 0 is
# that day and does not count. The trustee's five-day sending
# window and the prescribed form are how the duty is performed,
# not conditions of it; the five-day comparison is decided on its
# own leaf, below, and is not conjoined here.
MEDIATION_CREDITOR = _and(
    fact("trusteeInformedCreditorOfFixedAmount"),
    fact("creditorRequestedMediation"),
    {"withinDaysAfterTrusteeInformed": 30})

# s. 68(10), the "shall" limb only: the official receiver requests
# the application, and only in paragraph (a).
COURT_DUTY = _and(
    fact("officialReceiverRequestedApplication"),
    fact("trusteeHasNotImplementedRecommendationUnder68_5"))

# s. 68(16), the cessation, not the saving in the same subsection.
CESSATION = _and(
    fact("bankruptIndividualRequiredToPayEstate"),
    fact("oppositionToAutomaticDischargeFiled"),
    fact("onDayWouldHaveBeenAutomaticallyDischarged"))

CONDS = {
    "BIA-2-DOB": DOB,
    "BIA-68-2-TI": TOTAL_INCOME,
    "BIA-68-5.1-b": fact("trusteeFixedAnotherAmountUnder68_5_1"),
    "BIA-68-6": MEDIATION_TRUSTEE,
    "BIA-68-7": MEDIATION_CREDITOR,
    "BIA-68-10-D": COURT_DUTY,
    "BIA-68-13": fact("bankruptEntitledToReceiveMoneyFromPerson"),
    # s. 68(13) "and, in such case": served on a person from whom
    # the bankrupt is entitled to receive money.
    "BIA-68-13-a": _and(
        fact("bankruptEntitledToReceiveMoneyFromPerson"),
        fact("orderServedUnder68_13")),
    "BIA-68-16": CESSATION,
}

LIFTED = list(CONDS)

DAY_NODES = {
    "withinDaysAfterTrusteeInformed",
    "withinDaysAfterThirtyDayPeriodEnds",
}


def check_icond(c, rid, failures):
    if not isinstance(c, dict) or len(c) != 1:
        failures.append(f"{rid}: malformed insolvency cond node {c!r}")
        return
    (k, v), = c.items()
    if k == "fact":
        if v not in FACTS:
            failures.append(f"{rid}: undeclared insolvency fact {v!r}")
    elif k in DAY_NODES:
        if isinstance(v, bool) or not isinstance(v, int) or v <= 0:
            failures.append(f"{rid}: bad day bound {v!r}")
    elif k in ("and", "or"):
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: {k} node needs two parts {c!r}")
            return
        check_icond(v[0], rid, failures)
        check_icond(v[1], rid, failures)
    elif k == "not":
        check_icond(v, rid, failures)
    else:
        failures.append(f"{rid}: unknown insolvency cond node {k!r}")


def render_icond(c):
    (k, v), = c.items()
    if k == "fact":
        return f"InsolvencyCond.fact .{v}"
    if k in DAY_NODES:
        return f"InsolvencyCond.{k} {v}"
    if k in ("and", "or"):
        return (f"InsolvencyCond.{k} ({render_icond(v[0])}) "
                f"({render_icond(v[1])})")
    if k == "not":
        return f"InsolvencyCond.not ({render_icond(v)})"
    raise ValueError(f"unknown insolvency cond node {k!r}")


COND_EVALUATOR = r'''
/-- Whether a rule's lifted insolvency condition holds of a
    matter; false where the rule carries no lifted condition. -/
def insolvencyCondHolds (r : Rule) (m : InsolvencyMatter) : Bool :=
  match r.insolvencyCond with
  | some c => evalInsolvencyCond m c
  | none => false
'''

# Bool fields of InsolvencyMatter, in structure order. Day counts
# are separate. A field omitted from a sample is false, and a day
# count omitted is zero (the reference day, which is not "after").
MATTER_BOOLS = [
    "bankruptcyOrderGranted",
    "assignmentFiled",
    "assignmentDeemed",
    "earnedOrReceivedBetweenBankruptcyAndDischarge",
    "revenueOfWhateverNature",
    "wrongfulDismissalDamages",
    "payEquitySettlement",
    "workersCompensationAmount",
    "giftLegacyInheritanceOrOtherWindfall",
    "trusteeFixedAnotherAmountUnder68_5_1",
    "trusteeAndBankruptNotInAgreement",
    "sentWithoutDelay",
    "inPrescribedForm",
    "trusteeInformedCreditorOfFixedAmount",
    "creditorRequestedMediation",
    "trusteeSentMediationRequest",
    "officialReceiverRequestedApplication",
    "trusteeHasNotImplementedRecommendationUnder68_5",
    "bankruptEntitledToReceiveMoneyFromPerson",
    "orderServedUnder68_13",
    "bankruptIndividualRequiredToPayEstate",
    "oppositionToAutomaticDischargeFiled",
    "onDayWouldHaveBeenAutomaticallyDischarged",
]


def M(name, **kw):
    unknown = set(kw) - set(MATTER_BOOLS) - {
        "daysAfterTrusteeInformedCreditor",
        "daysAfterThirtyDayPeriodEnds"}
    if unknown:
        raise ValueError(f"{name}: unknown matter fields {sorted(unknown)}")
    return (name, kw)


def render_matter(name, kw):
    def b(field):
        return "true" if kw.get(field) else "false"

    d_info = kw.get("daysAfterTrusteeInformedCreditor", 0)
    d_end = kw.get("daysAfterThirtyDayPeriodEnds", 0)
    bools = ", ".join(f"{field} := {b(field)}" for field in MATTER_BOOLS)
    return (f"def {name} : InsolvencyMatter :=\n"
            f"  {{ daysAfterTrusteeInformedCreditor := {d_info}, "
            f"daysAfterThirtyDayPeriodEnds := {d_end},\n"
            f"    {bools} }}")


# The creditor-mediation facts other than the two day counts.
_M7 = dict(
    trusteeInformedCreditorOfFixedAmount=True,
    creditorRequestedMediation=True,
    trusteeSentMediationRequest=True,
    inPrescribedForm=True,
)

MATTERS = [
    M("m_dob_order", bankruptcyOrderGranted=True),
    M("m_dob_assignment", assignmentFiled=True),
    M("m_dob_deemed", assignmentDeemed=True),
    M("m_dob_both", bankruptcyOrderGranted=True, assignmentFiled=True),
    M("m_none"),
    M("m_ti_wages",
      earnedOrReceivedBetweenBankruptcyAndDischarge=True,
      revenueOfWhateverNature=True),
    M("m_ti_wrongful",
      earnedOrReceivedBetweenBankruptcyAndDischarge=True,
      wrongfulDismissalDamages=True),
    M("m_ti_pay_equity",
      earnedOrReceivedBetweenBankruptcyAndDischarge=True,
      payEquitySettlement=True),
    M("m_ti_wcb",
      earnedOrReceivedBetweenBankruptcyAndDischarge=True,
      workersCompensationAmount=True),
    M("m_ti_gift",
      earnedOrReceivedBetweenBankruptcyAndDischarge=True,
      revenueOfWhateverNature=True,
      giftLegacyInheritanceOrOtherWindfall=True),
    M("m_ti_wcb_windfall",
      earnedOrReceivedBetweenBankruptcyAndDischarge=True,
      workersCompensationAmount=True,
      giftLegacyInheritanceOrOtherWindfall=True),
    M("m_ti_outside", revenueOfWhateverNature=True),
    M("m_ti_wrongful_outside", wrongfulDismissalDamages=True),
    M("m_ti_not_revenue",
      earnedOrReceivedBetweenBankruptcyAndDischarge=True),
    M("m_51b_fixed", trusteeFixedAnotherAmountUnder68_5_1=True),
    M("m_6_yes",
      trusteeAndBankruptNotInAgreement=True,
      sentWithoutDelay=True,
      inPrescribedForm=True),
    M("m_6_agree", sentWithoutDelay=True, inPrescribedForm=True),
    M("m_6_not_prompt",
      trusteeAndBankruptNotInAgreement=True,
      inPrescribedForm=True),
    M("m_6_no_form",
      trusteeAndBankruptNotInAgreement=True,
      sentWithoutDelay=True),
    M("m_7_in", daysAfterTrusteeInformedCreditor=30,
      daysAfterThirtyDayPeriodEnds=5, **_M7),
    M("m_7_day31", daysAfterTrusteeInformedCreditor=31,
      daysAfterThirtyDayPeriodEnds=5, **_M7),
    M("m_7_day6", daysAfterTrusteeInformedCreditor=30,
      daysAfterThirtyDayPeriodEnds=6, **_M7),
    M("m_7_request_day0", daysAfterTrusteeInformedCreditor=0,
      daysAfterThirtyDayPeriodEnds=5, **_M7),
    M("m_7_send_day0", daysAfterTrusteeInformedCreditor=30,
      daysAfterThirtyDayPeriodEnds=0, **_M7),
    M("m_7_day1", daysAfterTrusteeInformedCreditor=1,
      daysAfterThirtyDayPeriodEnds=1, **_M7),
    M("m_7_no_request", daysAfterTrusteeInformedCreditor=30,
      daysAfterThirtyDayPeriodEnds=5,
      trusteeInformedCreditorOfFixedAmount=True,
      trusteeSentMediationRequest=True,
      inPrescribedForm=True),
    M("m_7_not_informed", daysAfterTrusteeInformedCreditor=30,
      daysAfterThirtyDayPeriodEnds=5,
      creditorRequestedMediation=True,
      trusteeSentMediationRequest=True,
      inPrescribedForm=True),
    M("m_7_not_sent", daysAfterTrusteeInformedCreditor=30,
      daysAfterThirtyDayPeriodEnds=5,
      trusteeInformedCreditorOfFixedAmount=True,
      creditorRequestedMediation=True,
      inPrescribedForm=True),
    M("m_7_no_form", daysAfterTrusteeInformedCreditor=30,
      daysAfterThirtyDayPeriodEnds=5,
      trusteeInformedCreditorOfFixedAmount=True,
      creditorRequestedMediation=True,
      trusteeSentMediationRequest=True),
    M("m_10d_yes",
      officialReceiverRequestedApplication=True,
      trusteeHasNotImplementedRecommendationUnder68_5=True),
    M("m_10d_no_request",
      trusteeHasNotImplementedRecommendationUnder68_5=True),
    M("m_10d_implemented", officialReceiverRequestedApplication=True),
    M("m_13_payor", bankruptEntitledToReceiveMoneyFromPerson=True),
    M("m_13a_served_not_payor", orderServedUnder68_13=True),
    M("m_13a_both",
      bankruptEntitledToReceiveMoneyFromPerson=True,
      orderServedUnder68_13=True),
    M("m_16_yes",
      bankruptIndividualRequiredToPayEstate=True,
      oppositionToAutomaticDischargeFiled=True,
      onDayWouldHaveBeenAutomaticallyDischarged=True),
    M("m_16_no_opposition",
      bankruptIndividualRequiredToPayEstate=True,
      onDayWouldHaveBeenAutomaticallyDischarged=True),
    M("m_16_not_required",
      oppositionToAutomaticDischargeFiled=True,
      onDayWouldHaveBeenAutomaticallyDischarged=True),
    M("m_16_not_the_day",
      bankruptIndividualRequiredToPayEstate=True,
      oppositionToAutomaticDischargeFiled=True),
]

# (theorem, matter, rule id, expected). Every lifted condition is
# decided both ways. The 30-day and five-day deadlines are decided
# on the included boundary, the next day, the reference day, and
# the first day after it.
COND_CASES = [
    ("cond_dob_order", "m_dob_order", "BIA-2-DOB", True),
    ("cond_dob_assignment", "m_dob_assignment", "BIA-2-DOB", True),
    ("cond_dob_deemed", "m_dob_deemed", "BIA-2-DOB", True),
    ("cond_dob_both", "m_dob_both", "BIA-2-DOB", True),
    ("cond_dob_none", "m_none", "BIA-2-DOB", False),
    ("cond_ti_wages", "m_ti_wages", "BIA-68-2-TI", True),
    ("cond_ti_wrongful", "m_ti_wrongful", "BIA-68-2-TI", True),
    ("cond_ti_pay_equity", "m_ti_pay_equity", "BIA-68-2-TI", True),
    ("cond_ti_wcb", "m_ti_wcb", "BIA-68-2-TI", True),
    ("cond_ti_gift", "m_ti_gift", "BIA-68-2-TI", False),
    ("cond_ti_wcb_windfall", "m_ti_wcb_windfall", "BIA-68-2-TI", False),
    ("cond_ti_outside", "m_ti_outside", "BIA-68-2-TI", False),
    ("cond_ti_wrongful_outside", "m_ti_wrongful_outside", "BIA-68-2-TI", False),
    ("cond_ti_not_revenue", "m_ti_not_revenue", "BIA-68-2-TI", False),
    ("cond_51b_fixed", "m_51b_fixed", "BIA-68-5.1-b", True),
    ("cond_51b_not_fixed", "m_none", "BIA-68-5.1-b", False),
    ("cond_6_yes", "m_6_yes", "BIA-68-6", True),
    ("cond_6_agree", "m_6_agree", "BIA-68-6", False),
    # Manner of performance does not defeat the trigger.
    ("cond_6_not_prompt", "m_6_not_prompt", "BIA-68-6", True),
    ("cond_6_no_form", "m_6_no_form", "BIA-68-6", True),
    ("cond_68_7_day30", "m_7_in", "BIA-68-7", True),
    ("cond_68_7_day31", "m_7_day31", "BIA-68-7", False),
    # A late send is a breach, not a failure of the triggering request.
    ("cond_68_7_day6_still_triggered", "m_7_day6", "BIA-68-7", True),
    ("cond_68_7_request_day0", "m_7_request_day0", "BIA-68-7", False),
    ("cond_68_7_send_day0_still_triggered", "m_7_send_day0", "BIA-68-7", True),
    ("cond_68_7_day1", "m_7_day1", "BIA-68-7", True),
    ("cond_68_7_no_request", "m_7_no_request", "BIA-68-7", False),
    ("cond_68_7_not_informed", "m_7_not_informed", "BIA-68-7", False),
    ("cond_68_7_not_sent_still_triggered", "m_7_not_sent", "BIA-68-7", True),
    ("cond_68_7_no_form_still_triggered", "m_7_no_form", "BIA-68-7", True),
    ("cond_10d_yes", "m_10d_yes", "BIA-68-10-D", True),
    ("cond_10d_no_request", "m_10d_no_request", "BIA-68-10-D", False),
    ("cond_10d_implemented", "m_10d_implemented", "BIA-68-10-D", False),
    ("cond_13_payor", "m_13_payor", "BIA-68-13", True),
    ("cond_13_not_payor", "m_none", "BIA-68-13", False),
    ("cond_13a_served_and_payor", "m_13a_both", "BIA-68-13-a", True),
    ("cond_13a_served_not_payor", "m_13a_served_not_payor", "BIA-68-13-a", False),
    ("cond_13a_payor_not_served", "m_13_payor", "BIA-68-13-a", False),
    ("cond_13a_not_served", "m_none", "BIA-68-13-a", False),
    ("cond_16_yes", "m_16_yes", "BIA-68-16", True),
    ("cond_16_no_opposition", "m_16_no_opposition", "BIA-68-16", False),
    ("cond_16_not_required", "m_16_not_required", "BIA-68-16", False),
    ("cond_16_not_the_day", "m_16_not_the_day", "BIA-68-16", False),
]

# The five-day sending window is the trustee's performance deadline
# in s. 68(7), not a condition of the duty. It is decided here, both
# ways, including day 0, day 1, day 5 and day 6. The 30-day trigger
# is decided the same way on its own leaf as well as on the rule.
DEADLINE_CASES = [
    ("cond_deadline_30_in", "m_7_in",
     "withinDaysAfterTrusteeInformed", 30, True),
    ("cond_deadline_30_out", "m_7_day31",
     "withinDaysAfterTrusteeInformed", 30, False),
    ("cond_deadline_30_day0", "m_7_request_day0",
     "withinDaysAfterTrusteeInformed", 30, False),
    ("cond_deadline_30_day1", "m_7_day1",
     "withinDaysAfterTrusteeInformed", 30, True),
    ("cond_deadline_5_in", "m_7_in",
     "withinDaysAfterThirtyDayPeriodEnds", 5, True),
    ("cond_deadline_5_out", "m_7_day6",
     "withinDaysAfterThirtyDayPeriodEnds", 5, False),
    ("cond_deadline_5_day0", "m_7_send_day0",
     "withinDaysAfterThirtyDayPeriodEnds", 5, False),
    ("cond_deadline_5_day1", "m_7_day1",
     "withinDaysAfterThirtyDayPeriodEnds", 5, True),
]


def check_lift(ids, failures):
    """The slice lifts exactly the nine claimed rules, each decided
    both ways, with the stated deadline boundaries."""
    if set(CONDS) != set(LIFTED):
        failures.append("CONDS and LIFTED disagree")
    unknown = [rid for rid in CONDS if rid not in ids]
    if unknown:
        failures.append(f"lifted ids not in the block: {unknown}")
    matters = {name: kw for name, kw in MATTERS}
    if len(matters) != len(MATTERS):
        failures.append("duplicate matter names")
    seen = {}
    for name, matter, rid, expected in COND_CASES:
        if rid not in CONDS:
            failures.append(f"{name}: rule {rid} is not lifted")
        if matter not in matters:
            failures.append(f"{name}: unknown matter {matter}")
        seen.setdefault(rid, set()).add(bool(expected))
    for rid in LIFTED:
        if seen.get(rid) != {True, False}:
            failures.append(f"{rid}: not decided both ways")
    # The rule's own condition is the 30-day triggering request.
    # The five-day sending window is decided on its own leaf.
    trigger = {
        "cond_68_7_day30": (30, True),
        "cond_68_7_day31": (31, False),
        "cond_68_7_request_day0": (0, False),
        "cond_68_7_day1": (1, True),
    }
    by_name = {name: (matter, expected) for name, matter, _, expected in COND_CASES}
    for name, (d_info, expected) in trigger.items():
        matter, got = by_name[name]
        kw = matters[matter]
        if kw.get("daysAfterTrusteeInformedCreditor", 0) != d_info:
            failures.append(f"{name}: informing-day count is not {d_info}")
        if bool(got) != expected:
            failures.append(f"{name}: expected {expected}")
    leaves = {name: (matter, ctor, n, expected)
              for name, matter, ctor, n, expected in DEADLINE_CASES}
    for name, (d_info, d_end, ctor, expected) in {
            "cond_deadline_30_in": (30, 5, "withinDaysAfterTrusteeInformed", True),
            "cond_deadline_30_out": (31, 5, "withinDaysAfterTrusteeInformed", False),
            "cond_deadline_30_day0": (0, 5, "withinDaysAfterTrusteeInformed", False),
            "cond_deadline_30_day1": (1, 1, "withinDaysAfterTrusteeInformed", True),
            "cond_deadline_5_in": (30, 5, "withinDaysAfterThirtyDayPeriodEnds", True),
            "cond_deadline_5_out": (30, 6, "withinDaysAfterThirtyDayPeriodEnds", False),
            "cond_deadline_5_day0": (30, 0, "withinDaysAfterThirtyDayPeriodEnds", False),
            "cond_deadline_5_day1": (1, 1, "withinDaysAfterThirtyDayPeriodEnds", True),
            }.items():
        matter, got_ctor, got_n, got = leaves[name]
        kw = matters[matter]
        if kw.get("daysAfterTrusteeInformedCreditor", 0) != d_info:
            failures.append(f"{name}: informing-day count is not {d_info}")
        if kw.get("daysAfterThirtyDayPeriodEnds", 0) != d_end:
            failures.append(f"{name}: period-end day count is not {d_end}")
        if got_ctor != ctor or got_n != (30 if "30" in name else 5):
            failures.append(f"{name}: wrong day-count leaf")
        if bool(got) != expected:
            failures.append(f"{name}: expected {expected}")


def render(rules, labels, definition_ids, path):
    lines = []
    lines.append("-- Generated by tools/rules_bia-surplus-income.py from its "
                 "encoded rule data. Do not edit by hand.")
    lines.append("-- Bankruptcy and Insolvency Act (B-3): rules block "
                 "bia-surplus-income")
    lines.append("-- (s. 68 in full, and the s. 2 definition of the date of "
                 "the bankruptcy).")
    lines.append("-- First lift slice (claim #808): BIA-2-DOB, BIA-68-2-TI,")
    lines.append("-- BIA-68-5.1-b, BIA-68-6, BIA-68-7, BIA-68-10-D, BIA-68-13,")
    lines.append("-- BIA-68-13-a and BIA-68-16 also carry an InsolvencyCond.")
    lines.append("-- On BIA-68-6 and BIA-68-7 the manner of the duty stays")
    lines.append("-- prose: without delay, the prescribed form, and the")
    lines.append("-- five-day sending window. That window is decided on its")
    lines.append("-- own day-count leaf (day 0 out, day 5 in, day 6 out).")
    lines.append("-- The other 19 rules (45 prose condition entries) stay")
    lines.append("-- prose only, recorded as marked debt: BIA-68-1,")
    lines.append("-- BIA-68-2-SI, BIA-68-3, BIA-68-4-a-i, BIA-68-4-a-ii,")
    lines.append("-- BIA-68-4-a-iii, BIA-68-4-b, BIA-68-5, BIA-68-5.1,")
    lines.append("-- BIA-68-5.1-a, BIA-68-8, BIA-68-9, BIA-68-10, BIA-68-11,")
    lines.append("-- BIA-68-12, BIA-68-13-b, BIA-68-14, BIA-68-15, BIA-68-16-S.")
    lines.append("-- Open findings #378, #739 and #740 sit on those debt")
    lines.append("-- rules and are not fixed here.")
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.BiaSurplusIncome")
    lines.append("")
    lines.append("open CaLaw.Rules")
    lines.append("")
    lines.append(f"def sectionLabels : List String := "
                 f"[{', '.join(lean_str(x) for x in labels)}]")
    lines.append("")
    lines.append(f"def definitionIds : List String := "
                 f"[{', '.join(lean_str(x) for x in definition_ids)}]")
    lines.append("")
    names = []
    for r in rules:
        name = "rule_" + r["id"].replace("-", "_").replace(".", "_")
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
                    f"targetEncoded := "
                    f"{'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, "
                    f"note := {lean_str(o['note'])} }},")
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        if r["formula"] is not None:
            lines.append(f"    formula := some "
                         f"({render_expr(r['formula'])}),")
        else:
            lines.append("    formula := none,")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        lines.append(f"    defLinks := [{links}],")
        cond = CONDS.get(r["id"])
        if cond is not None:
            lines.append(f"    insolvencyCond := some ({render_icond(cond)}) }}")
        else:
            lines.append("    insolvencyCond := none }")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append("theorem sections_exist : sectionsExist sectionLabels "
                 "rules = true := by decide")
    lines.append("theorem provisions_match_sections : "
                 "provisionsMatchSections rules = true := by decide")
    lines.append("theorem quotes_present : quotesPresent rules = true "
                 ":= by decide")
    lines.append("theorem overrides_resolve : overridesResolve rules "
                 "= true := by decide")
    lines.append("theorem def_links_resolve : defLinksResolve "
                 "definitionIds rules = true := by decide")
    for i, (rid, target, kind) in enumerate(COMBOS):
        lines.append(f"theorem combo_edge_{i + 1} : edgeExists rules "
                     f"{lean_str(rid)} {lean_str(target)} .{kind} "
                     f"= true := by decide")
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    for name, stmt in INTERACTIONS:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append(COND_EVALUATOR)
    for name, kw in MATTERS:
        lines.append(render_matter(name, kw))
        lines.append("")
    for name, matter, rid, expected in COND_CASES:
        rname = "rule_" + rid.replace("-", "_").replace(".", "_")
        lines.append(f"theorem {name} : insolvencyCondHolds {rname} {matter} = "
                     f"{'true' if expected else 'false'} := by decide")
    for name, matter, ctor, n, expected in DEADLINE_CASES:
        lines.append(
            f"theorem {name} : evalInsolvencyCond {matter} "
            f"(InsolvencyCond.{ctor} {n}) = "
            f"{'true' if expected else 'false'} := by decide")
    lines.append("")
    lines.append("end CaLaw.Rules.BiaSurplusIncome")
    lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))
    return len(lines)


def main():
    cache = json.load(open(CACHE))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(
                f"{r['id']}: section {r['section']} not in the "
                f"structural layer for {CHAPTER}")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section "
                            f"{r['section']}")
            continue
        if r["quote"] not in text:
            failures.append(
                f"{r['id']}: quote is not a verbatim substring of "
                f"s. {r['section']} text")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind "
                                f"{o['kind']}")
            if o["words"] not in text:
                failures.append(
                    f"{r['id']}: override words for target "
                    f"{o['target']} not a verbatim substring of "
                    f"s. {r['section']} text")
            o["targetEncoded"] = (o["kind"] != "deeming"
                                  and o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(
                    f"{r['id']}: defLink {link} is not an encoded "
                    f"definition rule")
        if r["formula"] is not None:
            check_expr(r["formula"], r["id"], failures)
        if r["id"] in CONDS:
            check_icond(CONDS[r["id"]], r["id"], failures)
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) \
                    or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    check_lift(ids, failures)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    print(f"{CHAPTER} bia-surplus-income: {len(rules)} rules, "
          f"{sum(len(r['overrides']) for r in rules)} override edges, "
          f"{sum(len(r['defLinks']) for r in rules)} definition links, "
          f"{len(CONDS)} lifted conditions ({len(COND_CASES)} cond cases, "
          f"{len(DEADLINE_CASES)} deadline cases), "
          f"rendered BiaSurplusIncome.lean")
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print("all quote, override-words, section, defLink, formula and cond "
          "checks pass")


if __name__ == "__main__":
    main()
