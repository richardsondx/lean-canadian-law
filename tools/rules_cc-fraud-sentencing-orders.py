#!/usr/bin/env python3
"""Check and render Criminal Code Part X, cc-fraud-sentencing-orders.

Retained claim #1671 (Ref #976), parent statement hash stmt-464bad8c.
Approved first child of eight disjoint children under Steward's sizing
decision on #1671 (comment 7854046100).

Scope: Criminal Code (C-46) Part X, s. 379, s. 380(2) (extending pilot-cc
s. 380(1), (1)(a), (1)(b) and (1.1)), ss. 380.1, 380.2 and 381, plus
ss. 380.3–380.4 repeal history and S.C. 2015, c. 13, ss. 38–39 transitional
savings.

Golden cases were fixed before drafting:
  1. Part X definition of goods (s. 379).
  2. Affecting public market price indictable offence (s. 380(2)).
  3. Aggravating circumstances under s. 380.1(1) vs narrower > $1,000,000
     threshold under s. 380.1(1.1) (strictly greater than $1,000,000;
     ss. 382, 382.1 or 400 only, excluding s. 380).
  4. Non-mitigating factors prohibition (s. 380.1(2)) and record duty
     (s. 380.1(3)).
  5. Prohibition order predicate under s. 380.2(1) reaching s. 380(1)
     convictions and s. 730 conditional discharges on a probation order,
     with distinct duration (380.2(2)), appearance and variation
     (380.2(3)), and hybrid penalty branches (380.2(4)(a)-(b)).
  6. Repeal of ss. 380.3 and 380.4 (S.C. 2015, c. 13, s. 11) and the two
     narrow transitional savings in S.C. 2015, c. 13, ss. 38 and 39.
  7. Using mails to defraud hybrid penalty branches (s. 381(a)-(b)).

Corrective cases added after Steward's changes request on PR #1681
(review 6419408942):
  8-11. Separate pre-repeal and on-repeal boundary cases for the
        s. 38 (requests made) and s. 39 (statements filed) savings.
  12. Current, narrower s. 380.1(1.1) distinguished from the 2004
        predecessor, former s. 380.1(1)(a), across the s. 380 route and
        the listed offences at and above the strict threshold.
  13. Current s. 380(2) penalty text operative by September 15, 2004.

Corrective cases added after Steward's corrective reread on PR #1681
(review 6424429665):
  14-15. Paired substitute-court cases under s. 380.2(3): an equivalent
        court in the same province where the court that made the order
        is unable to act (eligible), and such a court where the court
        that made the order is still able to act (not eligible).
"""

from collections import Counter
import hashlib
import json
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

from accounting import norm, packet_element

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-fraud-sentencing-orders"
MODULE = "CcFraudSentencingOrders"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("379", "380", "380.1", "380.2", "380.3", "380.4", "381")
CLAIM = 1671
PARENT_HASH = "stmt-464bad8c"
CHILD_HASH = "stmt-072ffc30"

# Full SHA-256 of the pinned bilingual sources (laws-lois-xml 855cdfc6...).
SOURCE_SHA256 = {
    "eng/acts/C-46.xml": "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
    "fra/lois/C-46.xml": "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
    "annual-statutes-lois-annuelles/en/2015/2015-c13_E.xml": "34037195e61043102bbb3120560914e2b2e5566b8834a0baa82f99351df1afeb",
    "annual-statutes-lois-annuelles/fr/2015/2015-c13_F.XML": "281b3476d9817598a58a3b401ff57ddb4c4c4de8d9c38ed45cb54a30651429cd",
}

# Operative words of the transitional savings, S.C. 2015, c. 13, ss. 38-39.
SAVING_WORDS = {
    "en": {
        "38": "Section 380.3 of the Act, as that section read immediately before the day on which section 11 of this Act comes into force, continues to apply in respect of requests for restitution made to the court under that section 380.3 before that day.",
        "39": "Section 380.4 of the Act, as that section read immediately before the day on which section 11 of this Act comes into force, continues to apply in respect of statements filed with the court under that section 380.4 before that day.",
        "11": "Sections 380.3 and 380.4 of the Act are repealed.",
    },
    "fr": {
        "38": "L’article 380.3 de la même loi, dans sa version antérieure à la date d’entrée en vigueur de l’article 11 de la présente loi, continue de s’appliquer à l’égard des demandes de dédommagement faites au tribunal au titre de cet article 380.3 avant cette date.",
        "39": "L’article 380.4 de la même loi, dans sa version antérieure à la date d’entrée en vigueur de l’article 11 de la présente loi, continue de s’appliquer à l’égard des déclarations déposées auprès du tribunal au titre de cet article 380.4 avant cette date.",
        "11": "Les articles 380.3 et 380.4 de la même loi sont abrogés.",
    },
}
# Anchors from the operative saving words that each saving record must carry.
SAVING_ANCHORS = {
    "CC-380.3-SAVING": ("as that section read immediately before the day on which section 11 of that Act comes into force",
                         "requests for restitution made to the court under that section 380.3 before that day",
                         "demandes de dédommagement faites au tribunal au titre de cet article 380.3 avant cette date"),
    "CC-380.4-SAVING": ("as that section read immediately before the day on which section 11 of that Act comes into force",
                         "statements filed with the court under that section 380.4 before that day",
                         "déclarations déposées auprès du tribunal au titre de cet article 380.4 avant cette date"),
}
FR_LABEL = {"a": "a)", "b": "b)"}


def labels(el):
    """Ordered structural labels under a section, ignoring historical notes."""
    out = []
    for child in el:
        if child.tag in ("HistoricalNote", "HistoricalNoteSubItem"):
            continue
        if child.tag == "Label" and child.text:
            out.append(child.text.strip().strip("()"))
        out.extend(labels(child))
    return out


def rule(suffix, provision, kind, actor, statement, quote,
         conditions=(), overrides=(), links=(), amounts=()):
    section = provision.split("(")[0]
    return {
        "id": f"CC-{suffix}",
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "formula": None,
        "amounts": [list(a) for a in amounts],
        "defLinks": list(links),
    }


def edge(kind, target, words, note=""):
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }


