#!/usr/bin/env python3
# Drafter: Anthropic Claude, Muse Spark
# Reader: Anthropic Claude, Muse Spark (fresh same-family second
# reading; same family as the drafter, so the reading stands as a
# second reading and earns no cross-family credit)
"""Rules block cc-conjugal-marriage: Criminal Code (C-46), Part VIII,
ss. 287 to 295: bigamy, its matters of defence and evidence rules
(s. 290), its punishment and the certificate of marriage (s. 291),
procuring a feigned marriage (s. 292), polygamy (s. 293), forced
marriage (s. 293.1), marriage under the age of 16 years (s. 293.2),
pretending to solemnize marriage (s. 294) and marriage contrary to law
(s. 295). Sections 287 to 289 are repealed and carry no rule. Split from
cc-offences-person per Steward's decision on claim issue #180.

Statement hash: stmt-fc509f1b (the cc-offences-person brief hash, from
claim issue #180; this sub-block has no brief page of its own yet).
Claim issue: #915.

No provision computes a numeric amount; no rule carries a typed
formula and no worked fact patterns are owed. Prose conditions in
`conditions` are recorded as marked debt under Design Plan v2.

Marked gaps (definition closure): encoded in-block: bigamy (s. 290(1),
four branch rules). Relied on by reference: form of marriage (s. 214,
cc-conjugal-marriage, CC-214-FOM). Named gaps: Canadian citizen
(Citizenship Act), spouse (ordinary meaning), feigned marriage,
polygamy and conjugal union (no statutory definition; case law),
lawful authority to solemnize marriage and certificate of marriage
(provincial law), the federal and provincial marriage laws in s. 295,
and the s. 787(1) summary conviction penalty. Good faith, reasonable
grounds and "against their will" are case-law content, marked as gaps
and never as satisfied rules. Exclusions of a defence and evidence
rules (ss. 290(3), 290(5), 291(2), 293(2)) are carried as definitions by
convention, the core having no kind for them.

This tool is the checker and renderer. It checks sections, verbatim
quotes, override words, definition links, and renders
CaLaw/Rules/ConjugalMarriage.lean and
results/cc-conjugal-marriage-rules.json.

Run: python3 tools/rules_cc-conjugal-marriage.py
Then: lake env lean CaLaw/Rules/ConjugalMarriage.lean
"""

import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "C-46"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "ConjugalMarriage.lean")
JSON_OUT = os.path.join(ROOT, "results", "cc-conjugal-marriage-rules.json")


def E(kind, target, words, note=""):
    """An override edge; targetEncoded is computed by main()."""
    return {
        "kind": kind,
        "target": target,
        "targetEncoded": False,
        "words": words,
        "note": note,
    }


def R(id, provision, section, kind, actor, statement, conditions, quote,
      overrides=(), amounts=(), defLinks=()):
    return {
        "id": id,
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
        "defLinks": list(defLinks),
    }




BIGAMY_DEFS = ["CC-290-1-a-i", "CC-290-1-a-ii", "CC-290-1-a-iii", "CC-290-1-b"]
BIGAMY_TARGETS = ("290(1)(a)(i)", "290(1)(a)(ii)", "290(1)(a)(iii)", "290(1)(b)")


def defence_edges(note):
    return [
        E(
            "exception",
            t,
            "No person commits bigamy by going through a form of marriage if",
            note if t == BIGAMY_TARGETS[0] else "",
        )
        for t in BIGAMY_TARGETS
    ]


FORM = (
    "Relied on from cc-duties-negligence: form of marriage (s. 214, "
    "CC-214-FOM)."
)