COURT = "the sentencing court"
TRIAL_COURT = "the court determining guilt or imposing punishment"
PROHIB_COURT = "the court that sentences or discharges the offender"
VARY_COURT = "the court that made the prohibition order or, if unable to act, another court of equivalent jurisdiction in the same province"
# Subsection 380.2(3) court condition, shared by CC-380.2-3-APPEAR and
# CC-380.2-3-VARY (Steward corrective reread on PR #1681, review 6424429665).
COURT_380_2_3 = (
    "A prohibition order was made under section 380.2, and the court acting on the application is either "
    "the court that made that order (French: 'Le tribunal qui rend l’ordonnance') or, where the court that made it is for any reason "
    "unable to act, another court of equivalent jurisdiction in the same province (French: 'tout autre tribunal ayant une compétence "
    "équivalente dans la même province')."
)
S380_1_OFFENCES = "The court is imposing a sentence for an offence referred to in section 380, 382, 382.1 or 400."

GOLDEN = [
    {
        "id": "part_x_goods_definition",
        "facts": "A question arises under Part X of the Criminal Code as to whether an item that is the subject of trade or commerce constitutes 'goods' (French: 'marchandises').",
        "expected": "Under section 379, anything that is the subject of trade or commerce is 'goods' for the purposes of Part X.",
        "rules": ["CC-379"],
    },
    {
        "id": "public_market_price_manipulation",
        "facts": "An accused, by deceit with intent to defraud, affects the public market price of shares offered for sale to the public, even though the deceit is not a false pretence under section 361.",
        "expected": "Under subsection 380(2), the accused is guilty of an indictable offence and liable to imprisonment for a term not exceeding 14 years.",
        "rules": ["CC-380-2"],
    },
    {
        "id": "million_dollar_strict_threshold_and_narrow_scope",
        "facts": "A court sentences an offender for a section 382 market-manipulation fraud whose value was exactly $1,000,000, and separately sentences another offender for a section 400 false-prospectus fraud whose value was $1,000,001.",
        "expected": "Subsection 380.1(1.1) applies only to sections 382, 382.1 and 400 (not section 380) and requires a value strictly exceeding $1,000,000: $1,000,000 does not trigger the statutory aggravator, whereas $1,000,001 does.",
        "rules": ["CC-380.1-1.1"],
    },
    {
        "id": "non_mitigating_reputation_and_record_duty",
        "facts": "An offender convicted under section 380 asks the sentencing court to treat their high community standing and professional employment skills as mitigating factors, although those skills and reputation were used to commit the fraud.",
        "expected": "Under subsection 380.1(2), the court must not consider employment, employment skills, or community status or reputation as mitigating circumstances where they were relevant to, contributed to, or were used in committing the offence; under subsection 380.1(3), the court must cause the aggravating and mitigating circumstances taken into account to be stated in the record.",
        "rules": ["CC-380.1-2", "CC-380.1-3"],
    },
    {
        "id": "prohibition_order_discharge_predicate_and_variation",
        "facts": "An offender is conditionally discharged on the conditions prescribed in a probation order under section 730 for a subsection 380(1) fraud offence. The court imposes a 10-year prohibition order barring employment or volunteering involving authority over another person's real property, money or valuable security; later, the offender applies to vary its conditions due to changed circumstances.",
        "expected": "Subsection 380.2(1) reaches subsection 380(1) offences including a section 730 conditional discharge on a probation order (unlike section 380.1, it does not reach sections 382, 382.1, 400 or subsection 380(2)). Duration is governed distinctly by subsection 380.2(2), and appearance and variation for changed circumstances are governed distinctly by subsection 380.2(3).",
        "rules": ["CC-380.2-1", "CC-380.2-2", "CC-380.2-3-APPEAR", "CC-380.2-3-VARY"],
    },
    {
        "id": "repealed_380_3_and_380_4_transitional_savings",
        "facts": "A prosecutor asks a court in 2026 to apply section 380.3 or section 380.4 as a current sentencing power to a newly made restitution request and newly filed community impact statement.",
        "expected": "Sections 380.3 and 380.4 were repealed by S.C. 2015, c. 13, s. 11 and are not general current powers. Under S.C. 2015, c. 13, ss. 38 and 39, former section 380.3 continues to apply only to restitution requests made to the court under section 380.3 before s. 11 came into force (July 23, 2015), and former section 380.4 continues to apply only to community impact statements filed with the court under section 380.4 before that date.",
        "rules": ["CC-380.3-SAVING", "CC-380.4-SAVING"],
    },
    {
        "id": "using_mails_to_defraud_hybrid",
        "facts": "A person uses the mails to transmit circulars concerning a scheme devised to deceive the public and is prosecuted by indictment.",
        "expected": "Under paragraph 381(a), the person is guilty of an indictable offence and liable to imprisonment for a term of not more than two years (with summary conviction as the alternative under paragraph 381(b)).",
        "rules": ["CC-381-A", "CC-381-B"],
    },
    {
        "id": "saving_380_3_pre_repeal_boundary",
        "facts": "On the day before section 11 of S.C. 2015, c. 13 came into force, a victim makes a request for restitution to the court under section 380.3.",
        "expected": "Before the repeal day, section 380.3 is itself in force, so the request is governed by section 380.3 as operative law. The request is also made before the day section 11 comes into force, so it falls within S.C. 2015, c. 13, s. 38, under which section 380.3, as it read immediately before that day, continues to apply to it after the repeal.",
        "rules": ["CC-380.3-SAVING"],
    },
    {
        "id": "saving_380_3_on_repeal_boundary",
        "facts": "On the day section 11 of S.C. 2015, c. 13 comes into force, a victim makes a request for restitution to the court, and separately a request made to the court under section 380.3 before that day remains to be dealt with.",
        "expected": "On the repeal day, section 380.3 stands repealed. Under S.C. 2015, c. 13, s. 38, section 380.3 as it read immediately before that day continues to apply only in respect of requests for restitution made to the court under that section 380.3 before that day; a request made on the repeal day is not made before that day and is not within the saving.",
        "rules": ["CC-380.3-SAVING"],
    },
    {
        "id": "saving_380_4_pre_repeal_boundary",
        "facts": "On the day before section 11 of S.C. 2015, c. 13 came into force, a community impact statement is filed with the court under section 380.4.",
        "expected": "Before the repeal day, section 380.4 is itself in force, so the statement is governed by section 380.4 as operative law. The statement is also filed before the day section 11 comes into force, so it falls within S.C. 2015, c. 13, s. 39, under which section 380.4, as it read immediately before that day, continues to apply to it after the repeal.",
        "rules": ["CC-380.4-SAVING"],
    },
    {
        "id": "saving_380_4_on_repeal_boundary",
        "facts": "On the day section 11 of S.C. 2015, c. 13 comes into force, a community impact statement is filed with the court, and separately a statement filed with the court under section 380.4 before that day remains to be considered.",
        "expected": "On the repeal day, section 380.4 stands repealed. Under S.C. 2015, c. 13, s. 39, section 380.4 as it read immediately before that day continues to apply only in respect of statements filed with the court under that section 380.4 before that day; a statement filed on the repeal day is not filed before that day and is not within the saving.",
        "rules": ["CC-380.4-SAVING"],
    },
    {
        "id": "current_380_1_1_1_versus_2004_predecessor_threshold_routes",
        "facts": "A court imposes sentences for three frauds, each with a value of $1,000,001: one under section 380, one under section 382 and one under section 400. A fourth sentence is imposed under section 382.1 for a fraud whose value was exactly $1,000,000.",
        "expected": "Current subsection 380.1(1.1) is narrower than its 2004 predecessor. From September 15, 2004 to October 31, 2011, former paragraph 380.1(1)(a), 'the value of the fraud committed exceeded one million dollars', applied to offences referred to in sections 380, 382, 382.1 and 400. Since November 1, 2011, subsection 380.1(1.1) applies only to offences referred to in section 382, 382.1 or 400. The section 380 sentence of $1,000,001 is therefore outside subsection 380.1(1.1), although the same value would have met former paragraph 380.1(1)(a); the aggravating circumstances of subsection 380.1(1) still apply to it. The section 382 and section 400 sentences of $1,000,001 are above the strict threshold and engage subsection 380.1(1.1). The section 382.1 sentence of exactly $1,000,000 is at, not above, the threshold ('exceeded one million dollars'; French: 'une valeur supérieure à un million de dollars') and does not engage it.",
        "rules": ["CC-380.1-1.1", "CC-380.1-1"],
    },
    {
        "id": "public_market_price_penalty_text_operative_2004",
        "facts": "An accused affects the public market price of shares offered for sale to the public, by deceit and with intent to defraud, in conduct occurring on September 15, 2004.",
        "expected": "The current subsection 380(2) text, making the accused guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years, appears in the archived version of section 380 in force from September 15, 2004 to October 31, 2011, as replaced by S.C. 2004, c. 3, s. 2(2). The section 380 inforce-start-date of November 1, 2011 in the pinned XML is the start of the later version that added subsection 380(1.1); it is not the first date of the current subsection 380(2) text.",
        "rules": ["CC-380-2"],
    },
    {
        "id": "substitute_court_eligible_original_unable_to_act",
        "facts": "A court made a section 380.2 prohibition order against an offender. That court is for a reason unable to act. The offender, or separately the prosecutor, applies under subsection 380.2(3) to another court of equivalent jurisdiction in the same province to have the offender required to appear, and, after a hearing of the parties, to have the conditions of the order varied because of changed circumstances.",
        "expected": "Subsection 380.2(3) gives its powers to 'A court that makes an order of prohibition or, if the court is for any reason unable to act, another court of equivalent jurisdiction in the same province' (French: 'Le tribunal qui rend l\u2019ordonnance ou, s\u2019il est pour quelque raison dans l\u2019impossibilit\u00e9 d\u2019agir, tout autre tribunal ayant une comp\u00e9tence \u00e9quivalente dans la m\u00eame province'). A prohibition order was made, and although the equivalent court did not make it, the court that made it is unable to act, so the equivalent court meets the disjunctive court condition of CC-380.2-3-APPEAR and, on the application of the offender or the prosecutor, may require the offender to appear before it at any time. After hearing the parties, the same equivalent court may vary the conditions prescribed in the order if, in its opinion, the variation is desirable because of changed circumstances, under CC-380.2-3-VARY.",
        "rules": ["CC-380.2-3-APPEAR", "CC-380.2-3-VARY"],
    },
    {
        "id": "substitute_court_ineligible_original_able_to_act",
        "facts": "A court made a section 380.2 prohibition order against an offender, and that court is able to act. The offender, or separately the prosecutor, applies under subsection 380.2(3) to another court of equivalent jurisdiction in the same province to have the offender required to appear, and, after a hearing of the parties, to have the conditions of the order varied because of changed circumstances.",
        "expected": "A prohibition order was made, but the equivalent court in the same province did not make it, and the court that made it is able to act, so the 'unable to act' branch of subsection 380.2(3) (French: 's\u2019il est pour quelque raison dans l\u2019impossibilit\u00e9 d\u2019agir') is not met. The equivalent court does not meet the disjunctive court condition of CC-380.2-3-APPEAR or of CC-380.2-3-VARY, and neither the appearance power nor the post-hearing variation power is available to it on this application; the application lies to the court that made the order.",
        "rules": ["CC-380.2-3-APPEAR", "CC-380.2-3-VARY"],
    },
]