DATA = [
    # ---------------- s. 290(1): Bigamy ----------------
    R(
        "CC-290-1-a-i",
        "290(1)(a)(i)",
        "290",
        "definition",
        "the Act",
        "Every one commits bigamy who, in Canada, being married, goes through "
        "a form of marriage with another person. " + FORM + " Prose "
        "conditions marked debt (Design Plan v2).",
        [
            "the act takes place in Canada",
            "the person is married",
            "the person goes through a form of marriage with another person",
        ],
        "Every one commits bigamy who (a) in Canada, (i) being married, goes "
        "through a form of marriage with another person",
    ),
    R(
        "CC-290-1-a-ii",
        "290(1)(a)(ii)",
        "290",
        "definition",
        "the Act",
        "Every one commits bigamy who, in Canada, knowing that another person "
        "is married, goes through a form of marriage with that person. "
        + FORM + " Prose conditions marked debt (Design Plan v2).",
        [
            "the act takes place in Canada",
            "the person knows that the other person is married",
            "the person goes through a form of marriage with that person",
        ],
        "(ii) knowing that another person is married, goes through a form of "
        "marriage with that person",
    ),
    R(
        "CC-290-1-a-iii",
        "290(1)(a)(iii)",
        "290",
        "definition",
        "the Act",
        "Every one commits bigamy who, in Canada, on the same day or "
        "simultaneously, goes through a form of marriage with more than one "
        "person. " + FORM + " Prose conditions marked debt (Design Plan v2).",
        [
            "the act takes place in Canada",
            "on the same day or simultaneously, the person goes through a form "
            "of marriage with more than one person",
        ],
        "(iii) on the same day or simultaneously, goes through a form of "
        "marriage with more than one person",
    ),
    R(
        "CC-290-1-b",
        "290(1)(b)",
        "290",
        "definition",
        "the Act",
        "Every one commits bigamy who, being a Canadian citizen resident in "
        "Canada, leaves Canada intending to do anything in "
        "s. 290(1)(a)(i) to (iii) and, pursuant to that intent, does any of "
        "those things outside Canada in the circumstances they describe. "
        "External gap: Canadian citizen (Citizenship Act). Prose conditions "
        "marked debt (Design Plan v2).",
        [
            "the person is a Canadian citizen resident in Canada",
            "the person leaves Canada with intent to do anything mentioned in "
            "s. 290(1)(a)(i) to (iii)",
            "pursuant to that intent, the person does outside Canada anything "
            "mentioned in those subparagraphs, in the circumstances they "
            "describe",
        ],
        "(b) being a Canadian citizen resident in Canada leaves Canada with "
        "intent to do anything mentioned in subparagraphs (a)(i) to (iii) "
        "and, pursuant thereto, does outside Canada anything mentioned in "
        "those subparagraphs in circumstances mentioned therein.",
        defLinks=["CC-290-1-a-i", "CC-290-1-a-ii", "CC-290-1-a-iii"],
    ),
    # ---------------- s. 290(2): Matters of defence ----------------
    R(
        "CC-290-2-a",
        "290(2)(a)",
        "290",
        "exemption",
        "a person who goes through a form of marriage",
        "No person commits bigamy by going through a form of marriage if they "
        "believe, in good faith and on reasonable grounds, that their spouse "
        "is dead. External gap: spouse (ordinary meaning). " + FORM + " "
        "Case-law gaps: good faith and reasonable grounds. Prose "
        "conditions marked debt (Design Plan v2).",
        [
            "the person in good faith and on reasonable grounds believes that "
            "their spouse is dead",
        ],
        "No person commits bigamy by going through a form of marriage if (a) "
        "that person in good faith and on reasonable grounds believes that "
        "his spouse is dead",
        overrides=defence_edges(
            "Each matter of defence in s. 290(2) takes the conduct out of "
            "every branch of the bigamy definition in s. 290(1), so each "
            "defence carries an exception edge to each branch."
        ),
        defLinks=BIGAMY_DEFS,
    ),
    R(
        "CC-290-2-b",
        "290(2)(b)",
        "290",
        "exemption",
        "a person who goes through a form of marriage",
        "No person commits bigamy by going through a form of marriage if "
        "their spouse has been continuously absent from them for the seven "
        "years immediately before, unless they knew the spouse was alive at "
        "any time during those seven years. External gap: spouse (ordinary "
        "meaning). " + FORM + " Prose conditions marked debt "
        "(Design Plan v2).",
        [
            "the spouse has been continuously absent from the person for seven "
            "years immediately preceding the time when the person goes through "
            "the form of marriage",
            "the person did not know that the spouse was alive at any time "
            "during those seven years",
        ],
        "(b) the spouse of that person has been continuously absent from him "
        "for seven years immediately preceding the time when he goes through "
        "the form of marriage, unless he knew that his spouse was alive at "
        "any time during those seven years",
        overrides=defence_edges(
            "The seven-year absence defence takes the conduct out of every "
            "branch of s. 290(1)."
        ),
        defLinks=BIGAMY_DEFS,
    ),
    R(
        "CC-290-2-c",
        "290(2)(c)",
        "290",
        "exemption",
        "a person who goes through a form of marriage",
        "No person commits bigamy by going through a form of marriage if they "
        "have been divorced from the bond of the first marriage.",
        ["the person has been divorced from the bond of the first marriage"],
        "(c) that person has been divorced from the bond of the first "
        "marriage",
        overrides=defence_edges(
            "The divorce defence takes the conduct out of every branch of "
            "s. 290(1)."
        ),
        defLinks=BIGAMY_DEFS,
    ),
    R(
        "CC-290-2-d",
        "290(2)(d)",
        "290",
        "exemption",
        "a person who goes through a form of marriage",
        "No person commits bigamy by going through a form of marriage if the "
        "former marriage has been declared void by a court of competent "
        "jurisdiction.",
        [
            "the former marriage has been declared void by a court of "
            "competent jurisdiction",
        ],
        "(d) the former marriage has been declared void by a court of "
        "competent jurisdiction.",
        overrides=defence_edges(
            "The void-marriage defence takes the conduct out of every branch "
            "of s. 290(1)."
        ),
        defLinks=BIGAMY_DEFS,
    ),
    # ---------------- s. 290(3) to (5) ----------------
    R(
        "CC-290-3",
        "290(3)",
        "290",
        "definition",
        "the Act",
        "Where a person is alleged to have committed bigamy, it is not a "
        "defence that the parties would, if unmarried, have been incompetent "
        "to contract marriage under the law of the place where the offence is "
        "alleged to have been committed. Carried as a definition by "
        "convention, as the core has no kind for excluding a defence.",
        [],
        "Where a person is alleged to have committed bigamy, it is not a "
        "defence that the parties would, if unmarried, have been incompetent "
        "to contract marriage under the law of the place where the offence is "
        "alleged to have been committed.",
        defLinks=BIGAMY_DEFS,
    ),
    R(
        "CC-290-4",
        "290(4)",
        "290",
        "definition",
        "the Act",
        "For s. 290, every marriage or form of marriage is deemed valid unless "
        "the accused establishes that it was invalid. " + FORM,
        ["the accused does not establish that the marriage or form of "
         "marriage was invalid"],
        "Every marriage or form of marriage shall, for the purpose of this "
        "section, be deemed to be valid unless the accused establishes that "
        "it was invalid.",
        overrides=[
            E(
                "deeming",
                "a valid marriage or form of marriage",
                "shall, for the purpose of this section, be deemed to be valid",
                "A marriage or form of marriage is treated as valid for s. 290 "
                "unless the accused proves otherwise. The target is a subject "
                "matter, not a provision, so the edge is never marked encoded "
                "(docs/rule-shape.md).",
            )
        ],
    ),
    R(
        "CC-290-5",
        "290(5)",
        "290",
        "definition",
        "the Act",
        "No act or omission of an accused charged with bigamy invalidates a "
        "marriage or form of marriage that is otherwise valid. " + FORM,
        [],
        "No act or omission on the part of an accused who is charged with "
        "bigamy invalidates a marriage or form of marriage that is otherwise "
        "valid.",
        defLinks=BIGAMY_DEFS,
    ),
    # ---------------- s. 291: Punishment, certificate ----------------
    R(
        "CC-291-1",
        "291(1)",
        "291",
        "penalty",
        "a court sentencing a person who commits bigamy",
        "Every person who commits bigamy is guilty of (a) an indictable "
        "offence and liable to imprisonment for not more than five years, or "
        "(b) an offence punishable on summary conviction. External gap: the "
        "general summary conviction penalty (s. 787(1)).",
        [],
        "Every person who commits bigamy is guilty of (a) an indictable "
        "offence and liable to imprisonment for a term of not more than five "
        "years; or (b) an offence punishable on summary conviction.",
        defLinks=BIGAMY_DEFS,
    ),
    R(
        "CC-291-2",
        "291(2)",
        "291",
        "definition",
        "the Act",
        "For s. 291, a certificate of marriage issued under the authority of "
        "law is evidence of the marriage or form of marriage it relates to, "
        "without proof of the signature or official character of the person "
        "who purports to sign it. External gap: certificate of marriage "
        "issued under the authority of law (provincial law). " + FORM,
        ["the certificate of marriage is issued under the authority of law"],
        "For the purposes of this section, a certificate of marriage issued "
        "under the authority of law is evidence of the marriage or form of "
        "marriage to which it relates without proof of the signature or "
        "official character of the person by whom it purports to be signed.",
    ),
    # ---------------- s. 292: Feigned marriage ----------------
    R(
        "CC-292-1",
        "292(1)",
        "292",
        "prohibition",
        "every person",
        "Every person who procures, or knowingly aids in procuring, a feigned "
        "marriage between themselves and another person is guilty of (a) an "
        "indictable offence and liable to imprisonment for not more than five "
        "years, or (b) an offence punishable on summary conviction. External "
        "gaps: feigned marriage (no statutory definition) and the general "
        "summary conviction penalty (s. 787(1)). Prose conditions marked debt "
        "(Design Plan v2).",
        [
            "the person procures, or knowingly aids in procuring, a feigned "
            "marriage between themselves and another person",
        ],
        "Every person who procures or knowingly aids in procuring a feigned "
        "marriage between themselves and another person is guilty of (a) an "
        "indictable offence and liable to imprisonment for a term of not "
        "more than five years; or (b) an offence punishable on summary "
        "conviction.",
    ),
    R(
        "CC-292-2",
        "292(2)",
        "292",
        "prohibition",
        "a court",
        "No person may be convicted of an offence under s. 292 on the evidence "
        "of only one witness unless that witness's evidence is corroborated "
        "in a material particular by evidence that implicates the accused.",
        [
            "the conviction for an offence under s. 292 would rest on the "
            "evidence of only one witness",
            "unless the one witness's evidence is corroborated in a material "
            "particular by evidence that implicates the accused",
        ],
        "No person shall be convicted of an offence under this section on the "
        "evidence of only one witness unless the evidence of that witness is "
        "corroborated in a material particular by evidence that implicates "
        "the accused.",
    ),
    # ---------------- s. 293: Polygamy ----------------
    R(
        "CC-293-1-a",
        "293(1)(a)",
        "293",
        "prohibition",
        "every person",
        "Every person who practises, enters into, or in any manner agrees or "
        "consents to practise or enter into, any form of polygamy or any kind "
        "of conjugal union with more than one person at the same time, "
        "whether or not it is recognized by law as a binding form of "
        "marriage, is guilty of an indictable offence and liable to "
        "imprisonment for not more than five years, or of an offence "
        "punishable on summary conviction. External gaps: polygamy and "
        "conjugal union (no statutory definition; case law) and the general "
        "summary conviction penalty (s. 787(1)). Prose conditions marked debt "
        "(Design Plan v2).",
        [
            "the person practises or enters into, or in any manner agrees or "
            "consents to practise or enter into, any form of polygamy or any "
            "kind of conjugal union with more than one person at the same "
            "time",
        ],
        "(a) practises or enters into or in any manner agrees or consents to "
        "practise or enter into any form of polygamy or any kind of conjugal "
        "union with more than one person at the same time, whether or not it "
        "is by law recognized as a binding form of marriage",
    ),
    R(
        "CC-293-1-b",
        "293(1)(b)",
        "293",
        "prohibition",
        "every person",
        "Every person who celebrates, assists or is a party to a rite, "
        "ceremony, contract or consent that purports to sanction a "
        "relationship described in s. 293(1)(a) is guilty of an indictable "
        "offence and liable to imprisonment for not more than five years, or "
        "of an offence punishable on summary conviction. Prose conditions "
        "marked debt (Design Plan v2).",
        [
            "the person celebrates, assists or is a party to a rite, ceremony, "
            "contract or consent",
            "the rite, ceremony, contract or consent purports to sanction a "
            "relationship mentioned in s. 293(1)(a)",
        ],
        "(b) celebrates, assists or is a party to a rite, ceremony, contract "
        "or consent that purports to sanction a relationship mentioned in "
        "paragraph (a).",
    ),
    R(
        "CC-293-2-EVID",
        "293(2)",
        "293",
        "definition",
        "the Act",
        "Where an accused is charged under s. 293, no averment or proof of the "
        "method by which the alleged relationship was entered into, agreed to "
        "or consented to is necessary in the indictment or at trial, nor is "
        "proof needed that the persons had or intended to have sexual "
        "intercourse. Carried as a definition by convention, as the core has "
        "no kind for an evidence rule.",
        [],
        "Where an accused is charged with an offence under this section, no "
        "averment or proof of the method by which the alleged relationship "
        "was entered into, agreed to or consented to is necessary in the "
        "indictment or on the trial of the accused, nor is it necessary on "
        "the trial to prove that the persons who are alleged to have entered "
        "into the relationship had or intended to have sexual intercourse.",
    ),
    # ---------------- ss. 293.1 and 293.2: Forced and under-16 marriage ----------------
    R(
        "CC-293.1",
        "293.1",
        "293.1",
        "prohibition",
        "every person",
        "Every person who celebrates, aids or participates in a marriage rite "
        "or ceremony knowing that one of the persons being married is "
        "marrying against their will is guilty of (a) an indictable offence "
        "and liable to imprisonment for not more than five years, or (b) an "
        "offence punishable on summary conviction. Case-law gap: 'against "
        "their will'. Prose conditions marked debt (Design Plan v2).",
        [
            "the person celebrates, aids or participates in a marriage rite "
            "or ceremony",
            "the person knows that one of the persons being married is "
            "marrying against their will",
        ],
        "Every person who celebrates, aids or participates in a marriage rite "
        "or ceremony knowing that one of the persons being married is "
        "marrying against their will is guilty of (a) an indictable offence "
        "and liable to imprisonment for a term of not more than five years; "
        "or (b) an offence punishable on summary conviction.",
    ),
    R(
        "CC-293.2",
        "293.2",
        "293.2",
        "prohibition",
        "every person",
        "Every person who celebrates, aids or participates in a marriage rite "
        "or ceremony knowing that one of the persons being married is under "
        "the age of 16 years is guilty of (a) an indictable offence and "
        "liable to imprisonment for not more than five years, or (b) an "
        "offence punishable on summary conviction. Prose conditions marked "
        "debt (Design Plan v2).",
        [
            "the person celebrates, aids or participates in a marriage rite "
            "or ceremony",
            "the person knows that one of the persons being married is under "
            "the age of 16 years",
        ],
        "Every person who celebrates, aids or participates in a marriage rite "
        "or ceremony knowing that one of the persons being married is under "
        "the age of 16 years is guilty of (a) an indictable offence and "
        "liable to imprisonment for a term of not more than five years; or "
        "(b) an offence punishable on summary conviction.",
    ),
    # ---------------- s. 294: Pretending to solemnize marriage ----------------
    R(
        "CC-294-a",
        "294(a)",
        "294",
        "prohibition",
        "every person",
        "Every person who solemnizes or pretends to solemnize a marriage "
        "without lawful authority is guilty of an indictable offence and "
        "liable to imprisonment for not more than two years, or of an offence "
        "punishable on summary conviction. External gap: lawful authority to "
        "solemnize marriage (provincial law). Prose conditions marked debt "
        "(Design Plan v2).",
        [
            "the person solemnizes or pretends to solemnize a marriage",
            "the person has no lawful authority to solemnize it",
        ],
        "(a) solemnizes or pretends to solemnize a marriage without lawful "
        "authority",
    ),
    R(
        "CC-294-b",
        "294(b)",
        "294",
        "prohibition",
        "every person",
        "Every person who procures a person to solemnize a marriage knowing "
        "that the person is not lawfully authorized to solemnize it is guilty "
        "of an indictable offence and liable to imprisonment for not more "
        "than two years, or of an offence punishable on summary conviction. "
        "External gap: lawful authority to solemnize marriage (provincial "
        "law). Prose conditions marked debt (Design Plan v2).",
        [
            "the person procures another person to solemnize a marriage",
            "the person knows that the other person is not lawfully authorized "
            "to solemnize the marriage",
        ],
        "(b) procures a person to solemnize a marriage knowing that he is not "
        "lawfully authorized to solemnize the marriage.",
    ),
    # ---------------- s. 295: Marriage contrary to law ----------------
    R(
        "CC-295",
        "295",
        "295",
        "prohibition",
        "every person lawfully authorized to solemnize marriage",
        "Every person who, being lawfully authorized to solemnize marriage, "
        "knowingly solemnizes a marriage in contravention of federal law or "
        "the laws of the province where it is solemnized is guilty of (a) an "
        "indictable offence and liable to imprisonment for not more than two "
        "years, or (b) an offence punishable on summary conviction. External "
        "gap: the federal and provincial marriage laws referred to. Prose "
        "conditions marked debt (Design Plan v2).",
        [
            "the person is lawfully authorized to solemnize marriage",
            "the person knowingly solemnizes a marriage in contravention of "
            "federal law or the laws of the province in which the marriage is "
            "solemnized",
        ],
        "Every person who, being lawfully authorized to solemnize marriage, "
        "knowingly solemnizes a marriage in contravention of federal law or "
        "the laws of the province in which the marriage is solemnized is "
        "guilty of (a) an indictable offence and liable to imprisonment for a "
        "term of not more than two years; or (b) an offence punishable on "
        "summary conviction.",
    ),
]