DATA = [
    # --- Section 379: Part X definition of goods ---
    rule(
        "379", "379", "definition", "the Act",
        "In Part X of the Criminal Code, 'goods' (French: 'marchandises') means anything that is the subject of trade or commerce.",
        "goods means anything that is the subject of trade or commerce",
        conditions=("The term is used in Part X of the Criminal Code.",),
    ),

    # --- Section 380(2): Affecting public market (extending pilot-cc s. 380(1), (1.1)) ---
    rule(
        "380-2", "380(2)", "penalty", TRIAL_COURT,
        "Every one who, by deceit, falsehood or other fraudulent means, whether or not it is a false pretence within the meaning of the Criminal Code, with intent to defraud, affects the public market price of stocks, shares, merchandise or anything offered for sale to the public is guilty of an indictable offence and liable to imprisonment for a term not exceeding 14 years. The French text uses the Part X term ‘marchandises’ defined in section 379. English subsection 380(2) uses ‘merchandise’, while section 379 defines ‘goods’. The link records the French dependency and leaves the effect of any difference in reach open.",
        "affects the public market price of stocks, shares, merchandise or anything that is offered for sale to the public is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years",
        conditions=(
            "The accused acts by deceit, falsehood or other fraudulent means, whether or not it is a false pretence within the meaning of the Criminal Code.",
            "The accused acts with intent to defraud.",
            "The conduct affects the public market price of stocks, shares, merchandise or anything offered for sale to the public.",
        ),
        links=("CC-2-PERSON", "CC-361-1", "CC-379"),
        amounts=(("maxImprisonmentYears", 14, 1),),
    ),

    # --- Section 380.1: Sentencing — aggravating circumstances, non-mitigating factors, record ---
    rule(
        "380.1-1", "380.1(1)", "saving", COURT,
        "Without limiting the generality of section 718.2, when imposing a sentence for an offence under section 380, 382, 382.1 or 400, the mandatory aggravating circumstances in paragraphs 380.1(1)(a) to (f) apply alongside the general sentencing principles of section 718.2 (French frames paragraphs (a) to (f) declaratively as constituting aggravating circumstances).",
        "Without limiting the generality of section 718.2, where a court imposes a sentence for an offence referred to in section 380, 382, 382.1 or 400, it shall consider the following as aggravating circumstances:",
        conditions=(S380_1_OFFENCES,),
        overrides=(
            edge(
                "forGreaterCertainty",
                "718.2",
                "Without limiting the generality of section 718.2",
                "Preserves the full generality of section 718.2 sentencing principles alongside the specific aggravating circumstances in subsection 380.1(1).",
            ),
        ),
    ),
    rule(
        "380.1-1-A", "380.1(1)(a)", "duty", COURT,
        "When imposing a sentence for an offence under section 380, 382, 382.1 or 400, the court must consider as an aggravating circumstance that the magnitude, complexity, duration or degree of planning of the fraud committed was significant (French: 'l'ampleur, la complexité, la durée ou le niveau de planification de la fraude commise est important').",
        "the magnitude, complexity, duration or degree of planning of the fraud committed was significant",
        conditions=(
            S380_1_OFFENCES,
            "The magnitude, complexity, duration or degree of planning of the fraud committed was significant.",
        ),
    ),
    rule(
        "380.1-1-B", "380.1(1)(b)", "duty", COURT,
        "When imposing a sentence for an offence under section 380, 382, 382.1 or 400, the court must consider as an aggravating circumstance that the offence adversely affected, or had the potential to adversely affect, the stability of the Canadian economy or financial system or any financial market in Canada or investor confidence in such a financial market.",
        "the offence adversely affected, or had the potential to adversely affect, the stability of the Canadian economy or financial system or any financial market in Canada or investor confidence in such a financial market",
        conditions=(
            S380_1_OFFENCES,
            "The offence adversely affected, or had the potential to adversely affect, the stability of the Canadian economy or financial system or any financial market in Canada, or investor confidence in such a financial market.",
        ),
    ),
    rule(
        "380.1-1-C", "380.1(1)(c)", "duty", COURT,
        "When imposing a sentence for an offence under section 380, 382, 382.1 or 400, the court must consider as an aggravating circumstance that the offence involved a large number of victims (French specifies 'a causé des dommages à un nombre élevé de victimes', i.e. caused harm or damage to a large number of victims).",
        "the offence involved a large number of victims",
        conditions=(
            S380_1_OFFENCES,
            "The offence involved a large number of victims (French: caused harm or damage to a large number of victims).",
        ),
        links=("CC-2-VICTIM",),
    ),
    rule(
        "380.1-1-C1", "380.1(1)(c.1)", "duty", COURT,
        "When imposing a sentence for an offence under section 380, 382, 382.1 or 400, the court must consider as an aggravating circumstance that the offence had a significant impact on the victims given their personal circumstances, including their age, health and financial situation (French: 'a entraîné des conséquences importantes pour les victimes étant donné la situation personnelle de celles-ci, notamment leur âge, leur état de santé et leur situation financière').",
        "the offence had a significant impact on the victims given their personal circumstances including their age, health and financial situation",
        conditions=(
            S380_1_OFFENCES,
            "The offence had a significant impact on the victims given their personal circumstances, including their age, health and financial situation.",
        ),
        links=("CC-2-VICTIM",),
    ),
    rule(
        "380.1-1-D", "380.1(1)(d)", "duty", COURT,
        "When imposing a sentence for an offence under section 380, 382, 382.1 or 400, the court must consider as an aggravating circumstance that, in committing the offence, the offender took advantage of the high regard in which the offender was held in the community (French specifies 'a indûment tiré parti de la réputation d'intégrité dont il jouissait dans la collectivité', i.e. unduly took advantage of their reputation for integrity in the community).",
        "in committing the offence, the offender took advantage of the high regard in which the offender was held in the community",
        conditions=(
            S380_1_OFFENCES,
            "In committing the offence, the offender took advantage of the high regard in which the offender was held in the community (French: unduly took advantage of their reputation for integrity in the community).",
        ),
        links=("CC-2-OFFENDER",),
    ),
    rule(
        "380.1-1-E", "380.1(1)(e)", "duty", COURT,
        "When imposing a sentence for an offence under section 380, 382, 382.1 or 400, the court must consider as an aggravating circumstance that the offender did not comply with a licensing requirement or professional standard normally applicable to the activity or conduct forming the subject-matter of the offence (French: 'exigence d'un permis ou d'une licence, ou à une norme de conduite professionnelle... à l'origine de la fraude').",
        "the offender did not comply with a licensing requirement, or professional standard, that is normally applicable to the activity or conduct that forms the subject-matter of the offence",
        conditions=(
            S380_1_OFFENCES,
            "The offender did not comply with a licensing requirement or professional standard normally applicable to the activity or conduct forming the subject-matter of the offence (French: at the origin of the fraud).",
        ),
        links=("CC-2-OFFENDER",),
    ),
    rule(
        "380.1-1-F", "380.1(1)(f)", "duty", COURT,
        "When imposing a sentence for an offence under section 380, 382, 382.1 or 400, the court must consider as an aggravating circumstance that the offender concealed or destroyed records related to the fraud or to the disbursement of the proceeds of the fraud.",
        "the offender concealed or destroyed records related to the fraud or to the disbursement of the proceeds of the fraud",
        conditions=(
            S380_1_OFFENCES,
            "The offender concealed or destroyed records related to the fraud or to the disbursement of the proceeds of the fraud.",
        ),
        links=("CC-2-OFFENDER",),
    ),
    rule(
        "380.1-1.1", "380.1(1.1)", "duty", COURT,
        "Without limiting the generality of section 718.2, when imposing a sentence for an offence referred to in section 382, 382.1 or 400 (narrower than subsection 380.1(1), excluding section 380), the court must also consider as an aggravating circumstance that the value of the fraud committed strictly exceeded $1,000,000 (French: 'ait une valeur supérieure à un million de dollars', framed declaratively as constituting an aggravating circumstance).",
        "when a court imposes a sentence for an offence referred to in section 382, 382.1 or 400, it shall also consider as an aggravating circumstance the fact that the value of the fraud committed exceeded one million dollars",
        conditions=(
            "The court is imposing a sentence for an offence referred to in section 382, 382.1 or 400 (excluding section 380).",
            "The value of the fraud committed strictly exceeds $1,000,000 (greater than, not equal to, one million dollars).",
        ),
        overrides=(
            edge(
                "forGreaterCertainty",
                "718.2",
                "Without limiting the generality of section 718.2",
                "Preserves the full generality of section 718.2 sentencing principles alongside the strictly-over-$1,000,000 aggravating circumstance for ss. 382, 382.1 and 400.",
            ),
        ),
        amounts=(("fraudValueThresholdDollars", 1000000, 1),),
    ),
    rule(
        "380.1-2", "380.1(2)", "prohibition", COURT,
        "When imposing a sentence for an offence referred to in section 380, 382, 382.1 or 400, the court must not consider as mitigating circumstances the offender's employment, employment skills, or status or reputation in the community if those circumstances were relevant to, contributed to, or were used in the commission of the offence.",
        "it shall not consider as mitigating circumstances the offender’s employment, employment skills or status or reputation in the community if those circumstances were relevant to, contributed to, or were used in the commission of the offence",
        conditions=(
            S380_1_OFFENCES,
            "The offender's employment, employment skills, or status or reputation in the community was relevant to, contributed to, or was used in the commission of the offence.",
        ),
        links=("CC-2-OFFENDER",),
    ),
    rule(
        "380.1-3", "380.1(3)", "duty", COURT,
        "The court must cause to be stated in the record of proceedings the aggravating and mitigating circumstances it took into account when determining the sentence (French: 'les circonstances aggravantes ou atténuantes qui ont été prises en compte pour déterminer la peine').",
        "The court shall cause to be stated in the record the aggravating and mitigating circumstances it took into account when determining the sentence",
        conditions=(
            "The court took aggravating or mitigating circumstances into account when determining the sentence (subsection 380.1(3) concerns the circumstances actually taken into account; it does not require that the sentence was determined under section 380.1).",
        ),
    ),

    # --- Section 380.2: Prohibition order (predicate, scope, duration, appearance, variation, penalty) ---
    rule(
        "380.2-1", "380.2(1)", "power", PROHIB_COURT,
        "When an offender is convicted, or is discharged on the conditions prescribed in a probation order under section 730, of an offence referred to in subsection 380(1) (distinct narrower predicate reaching subsection 380(1) only, including the section 730 conditional-discharge route), the court may make an order, cumulatively with — that is, in addition to — any other punishment that may be imposed for that offence or any other condition prescribed in the order of discharge, whether or not any such other punishment is imposed or any such other discharge condition is prescribed, and subject to the conditions or exemptions it directs, prohibiting the offender from seeking, obtaining or continuing any employment, or becoming or being a volunteer in any capacity, that involves having authority over the real property, money or valuable security of another person (French: 'exerce ou exercerait un pouvoir sur les biens immeubles, l'argent ou les valeurs d'autrui').",
        "may make, subject to the conditions or exemptions that the court directs, an order prohibiting the offender from seeking, obtaining or continuing any employment, or becoming or being a volunteer in any capacity, that involves having authority over the real property, money or valuable security of another person",
        conditions=(
            "The offender is convicted, or is discharged on the conditions prescribed in a probation order under section 730, of an offence referred to in subsection 380(1).",
            "The prohibited employment or volunteer capacity involves having authority (French: exercising or potentially exercising authority) over the real property, money or valuable security of another person.",
        ),
        overrides=(
            edge(
                "subjectTo",
                "court-directed conditions or exemptions in the prohibition order",
                "subject to the conditions or exemptions that the court directs",
                "The scope of the prohibition order is subject to any conditions or exemptions directed by the sentencing or discharging court.",
            ),
        ),
        links=("CC-2-OFFENDER", "CC-2-PERSON", "CC-2-PROP", "CC-2-VS"),
    ),
    rule(
        "380.2-2", "380.2(2)", "power", PROHIB_COURT,
        "The court may impose a section 380.2 prohibition order for any period that it considers appropriate, including any period to which the offender is sentenced to imprisonment.",
        "The prohibition may be for any period that the court considers appropriate, including any period to which the offender is sentenced to imprisonment",
        conditions=(
            "The court is making a prohibition order under subsection 380.2(1).",
        ),
        links=("CC-2-OFFENDER",),
    ),
    rule(
        "380.2-3-APPEAR", "380.2(3)", "power", VARY_COURT,
        "On application of the offender or the prosecutor, the court that made the prohibition order—or, if that court is for any reason unable to act, another court of equivalent jurisdiction in the same province—may require the offender to appear before it at any time. This appearance power is scoped separately from the post-hearing power to vary the conditions of the order. Subsection 380.2(3) refers to the court that makes the order (French: 'Le tribunal qui rend l'ordonnance'); neither text states a separate requirement that the order is in force, so whether the power reaches an order whose period has expired is reserved.",
        "may, on application of the offender or the prosecutor, require the offender to appear before it at any time",
        conditions=(
            COURT_380_2_3,
            "The offender or the prosecutor applies to that court.",
        ),
        links=("CC-2-OFFENDER", "CC-2-PROSECUTOR"),
    ),
    rule(
        "380.2-3-VARY", "380.2(3)", "power", VARY_COURT,
        "After hearing the parties following an application under subsection 380.2(3), the court that made the prohibition order (or another court of equivalent jurisdiction in the same province if it is unable to act) may vary the conditions prescribed in the order if, in the court's opinion, the variation is desirable because of changed circumstances. This post-hearing variation power is scoped separately from the power to require the offender to appear.",
        "after hearing the parties, that court may vary the conditions prescribed in the order if, in the opinion of the court, the variation is desirable because of changed circumstances",
        conditions=(
            COURT_380_2_3,
            "An application under subsection 380.2(3) has been made by the offender or the prosecutor to the court acting on the application.",
            "The court has heard the parties.",
            "In the opinion of the court, varying the prescribed conditions is desirable because of changed circumstances.",
        ),
        links=("CC-2-OFFENDER", "CC-2-PROSECUTOR"),
    ),
    rule(
        "380.2-4-A", "380.2(4)(a)", "penalty", TRIAL_COURT,
        "Every person who is bound by a section 380.2 order of prohibition and does not comply with it is guilty of an indictable offence and liable to imprisonment for a term not exceeding two years.",
        "an indictable offence and is liable to imprisonment for a term not exceeding two years",
        conditions=(
            "The person is bound by an order of prohibition made under section 380.2.",
            "The person does not comply with the order.",
            "The offence is prosecuted by indictment.",
        ),
        links=("CC-2-PERSON",),
        amounts=(("maxImprisonmentYears", 2, 1),),
    ),
    rule(
        "380.2-4-B", "380.2(4)(b)", "penalty", TRIAL_COURT,
        "Every person who is bound by a section 380.2 order of prohibition and does not comply with it is guilty of an offence punishable on summary conviction.",
        "an offence punishable on summary conviction",
        conditions=(
            "The person is bound by an order of prohibition made under section 380.2.",
            "The person does not comply with the order.",
            "The offence is prosecuted on summary conviction.",
        ),
        links=("CC-2-PERSON",),
    ),

    # --- Sections 380.3 and 380.4: Repealed by S.C. 2015, c. 13, s. 11; transitional savings in ss. 38–39 ---
    rule(
        "380.3-SAVING", "380.3", "saving", COURT,
        "Under the transitional provision in S.C. 2015, c. 13, s. 38 ('Restitution requests — section 380.3'), section 380.3 of the Act, as that section read immediately before the day on which section 11 of that Act comes into force, continues to apply in respect of requests for restitution made to the court under that section 380.3 before that day (French: 'continue de s'appliquer à l'égard des demandes de dédommagement faites au tribunal au titre de cet article 380.3 avant cette date'). Section 11 of S.C. 2015, c. 13 repealed sections 380.3 and 380.4; the repeal markers in the consolidated Criminal Code ('Repealed, 2015, c. 13, s. 11'; French: '[Abrogé, 2015, ch. 13, art. 11]') supply the repeal evidence, and section 380.3 is not a general current power.",
        "Repealed, 2015, c. 13, s. 11",
        conditions=(
            "A request for restitution was made to the court under section 380.3 before the day on which section 11 of S.C. 2015, c. 13 came into force (the consolidated repeal markers carry inforce-start-date July 23, 2015).",
            "The saved text is section 380.3 as it read immediately before that day; the saving confers no general current power for requests made on or after that day.",
        ),
        overrides=(
            edge(
                "exception",
                "S.C. 2015, c. 13, s. 11 repeal of section 380.3",
                "Repealed, 2015, c. 13, s. 11",
                "Transitional saving in S.C. 2015, c. 13, s. 38 carves out only restitution requests made to the court under s. 380.3 before s. 11 came into force.",
            ),
        ),
    ),
    rule(
        "380.4-SAVING", "380.4", "saving", COURT,
        "Under the transitional provision in S.C. 2015, c. 13, s. 39 ('Community impact statements — section 380.4'), section 380.4 of the Act, as that section read immediately before the day on which section 11 of that Act comes into force, continues to apply in respect of statements filed with the court under that section 380.4 before that day (French: 'continue de s'appliquer à l'égard des déclarations déposées auprès du tribunal au titre de cet article 380.4 avant cette date'). Section 11 of S.C. 2015, c. 13 repealed sections 380.3 and 380.4; the repeal markers in the consolidated Criminal Code ('Repealed, 2015, c. 13, s. 11'; French: '[Abrogé, 2015, ch. 13, art. 11]') supply the repeal evidence, and section 380.4 is not a general current power.",
        "Repealed, 2015, c. 13, s. 11",
        conditions=(
            "A statement was filed with the court under section 380.4 before the day on which section 11 of S.C. 2015, c. 13 came into force (the consolidated repeal markers carry inforce-start-date July 23, 2015).",
            "The saved text is section 380.4 as it read immediately before that day; the saving confers no general current power for statements filed on or after that day.",
        ),
        overrides=(
            edge(
                "exception",
                "S.C. 2015, c. 13, s. 11 repeal of section 380.4",
                "Repealed, 2015, c. 13, s. 11",
                "Transitional saving in S.C. 2015, c. 13, s. 39 carves out only community impact statements filed with the court under s. 380.4 before s. 11 came into force.",
            ),
        ),
    ),

    # --- Section 381: Using mails to defraud ---
    rule(
        "381-A", "381(a)", "penalty", TRIAL_COURT,
        "Every person who makes use of the mails for the purpose of transmitting or delivering letters or circulars concerning schemes devised or intended to deceive or defraud the public, or for the purpose of obtaining money under false pretences, is guilty of an indictable offence and liable to imprisonment for a term of not more than two years.",
        "an indictable offence and liable to imprisonment for a term of not more than two years",
        conditions=(
            "The person makes use of the mails.",
            "The purpose is transmitting or delivering letters or circulars concerning schemes devised or intended to deceive or defraud the public, or obtaining money under false pretences.",
            "The offence is prosecuted by indictment.",
        ),
        links=("CC-2-PERSON", "CC-361-1"),
        amounts=(("maxImprisonmentYears", 2, 1),),
    ),
    rule(
        "381-B", "381(b)", "penalty", TRIAL_COURT,
        "Every person who makes use of the mails for the purpose of transmitting or delivering letters or circulars concerning schemes devised or intended to deceive or defraud the public, or for the purpose of obtaining money under false pretences, is guilty of an offence punishable on summary conviction.",
        "an offence punishable on summary conviction",
        conditions=(
            "The person makes use of the mails.",
            "The purpose is transmitting or delivering letters or circulars concerning schemes devised or intended to deceive or defraud the public, or obtaining money under false pretences.",
            "The offence is prosecuted on summary conviction.",
        ),
        links=("CC-2-PERSON", "CC-361-1"),
    ),
]