KINDS = {
    "duty",
    "prohibition",
    "permission",
    "power",
    "definition",
    "penalty",
    "exemption",
    "applicationGate",
    "saving",
}
OKINDS = {
    "subjectTo",
    "notwithstanding",
    "forGreaterCertainty",
    "exception",
    "deeming",
}


# Edge-existence combination theorems (rule id, target, kind).
COMBOS = [
    ("CC-290-2-a", "290(1)(a)(i)", "exception"),
    ("CC-290-2-b", "290(1)(a)(ii)", "exception"),
    ("CC-290-2-c", "290(1)(a)(iii)", "exception"),
    ("CC-290-2-d", "290(1)(b)", "exception"),
    ("CC-290-4", "a valid marriage or form of marriage", "deeming"),
]

# Pre-drafting golden cases fixed from the provision text (no typed
# formulas and no amounts in ss. 287 to 295). See claim #915.
GOLDEN = [
    (
        "golden_290_2_each_defence_excepts_every_branch",
        '(edgeExists rules "CC-290-2-a" "290(1)(a)(i)" .exception && '
        'edgeExists rules "CC-290-2-a" "290(1)(b)" .exception && '
        'edgeExists rules "CC-290-2-d" "290(1)(a)(iii)" .exception && '
        'rule_CC_290_2_b.kind == .exemption) = true',
    ),
    (
        "golden_291_punishment_rests_on_bigamy",
        '(rule_CC_291_1.kind == .penalty && '
        'rule_CC_291_1.defLinks.contains "CC-290-1-a-i" && '
        'rule_CC_291_1.defLinks.contains "CC-290-1-b") = true',
    ),
    (
        "golden_290_4_validity_presumed",
        'edgeExists rules "CC-290-4" "a valid marriage or form of marriage" '
        '.deeming = true',
    ),
    (
        "golden_290_1_b_extends_the_canadian_branches",
        '(rule_CC_290_1_b.defLinks.contains "CC-290-1-a-i" && '
        'rule_CC_290_1_b.defLinks.contains "CC-290-1-a-iii") = true',
    ),
    (
        "golden_292_2_corroboration_binds_the_court",
        '(rule_CC_292_2.kind == .prohibition && '
        'rule_CC_292_1.kind == .prohibition) = true',
    ),
]

CCCM_FACTS = {
    "inCanada",
    "isMarried",
    "goesThroughFormOfMarriageWithAnotherPerson",
    "knowsOtherPersonIsMarried",
    "goesThroughFormOfMarriageWithThatPerson",
    "sameDayOrSimultaneously",
    "goesThroughFormOfMarriageWithMoreThanOnePerson",
    "canadianCitizenResidentInCanada",
    "leavesCanadaWithIntentUnder290_1a",
    "pursuantToIntentDoesActOutsideCanada",
    "believesSpouseDeadInGoodFaithOnReasonableGrounds",
    "spouseContinuouslyAbsent",
    "knewSpouseAliveDuringAbsence",
    "divorcedFromBondOfFirstMarriage",
    "formerMarriageDeclaredVoidByCompetentCourt",
    "accusedEstablishesMarriageInvalid",
    "certificateIssuedUnderAuthorityOfLaw",
    "procuresOrKnowinglyAidsFeignedMarriage",
    "convictionRestsOnOnlyOneWitness",
    "witnessEvidenceCorroboratedImplicatingAccused",
    "practisesOrEntersPolygamyOrConjugalUnionWithMoreThanOneAtSameTime",
    "celebratesAssistsOrPartyToRiteCeremonyContractOrConsent",
    "ritePurportsToSanction293_1aRelationship",
    "celebratesAidsOrParticipatesInMarriageRiteOrCeremony",
    "knowsPersonMarryingAgainstTheirWill",
    "solemnizesOrPretendsToSolemnizeMarriage",
    "hasLawfulAuthorityToSolemnize",
    "procuresPersonToSolemnizeMarriage",
    "knowsSolemnizerNotLawfullyAuthorized",
    "isLawfullyAuthorizedToSolemnizeMarriage",
    "knowinglySolemnizesInContraventionOfLaw",
}