COMBOS = [
    ("CC-380.1-1", "718.2", "forGreaterCertainty"),
    ("CC-380.1-1.1", "718.2", "forGreaterCertainty"),
    ("CC-380.2-1", "court-directed conditions or exemptions in the prohibition order", "subjectTo"),
    ("CC-380.3-SAVING", "S.C. 2015, c. 13, s. 11 repeal of section 380.3", "exception"),
    ("CC-380.4-SAVING", "S.C. 2015, c. 13, s. 11 repeal of section 380.4", "exception"),
]

# External encoded definitions + local CC-379 (8 defined terms total)
DEFS = {
    "CC-379": "rule_CC_379.id",
    "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
    "CC-2-PROSECUTOR": "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id",
    "CC-2-OFFENDER": "CcJuryPriorConvictionsJurisdiction.rule_CC_2_OFFENDER.id",
    "CC-2-VICTIM": "FoundationsGeneral.rule_CC_2_VICTIM.id",
    "CC-2-PROP": "FoundationsGeneral.rule_CC_2_PROP.id",
    "CC-2-VS": "FoundationsGeneral.rule_CC_2_VS.id",
    "CC-361-1": "FalsePretences.rule_CC_361_1.id",
}

IMPORTS = [
    "import CaLaw.Rules",
    "import CaLaw.Rules.CcAppealsSupremeCourt",
    "import CaLaw.Rules.CcJuryPriorConvictionsJurisdiction",
    "import CaLaw.Rules.FoundationsGeneral",
    "import CaLaw.Rules.FalsePretences",
]