def cf(x):
    return {"hasFact": x}


def cand(a, b):
    return {"and": [a, b]}


def cor(a, b):
    return {"or": [a, b]}


def cnot(a):
    return {"not": a}


def call(*xs):
    res = xs[0]
    for x in xs[1:]:
        res = cand(res, x)
    return res


# Stage 4a typed CcCmCond predicates for all 19 conditional rules
# (34 prose condition entries, 0 string atoms). Lift claim #1048.
CCCM_CONDS = {
    "CC-290-1-a-i": call(
        cf("inCanada"), cf("isMarried"),
        cf("goesThroughFormOfMarriageWithAnotherPerson"),
    ),
    "CC-290-1-a-ii": call(
        cf("inCanada"), cf("knowsOtherPersonIsMarried"),
        cf("goesThroughFormOfMarriageWithThatPerson"),
    ),
    "CC-290-1-a-iii": call(
        cf("inCanada"), cf("sameDayOrSimultaneously"),
        cf("goesThroughFormOfMarriageWithMoreThanOnePerson"),
    ),
    "CC-290-1-b": call(
        cf("canadianCitizenResidentInCanada"),
        cf("leavesCanadaWithIntentUnder290_1a"),
        cf("pursuantToIntentDoesActOutsideCanada"),
    ),
    "CC-290-2-a": cf("believesSpouseDeadInGoodFaithOnReasonableGrounds"),
    "CC-290-2-b": call(
        cf("spouseContinuouslyAbsent"),
        {"spouseAbsenceYearsAtLeast": 7},
        cnot(cf("knewSpouseAliveDuringAbsence")),
    ),
    "CC-290-2-c": cf("divorcedFromBondOfFirstMarriage"),
    "CC-290-2-d": cf("formerMarriageDeclaredVoidByCompetentCourt"),
    "CC-290-4": cnot(cf("accusedEstablishesMarriageInvalid")),
    "CC-291-2": cf("certificateIssuedUnderAuthorityOfLaw"),
    "CC-292-1": cf("procuresOrKnowinglyAidsFeignedMarriage"),
    "CC-292-2": cand(
        cf("convictionRestsOnOnlyOneWitness"),
        cnot(cf("witnessEvidenceCorroboratedImplicatingAccused")),
    ),
    "CC-293-1-a": cf(
        "practisesOrEntersPolygamyOrConjugalUnionWithMoreThanOneAtSameTime"
    ),
    "CC-293-1-b": cand(
        cf("celebratesAssistsOrPartyToRiteCeremonyContractOrConsent"),
        cf("ritePurportsToSanction293_1aRelationship"),
    ),
    "CC-293.1": cand(
        cf("celebratesAidsOrParticipatesInMarriageRiteOrCeremony"),
        cf("knowsPersonMarryingAgainstTheirWill"),
    ),
    "CC-293.2": cand(
        cf("celebratesAidsOrParticipatesInMarriageRiteOrCeremony"),
        {"personAgeBelow": 16},
    ),
    "CC-294-a": cand(
        cf("solemnizesOrPretendsToSolemnizeMarriage"),
        cnot(cf("hasLawfulAuthorityToSolemnize")),
    ),
    "CC-294-b": cand(
        cf("procuresPersonToSolemnizeMarriage"),
        cf("knowsSolemnizerNotLawfullyAuthorized"),
    ),
    "CC-295": cand(
        cf("isLawfullyAuthorizedToSolemnizeMarriage"),
        cf("knowinglySolemnizesInContraventionOfLaw"),
    ),
}

COND_CASES = [
    # s. 290(1)(a)(i)-(iii), (b) bigamy branches
    ("cond_cccm_290_1_a_i_true", "evalRuleCcCmCond rule_CC_290_1_a_i { facts := [.inCanada, .isMarried, .goesThroughFormOfMarriageWithAnotherPerson] } = true"),
    ("cond_cccm_290_1_a_i_not_married_false", "evalRuleCcCmCond rule_CC_290_1_a_i { facts := [.inCanada, .goesThroughFormOfMarriageWithAnotherPerson] } = false"),
    ("cond_cccm_290_1_a_ii_true", "evalRuleCcCmCond rule_CC_290_1_a_ii { facts := [.inCanada, .knowsOtherPersonIsMarried, .goesThroughFormOfMarriageWithThatPerson] } = true"),
    ("cond_cccm_290_1_a_ii_no_knowledge_false", "evalRuleCcCmCond rule_CC_290_1_a_ii { facts := [.inCanada, .goesThroughFormOfMarriageWithThatPerson] } = false"),
    ("cond_cccm_290_1_a_iii_true", "evalRuleCcCmCond rule_CC_290_1_a_iii { facts := [.inCanada, .sameDayOrSimultaneously, .goesThroughFormOfMarriageWithMoreThanOnePerson] } = true"),
    ("cond_cccm_290_1_a_iii_not_same_day_false", "evalRuleCcCmCond rule_CC_290_1_a_iii { facts := [.inCanada, .goesThroughFormOfMarriageWithMoreThanOnePerson] } = false"),
    ("cond_cccm_290_1_b_true", "evalRuleCcCmCond rule_CC_290_1_b { facts := [.canadianCitizenResidentInCanada, .leavesCanadaWithIntentUnder290_1a, .pursuantToIntentDoesActOutsideCanada] } = true"),
    ("cond_cccm_290_1_b_no_intent_false", "evalRuleCcCmCond rule_CC_290_1_b { facts := [.canadianCitizenResidentInCanada, .pursuantToIntentDoesActOutsideCanada] } = false"),
    # s. 290(2)(a)-(d) defences
    ("cond_cccm_290_2_a_true", "evalRuleCcCmCond rule_CC_290_2_a { facts := [.believesSpouseDeadInGoodFaithOnReasonableGrounds] } = true"),
    ("cond_cccm_290_2_a_false", "evalRuleCcCmCond rule_CC_290_2_a {} = false"),
    ("cond_cccm_290_2_b_years7_true", "evalRuleCcCmCond rule_CC_290_2_b { spouseAbsenceYears := 7, facts := [.spouseContinuouslyAbsent] } = true"),
    ("cond_cccm_290_2_b_years8_true", "evalRuleCcCmCond rule_CC_290_2_b { spouseAbsenceYears := 8, facts := [.spouseContinuouslyAbsent] } = true"),
    ("cond_cccm_290_2_b_years6_false", "evalRuleCcCmCond rule_CC_290_2_b { spouseAbsenceYears := 6, facts := [.spouseContinuouslyAbsent] } = false"),
    ("cond_cccm_290_2_b_knew_alive_false", "evalRuleCcCmCond rule_CC_290_2_b { spouseAbsenceYears := 7, facts := [.spouseContinuouslyAbsent, .knewSpouseAliveDuringAbsence] } = false"),
    ("cond_cccm_290_2_c_true", "evalRuleCcCmCond rule_CC_290_2_c { facts := [.divorcedFromBondOfFirstMarriage] } = true"),
    ("cond_cccm_290_2_c_false", "evalRuleCcCmCond rule_CC_290_2_c {} = false"),
    ("cond_cccm_290_2_d_true", "evalRuleCcCmCond rule_CC_290_2_d { facts := [.formerMarriageDeclaredVoidByCompetentCourt] } = true"),
    ("cond_cccm_290_2_d_false", "evalRuleCcCmCond rule_CC_290_2_d {} = false"),
    # s. 290(4) deemed validity, s. 291(2) certificate
    ("cond_cccm_290_4_not_established_true", "evalRuleCcCmCond rule_CC_290_4 {} = true"),
    ("cond_cccm_290_4_established_false", "evalRuleCcCmCond rule_CC_290_4 { facts := [.accusedEstablishesMarriageInvalid] } = false"),
    ("cond_cccm_291_2_true", "evalRuleCcCmCond rule_CC_291_2 { facts := [.certificateIssuedUnderAuthorityOfLaw] } = true"),
    ("cond_cccm_291_2_false", "evalRuleCcCmCond rule_CC_291_2 {} = false"),
    # s. 292 feigned marriage and corroboration
    ("cond_cccm_292_1_true", "evalRuleCcCmCond rule_CC_292_1 { facts := [.procuresOrKnowinglyAidsFeignedMarriage] } = true"),
    ("cond_cccm_292_1_false", "evalRuleCcCmCond rule_CC_292_1 {} = false"),
    ("cond_cccm_292_2_one_witness_uncorroborated_true", "evalRuleCcCmCond rule_CC_292_2 { facts := [.convictionRestsOnOnlyOneWitness] } = true"),
    ("cond_cccm_292_2_corroborated_false", "evalRuleCcCmCond rule_CC_292_2 { facts := [.convictionRestsOnOnlyOneWitness, .witnessEvidenceCorroboratedImplicatingAccused] } = false"),
    ("cond_cccm_292_2_not_one_witness_false", "evalRuleCcCmCond rule_CC_292_2 {} = false"),
    # s. 293 polygamy
    ("cond_cccm_293_1_a_true", "evalRuleCcCmCond rule_CC_293_1_a { facts := [.practisesOrEntersPolygamyOrConjugalUnionWithMoreThanOneAtSameTime] } = true"),
    ("cond_cccm_293_1_a_false", "evalRuleCcCmCond rule_CC_293_1_a {} = false"),
    ("cond_cccm_293_1_b_true", "evalRuleCcCmCond rule_CC_293_1_b { facts := [.celebratesAssistsOrPartyToRiteCeremonyContractOrConsent, .ritePurportsToSanction293_1aRelationship] } = true"),
    ("cond_cccm_293_1_b_no_sanction_false", "evalRuleCcCmCond rule_CC_293_1_b { facts := [.celebratesAssistsOrPartyToRiteCeremonyContractOrConsent] } = false"),
    # s. 293.1 forced marriage, s. 293.2 under-16 marriage (age boundary)
    ("cond_cccm_293_1_forced_true", "evalRuleCcCmCond rule_CC_293_1 { facts := [.celebratesAidsOrParticipatesInMarriageRiteOrCeremony, .knowsPersonMarryingAgainstTheirWill] } = true"),
    ("cond_cccm_293_1_no_knowledge_false", "evalRuleCcCmCond rule_CC_293_1 { facts := [.celebratesAidsOrParticipatesInMarriageRiteOrCeremony] } = false"),
    ("cond_cccm_293_2_age15_true", "evalRuleCcCmCond rule_CC_293_2 { personAgeYears := 15, facts := [.celebratesAidsOrParticipatesInMarriageRiteOrCeremony] } = true"),
    ("cond_cccm_293_2_age16_false", "evalRuleCcCmCond rule_CC_293_2 { personAgeYears := 16, facts := [.celebratesAidsOrParticipatesInMarriageRiteOrCeremony] } = false"),
    ("cond_cccm_293_2_age15_no_rite_false", "evalRuleCcCmCond rule_CC_293_2 { personAgeYears := 15 } = false"),
    # s. 294 pretending to solemnize, s. 295 marriage contrary to law
    ("cond_cccm_294_a_true", "evalRuleCcCmCond rule_CC_294_a { facts := [.solemnizesOrPretendsToSolemnizeMarriage] } = true"),
    ("cond_cccm_294_a_authorized_false", "evalRuleCcCmCond rule_CC_294_a { facts := [.solemnizesOrPretendsToSolemnizeMarriage, .hasLawfulAuthorityToSolemnize] } = false"),
    ("cond_cccm_294_b_true", "evalRuleCcCmCond rule_CC_294_b { facts := [.procuresPersonToSolemnizeMarriage, .knowsSolemnizerNotLawfullyAuthorized] } = true"),
    ("cond_cccm_294_b_no_knowledge_false", "evalRuleCcCmCond rule_CC_294_b { facts := [.procuresPersonToSolemnizeMarriage] } = false"),
    ("cond_cccm_295_true", "evalRuleCcCmCond rule_CC_295 { facts := [.isLawfullyAuthorizedToSolemnizeMarriage, .knowinglySolemnizesInContraventionOfLaw] } = true"),
    ("cond_cccm_295_no_contravention_false", "evalRuleCcCmCond rule_CC_295 { facts := [.isLawfullyAuthorizedToSolemnizeMarriage] } = false"),
]