def lean_str(s):
    return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def lean_ident(rid):
    return "rule_" + rid.replace("-", "_").replace(".", "_dot_")


def render(data, section_labels, def_exprs):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        f"-- Retained claim #{CLAIM} (Ref #976), parent statement hash {PARENT_HASH}.",
        "-- Criminal Code Part X: s. 379, s. 380(2), ss. 380.1, 380.2, 381, and ss. 380.3–380.4 repeal savings.",
        *IMPORTS,
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
    ]
    for r in data:
        ident = lean_ident(r["id"])
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        edges = ", ".join(
            f'{{ kind := .{e["kind"]}, target := {lean_str(e["target"])}, '
            f'targetEncoded := {"true" if e["targetEncoded"] else "false"}, '
            f'words := {lean_str(e["words"])}, note := {lean_str(e["note"])} }}'
            for e in r["overrides"]
        )
        links = ", ".join(lean_str(d) for d in r["defLinks"])
        amts = ", ".join(f'({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)' for a in r["amounts"])
        lines += [
            f"def {ident} : Rule :=",
            f"  {{ id := {lean_str(r['id'])},",
            f"    provision := {lean_str(r['provision'])},",
            f"    sectionLabel := {lean_str(r['section'])},",
            f"    kind := .{r['kind']},",
            f"    actor := {lean_str(r['actor'])},",
            f"    statement := {lean_str(r['statement'])},",
            f"    conditions := [{conds}],",
            f"    overrides := [{edges}],",
            f"    quote := {lean_str(r['quote'])},",
            f"    amounts := [{amts}],",
            f"    defLinks := [{links}] }}",
            "",
        ]
    def_list = ", ".join(def_exprs)
    sec_list = ", ".join(lean_str(s) for s in section_labels)
    rule_list = ", ".join(lean_ident(r["id"]) for r in data)
    lines += [
        f"def definitionIds : List String := [{def_list}]",
        f"def sectionLabels : List String := [{sec_list}]",
        f"def rules : List Rule := [{rule_list}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ]
    for i, (rid, target, kind) in enumerate(COMBOS, 1):
        lines += [
            f"theorem combo_{i} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide",
            "",
        ]
    # Golden kernel assertions
    lines += [
        'theorem golden_part_x_goods : rule_CC_379.kind = .definition := by decide',
        'theorem golden_public_market_penalty : rule_CC_380_2.kind = .penalty := by decide',
        'theorem golden_million_strict_threshold : ("fraudValueThresholdDollars", ⟨1000000, 1⟩) ∈ rule_CC_380_dot_1_1_dot_1.amounts := by decide',
        'theorem golden_non_mitigating_prohibition : rule_CC_380_dot_1_2.kind = .prohibition := by decide',
        'theorem golden_record_duty : rule_CC_380_dot_1_3.kind = .duty := by decide',
        'theorem golden_prohibition_order_power : rule_CC_380_dot_2_1.kind = .power := by decide',
        'theorem golden_prohibition_duration_distinct : rule_CC_380_dot_2_2.kind = .power := by decide',
        'theorem golden_prohibition_appear_distinct : rule_CC_380_dot_2_3_APPEAR.kind = .power := by decide',
        'theorem golden_prohibition_vary_distinct : rule_CC_380_dot_2_3_VARY.kind = .power := by decide',
        'theorem golden_prohibition_breach_indictable : rule_CC_380_dot_2_4_A.kind = .penalty := by decide',
        'theorem golden_prohibition_breach_summary : rule_CC_380_dot_2_4_B.kind = .penalty := by decide',
        'theorem golden_380_3_saving : rule_CC_380_dot_3_SAVING.kind = .saving := by decide',
        'theorem golden_380_4_saving : rule_CC_380_dot_4_SAVING.kind = .saving := by decide',
        'theorem golden_mails_indictable : rule_CC_381_A.kind = .penalty := by decide',
        'theorem golden_mails_summary : rule_CC_381_B.kind = .penalty := by decide',
        "",
        f"end CaLaw.Rules.{MODULE}",
        "",
    ]
    out = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text("\n".join(lines), encoding="utf-8")


def main():
    failures = []
    for rel, want in SOURCE_SHA256.items():
        got = hashlib.sha256((SOURCE / rel).read_bytes()).hexdigest()
        if got != want:
            failures.append(f"source digest mismatch {rel}: {got}")

    sources = {}
    for lang, folder in (("en", "eng/acts"), ("fr", "fra/lois")):
        root = ET.parse(SOURCE / folder / "C-46.xml").getroot()
        parents = {child: parent for parent in root.iter() for child in parent}
        sections = {}
        for el in root.iter("Section"):
            lab = next((c.text for c in el if c.tag == "Label"), None)
            if lab in SCOPE:
                sections[lab] = el
        sources[lang] = (sections, parents)

    def_ids = set(DEFS)
    provisions = {r["provision"] for r in DATA}

    # Mechanical French structure check: the scoped sections carry the same
    # ordered labels in the English and French XML. This compares structure
    # only; it is not a substantive reading of the French text.
    en_secs, _ = sources["en"]
    fr_secs, _ = sources["fr"]
    fr_structure = []
    for lab in SCOPE:
        a = labels(en_secs[lab]) if lab in en_secs else None
        b = labels(fr_secs[lab]) if lab in fr_secs else None
        same = a is not None and a == b
        fr_structure.append((lab, len(a or []), same))
        if not same:
            failures.append(f"mechanical FR structure differs for s. {lab}: {a} vs {b}")

    # Operative saving words in S.C. 2015, c. 13, ss. 11, 38 and 39, EN and FR.
    for lang, rel in (("en", "annual-statutes-lois-annuelles/en/2015/2015-c13_E.xml"),
                      ("fr", "annual-statutes-lois-annuelles/fr/2015/2015-c13_F.XML")):
        aroot = ET.parse(SOURCE / rel).getroot()
        texts = {}
        for el in aroot.iter("Section"):
            lab = (el.findtext("Label") or "").strip().rstrip(".")
            texts.setdefault(lab, []).append(norm(" ".join(el.itertext())))
        for lab, words in SAVING_WORDS[lang].items():
            if not any(norm(words) in t for t in texts.get(lab, [])):
                failures.append(f"S.C. 2015, c. 13, s. {lab} ({lang}): expected operative words not found")
    by_id = {r["id"]: r for r in DATA}
    for rid, anchors in SAVING_ANCHORS.items():
        st = norm(by_id[rid]["statement"])
        for a in anchors:
            if norm(a) not in st:
                failures.append(f"{rid}: statement not anchored in operative saving words: {a}")

    # Verify ss. 380.3 and 380.4 are repealed in both EN and FR XML
    for lang in ("en", "fr"):
        sections, _ = sources[lang]
        for rep_sec in ("380.3", "380.4"):
            el = sections.get(rep_sec)
            if el is None or el.find(".//Repealed") is None:
                failures.append(f"Expected repealed marker in {lang} s. {rep_sec}")

    for r in DATA:
        for lang in ("en", "fr"):
            sections, parents = sources[lang]
            el = sections.get(r["section"])
            if el is None:
                failures.append(f"{r['id']}: missing {lang} section")
                continue
            packet = packet_element(el, parents, r)
            if packet is None and r["provision"] == r["section"]:
                packet = el
            if packet is None:
                failures.append(f"{r['id']}: missing {lang} provision {r['provision']}")
                continue
            if lang == "en":
                ptxt = norm(" ".join(packet.itertext()))
                if norm(r["quote"]) not in ptxt:
                    failures.append(f"{r['id']}: quote not in en provision {r['provision']}")
                for e in r["overrides"]:
                    if norm(e["words"]) not in ptxt:
                        failures.append(f"{r['id']}: override words not in en provision {r['provision']}")
        if set(r["defLinks"]) - def_ids:
            failures.append(f"{r['id']}: unresolved definition link {set(r['defLinks']) - def_ids}")
        for e in r["overrides"]:
            e["targetEncoded"] = e["kind"] != "deeming" and e["target"] in provisions

    ids = [r["id"] for r in DATA]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    if len(DATA) > 60:
        failures.append("estimated rule sizing trigger exceeded")
    if len(GOLDEN) < 3 or len({c["id"] for c in GOLDEN}) != len(GOLDEN):
        failures.append("golden corpus must contain at least three unique cases")
    rule_ids = set(ids)
    for case in GOLDEN:
        if not case.get("facts") or not case.get("expected") or set(case.get("rules", [])) - rule_ids:
            failures.append(f"{case.get('id')}: incomplete golden case or unknown rule reference")
    for r in DATA:
        if r["provision"] != r["section"] and not r["provision"].startswith(r["section"] + "("):
            failures.append(f"{r['id']}: provision/section mismatch")
    covered = {r["section"] for r in DATA}
    if covered != set(SCOPE):
        failures.append(f"sections covered {sorted(covered)} != scope {sorted(SCOPE)}")

    if failures:
        print("CHECK FAILURES:\n" + "\n".join("- " + x for x in failures))
        sys.exit(1)

    all_def_exprs = [DEFS[k] for k in sorted(DEFS)]
    render(DATA, list(SCOPE), all_def_exprs)
    (ROOT / "results" / f"{BLOCK}-rules.json").write_text(
        json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    (ROOT / "results" / f"{BLOCK}-golden.json").write_text(
        json.dumps(GOLDEN, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    edges = [e for r in DATA for e in r["overrides"]]
    kinds = Counter(r["kind"] for r in DATA)
    ncond = sum(len(r["conditions"]) for r in DATA)
    print(
        f"{BLOCK}: {len(DATA)} rules ({dict(sorted(kinds.items()))}); "
        f"{len(edges)} override edges ({sum(e['targetEncoded'] for e in edges)} resolved inside the block, "
        f"{sum(not e['targetEncoded'] for e in edges)} marked unencoded); "
        f"{sum(len(r['defLinks']) for r in DATA)} definition links across {len(DEFS)} defined terms; "
        f"0 formulas; {len(COMBOS)} combinations; {len(GOLDEN)} golden cases; {ncond} prose conditions"
    )
    print("all bilingual provision, repeal, quote, override-words and section checks pass")
    for rel, want in SOURCE_SHA256.items():
        print(f"source sha256 {rel}: {want}")
    print("mechanical French structure check (label sequence EN == FR): "
          + ", ".join(f"s. {lab} ({n} labels) {'match' if ok else 'DIFFER'}" for lab, n, ok in fr_structure))
    print("operative saving words S.C. 2015, c. 13, ss. 11, 38, 39 found in EN and FR annual-statute XML; "
          "both saving records anchored in those words")
    print("the mechanical French structure check is not a substantive bilingual reread")


if __name__ == "__main__":
    main()