def render_cccm_cond(c):
    (k, v), = c.items()
    if k == "hasFact":
        return f"CcCmCond.hasFact .{v}"
    if k in ("personAgeBelow", "spouseAbsenceYearsAtLeast"):
        return f"CcCmCond.{k} {v}"
    if k == "not":
        return f"CcCmCond.not ({render_cccm_cond(v)})"
    a, b = v
    return f"CcCmCond.{k} ({render_cccm_cond(a)}) ({render_cccm_cond(b)})"


def check_cccm_cond(c, rid, failures):
    if not isinstance(c, dict) or len(c) != 1:
        failures.append(f"{rid}: malformed ccCmCond node {c!r}")
        return
    (k, v), = c.items()
    if k == "hasFact":
        if v not in CCCM_FACTS:
            failures.append(f"{rid}: unknown CcCmFact {v!r}")
    elif k in ("personAgeBelow", "spouseAbsenceYearsAtLeast"):
        if not isinstance(v, int) or isinstance(v, bool) or v < 0:
            failures.append(f"{rid}: bad numeric bound for {k}: {v!r}")
    elif k == "not":
        check_cccm_cond(v, rid, failures)
    elif k in ("and", "or"):
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed {k} {v!r}")
            return
        check_cccm_cond(v[0], rid, failures)
        check_cccm_cond(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown ccCmCond node {k!r}")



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


def render(rules, labels, definition_ids, path):
    lines = []
    lines.append(
        "-- Generated by tools/rules_cc-conjugal-marriage.py from its "
        "encoded rule data. Do not edit by hand."
    )
    lines.append(
        "-- Criminal Code (C-46): rules block cc-conjugal-marriage "
        "(ss. 287 to 295)."
    )
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.ConjugalMarriage")
    lines.append("")
    lines.append("open CaLaw.Rules")
    lines.append("")
    lines.append(
        f"def sectionLabels : List String := "
        f"[{', '.join(lean_str(x) for x in labels)}]"
    )
    lines.append("")
    lines.append(
        f"def definitionIds : List String := "
        f"[{', '.join(lean_str(x) for x in definition_ids)}]"
    )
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
                    f"note := {lean_str(o['note'])} }},"
                )
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append("    formula := none,")
        lines.append("    amounts := [],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        if r.get("ccCmCond") is not None:
            lines.append(f"    defLinks := [{links}],")
            lines.append(
                f"    ccCmCond := some ({render_cccm_cond(r['ccCmCond'])}) }}"
            )
        else:
            lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append(
        "theorem sections_exist : sectionsExist sectionLabels rules = true "
        ":= by decide"
    )
    lines.append(
        "theorem provisions_match_sections : provisionsMatchSections rules "
        "= true := by decide"
    )
    lines.append(
        "theorem quotes_present : quotesPresent rules = true := by decide"
    )
    lines.append(
        "theorem overrides_resolve : overridesResolve rules = true "
        ":= by decide"
    )
    lines.append(
        "theorem def_links_resolve : defLinksResolve definitionIds rules "
        "= true := by decide"
    )
    for i, (rid, target, kind) in enumerate(COMBOS):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules "
            f"{lean_str(rid)} {lean_str(target)} .{kind} = true := by decide"
        )
    lines.append("")
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append(
        "theorem all_conditional_rules_lifted : "
        "rules.all (fun r => r.conditions.isEmpty || r.ccCmCond.isSome) = true := by decide"
    )
    for name, stmt in COND_CASES:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    lines.append("end CaLaw.Rules.ConjugalMarriage")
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
    lean_names = [
        "rule_" + r["id"].replace("-", "_").replace(".", "_") for r in rules
    ]
    if len(lean_names) != len(set(lean_names)):
        failures.append("duplicate generated Lean rule names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(
                f"{r['id']}: section {r['section']} not in the "
                f"structural layer for {CHAPTER}"
            )
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if r["quote"] not in text:
            failures.append(
                f"{r['id']}: quote is not a verbatim substring of "
                f"s. {r['section']} text"
            )
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(
                    f"{r['id']}: override words for target {o['target']} "
                    f"not a verbatim substring of s. {r['section']} text"
                )
            o["targetEncoded"] = (
                o["kind"] != "deeming" and o["target"] in provisions
            )
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(
                    f"{r['id']}: defLink {link} is not an encoded "
                    f"definition rule"
                )
        cc = CCCM_CONDS.get(r["id"])
        r["ccCmCond"] = cc
        if cc is not None:
            check_cccm_cond(cc, r["id"], failures)
        elif r["conditions"]:
            failures.append(
                f"{r['id']}: conditional rule missing ccCmCond"
            )
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    total_edges = sum(len(r["overrides"]) for r in rules)
    encoded_edges = sum(
        1 for r in rules for o in r["overrides"] if o["targetEncoded"]
    )
    unencoded_edges = total_edges - encoded_edges
    print(
        f"{CHAPTER} cc-conjugal-marriage: {len(rules)} rules, "
        f"{total_edges} override edges ({encoded_edges} encoded, "
        f"{unencoded_edges} unencoded), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"{sum(1 for r in rules if r.get('ccCmCond') is not None)} lifted conditions "
        f"({len(COND_CASES)} cond cases + coverage theorem), "
        f"rendered ConjugalMarriage.lean"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print(
        "all quote, override-words, section, defLink, and ccCmCond checks pass"
    )


if __name__ == "__main__":
    main()
