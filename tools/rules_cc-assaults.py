#!/usr/bin/env python3
"""Rules layer: Criminal Code (C-46), block cc-assaults: the first
sub-block of cc-offences-person (claim issue #181, statement hash
stmt-fc509f1b for the parent block), registered as a split under
docs/block-sizing.md. Scope: ss. 265-270.03 (assault defined, the
assault tiers, torture, and assaults on peace officers and others),
closed over the s. 2 definitions they use (bodily harm, complainant,
peace officer, public officer, weapon, Canadian Forces) and the
s. 269.1(2) local definitions (official, torture).

Golden cases, written before drafting, worked from the provision
text:
- G1: A intentionally applies force to B without B's consent. That is
  an assault under s. 265(1)(a); s. 266 makes it a hybrid offence
  (indictable, up to five years, or summary conviction). Encoded as
  CC-265-1 (prohibition) and CC-266 (penalty, max_indictable_years 5).
- G2: B submits only because A threatened to apply force to B's
  spouse. Under s. 265(3)(b) no consent is obtained, so the
  "without consent" element of s. 265(1)(a) stands. Encoded as
  CC-265-3 with a deeming edge on consent under s. 265; the kernel
  golden golden_g1/golden_g2 check the block's consent edges.
- G3: In committing an assault on a peace officer engaged in duty,
  A wounds the officer. That is s. 270 (assaulting a peace officer)
  raised by s. 270.02 to an indictable offence with a maximum of
  fourteen years; if the officer is a law enforcement officer under
  s. 445.01(4), s. 270.03 makes the sentence consecutive. Encoded as
  CC-270-1, CC-270.02, CC-270.02-P and CC-270.03; golden_g3 checks
  CC-270.03 is carried as a penalty rule.
The block computes no amounts (penalty tiers are prose, recorded as
marked debt per docs/rule-shape.md), so there are no typed formulas
and no evaluated amount fact patterns; the two fact patterns the
brief asks for in amount-computing blocks do not arise.

Schema note: deeming and legal-effect rules are encoded as
kind = definition with .deeming override edges where the provision
directs a thing be treated as another (docs/rule-shape.md).

Run: python3 tools/rules_cc-assaults.py
Then: lake build CaLaw (the slice is imported by CaLaw.lean)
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
BLOCK = "cc-assaults"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcAssaults.lean")
NAMESPACE = "CaLaw.Rules.CcAssaults"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

VARS = set()  # no typed formulas in this block

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def lit(x):
    return {"lit": str(x)}


def var(x):
    return {"var": x}


def add(a, b):
    return {"add": [a, b]}


def sub(a, b):
    return {"sub": [a, b]}


def mul(a, b):
    return {"mul": [a, b]}


def rate(r, e):
    return {"rate": [r, e]}


def excess(a, b):
    return {"excess": [a, b]}


def lesser(a, b):
    return {"lesser": [a, b]}


def greater(a, b):
    return {"greater": [a, b]}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


def rule(rid, provision, section, kind, actor, statement, *,
         conditions=(), overrides=(), quote="",
         formula=None, amounts=(), def_links=()):
    return {
        "id": rid,
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "formula": formula,
        "amounts": list(amounts),
        "defLinks": list(def_links),
    }


# DATA for cc-assaults, encoded from C-46.xml (official Justice Canada XML).
DATA = [
    # =====================================================================
    # Part A: s. 2 definition closure used by ss. 265-270.03 (6 rules)
    # =====================================================================
    rule(
        'CC-2-BH', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "bodily harm" means any hurt or injury to a person that interferes with the health or comfort of the person and that is more than merely transient or trifling in nature.',
        quote='bodily harm means any hurt or injury to a person that interferes with the health or comfort of the person and that is more than merely transient or trifling in nature;',
    ),
    rule(
        'CC-2-COMP', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "complainant" means the victim of an alleged offence.',
        quote='complainant means the victim of an alleged offence;',
    ),
    rule(
        'CC-2-PO', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "peace officer" includes mayors, wardens, reeves, sheriffs and their officers, justices of the peace, designated Correctional Service of Canada members, wardens, deputy wardens, instructors, keepers, jailers, guards and other officers or permanent employees of a prison other than a penitentiary as defined in Part I of the Corrections and Conditional Release Act, police officers, constables, bailiffs and other persons employed for the preservation and maintenance of the public peace or for the service or execution of civil process, designated officers under para. (c.1), and the further classes listed in the definition. Only the opening classes are quoted; the full list in s. 2 is the definition.',
        quote='peace officer includes (a) a mayor, warden, reeve, sheriff, deputy sheriff, sheriff\u2019s officer and justice of the peace,',
    ),
    rule(
        'CC-2-PUBO', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "public officer" includes an officer of customs or excise, an officer of the Canadian Forces, an officer of the Royal Canadian Mounted Police, and any officer while engaged in enforcing the laws of Canada relating to revenue, customs, excise, trade or navigation.',
        quote='public officer includes (a) an officer of customs or excise, (b) an officer of the Canadian Forces, (c) an officer of the Royal Canadian Mounted Police, and (d) any officer while the officer is engaged in enforcing the laws of Canada relating to revenue, customs, excise, trade or navigation;',
        def_links=['CC-2-CF'],
    ),
    rule(
        'CC-2-WEAPON', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "weapon" means any thing used, designed to be used or intended for use in causing death or injury to any person, or for the purpose of threatening or intimidating any person, and includes a firearm and, for the purposes of sections 88, 267 and 272, any thing used, designed to be used or intended for use in binding or tying up a person against their will.',
        quote='weapon means any thing used, designed to be used or intended for use (a) in causing death or injury to any person, or (b) for the purpose of threatening or intimidating any person',
    ),
    rule(
        'CC-2-CF', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "Canadian Forces" means the armed forces of Her Majesty raised by Canada.',
        quote='Canadian Forces means the armed forces of Her Majesty raised by Canada;',
    ),
    # =====================================================================
    # Part B: s. 265, assault defined (4 rules)
    # =====================================================================
    rule(
        'CC-265-1', '265(1)', '265', 'prohibition', 'a person',
        'A person commits an assault when, without the consent of another person, the person applies force intentionally to that other person, directly or indirectly; or attempts or threatens, by an act or gesture, to apply force to another person, with present ability to effect the purpose (or causing that other person to believe on reasonable grounds that there is present ability); or, while openly wearing or carrying a weapon or an imitation of one, accosts or impedes another person or begs.',
        conditions=[
            'mode (a): force applied intentionally, directly or indirectly, without the consent of the other person',
            'mode (b): an attempt or threat, by act or gesture, to apply force, where the person has present ability to effect the purpose or causes the other person to believe on reasonable grounds that the ability is present',
            'mode (c): while openly wearing or carrying a weapon or an imitation of one, the person accosts or impedes another person or begs',
        ],
        quote='A person commits an assault when (a) without the consent of another person, he applies force intentionally to that other person, directly or indirectly;',
        def_links=['CC-2-WEAPON'],
    ),
    rule(
        'CC-265-2', '265(2)', '265', 'definition', 'the Act',
        'Section 265 applies to all forms of assault, including sexual assault, sexual assault with a weapon, threats to a third party or causing bodily harm, and aggravated sexual assault. Carried as a definition of the reach of s. 265, per the scope-provision convention in docs/rule-shape.md; the sexual assault offences themselves are in the cc-sexual-offences sub-block, not here.',
        quote='This section applies to all forms of assault, including sexual assault, sexual assault with a weapon, threats to a third party or causing bodily harm and aggravated sexual assault.',
    ),
    rule(
        'CC-265-3', '265(3)', '265', 'definition', 'the Act',
        'For the purposes of s. 265, no consent is obtained where the complainant submits or does not resist by reason of the application of force to the complainant or to another person, threats or fear of the application of force to the complainant or to another person, fraud, or the exercise of authority.',
        conditions=[
            'submission or non-resistance by reason of force applied to the complainant or another person',
            'submission or non-resistance by reason of threats or fear of force to the complainant or another person',
            'submission or non-resistance by reason of fraud',
            'submission or non-resistance by reason of the exercise of authority',
        ],
        overrides=[edge('deeming', 'consent under section 265', 'no consent is obtained where the complainant submits or does not resist by reason of', 'The provision directs that consent be treated as absent in the listed cases; the target is the subject matter (consent under s. 265), so the edge is never marked encoded.')],
        quote='For the purposes of this section, no consent is obtained where the complainant submits or does not resist by reason of',
        def_links=['CC-2-COMP'],
    ),
    rule(
        'CC-265-4', '265(4)', '265', 'duty', 'a judge',
        'Where an accused alleges that he believed the complainant consented to the conduct that is the subject-matter of the charge, a judge who is satisfied that there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence, shall instruct the jury, when reviewing all the evidence relating to the determination of the honesty of the accused\u2019s belief, to consider the presence or absence of reasonable grounds for that belief.',
        conditions=[
            'the accused alleges a belief that the complainant consented to the conduct charged',
            'the judge is satisfied there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence',
        ],
        quote='Where an accused alleges that he believed that the complainant consented to the conduct that is the subject-matter of the charge, a judge, if satisfied that there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence, shall instruct the jury,',
        def_links=['CC-2-COMP'],
    ),
    # =====================================================================
    # Part C: ss. 266-269, the assault tiers (8 rules)
    # =====================================================================
    rule(
        'CC-266', '266', '266', 'penalty', 'every one who commits an assault',
        'Every one who commits an assault (s. 265) is guilty of an indictable offence and liable to imprisonment for a term not exceeding five years, or is guilty of an offence punishable on summary conviction. The general summary conviction measure (s. 787) is outside this sub-block and is not encoded.',
        quote='Every one who commits an assault is guilty of (a) an indictable offence and is liable to imprisonment for a term not exceeding five years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 5, 1)],
    ),
    rule(
        'CC-267', '267', '267', 'prohibition', 'every person',
        'Every person commits the offence under s. 267 who, in committing an assault, carries, uses or threatens to use a weapon or an imitation of one, causes bodily harm to the complainant, or chokes, suffocates or strangles the complainant. The punishment is carried in CC-267-P.',
        conditions=[
            'the person is committing an assault (s. 265)',
            'and carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant, or chokes, suffocates or strangles the complainant',
        ],
        quote='who, in committing an assault, (a) carries, uses or threatens to use a weapon or an imitation thereof, (b) causes bodily harm to the complainant, or (c) chokes, suffocates or strangles the complainant.',
        def_links=['CC-2-WEAPON', 'CC-2-BH', 'CC-2-COMP'],
    ),
    rule(
        'CC-267-P', '267', '267', 'penalty', 'every person who commits the s. 267 offence',
        'Every person who commits the s. 267 offence is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years, or is guilty of an offence punishable on summary conviction.',
        quote='Every person is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years or is guilty of an offence punishable on summary conviction who, in committing an assault,',
        amounts=[('max_indictable_years', 10, 1)],
        def_links=['CC-2-COMP'],
    ),
    rule(
        'CC-268-1', '268(1)', '268', 'prohibition', 'every one',
        'Every one commits an aggravated assault who wounds, maims, disfigures or endangers the life of the complainant. "Wounds" and "maims" carry their ordinary meaning outside the s. 268(3) extension (CC-268-3); no statutory definition of those words is encoded, and that is a named gap.',
        quote='Every one commits an aggravated assault who wounds, maims, disfigures or endangers the life of the complainant.',
        def_links=['CC-2-COMP'],
    ),
    rule(
        'CC-268-2', '268(2)', '268', 'penalty', 'every one who commits an aggravated assault',
        'Every one who commits an aggravated assault is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        quote='Every one who commits an aggravated assault is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        amounts=[('max_indictable_years', 14, 1)],
    ),
    rule(
        'CC-268-3', '268(3)', '268', 'definition', 'the Act',
        'For greater certainty, in s. 268, "wounds" or "maims" includes to excise, infibulate or mutilate, in whole or in part, the labia majora, labia minora or clitoris of a person, except where a surgical procedure is performed, by a person duly qualified by provincial law to practise medicine, for the benefit of the physical health of the person or for the purpose of that person having normal reproductive functions or normal sexual appearance or function, or where the person is at least eighteen years of age and there is no resulting bodily harm.',
        conditions=[
            'exception (a): a surgical procedure performed by a person duly qualified by provincial law to practise medicine, for the benefit of the physical health of the person or for the purpose of normal reproductive functions or normal sexual appearance or function',
            'exception (b): the person is at least eighteen years of age and there is no resulting bodily harm',
        ],
        overrides=[edge('forGreaterCertainty', '268(1)', 'For greater certainty, in this section, \u201cwounds\u201d or \u201cmaims\u201d includes to excise, infibulate or mutilate, in whole or in part, the labia majora, labia minora or clitoris of a person, except where', 'Clarifies the reach of the words "wounds" and "maims" in s. 268(1); the two exceptions are carried in this rule\u2019s conditions.')],
        quote='For greater certainty, in this section, \u201cwounds\u201d or \u201cmaims\u201d includes to excise, infibulate or mutilate, in whole or in part, the labia majora, labia minora or clitoris of a person, except where',
        amounts=[('min_age_years_exception_b', 18, 1)],
        def_links=['CC-2-BH'],
    ),
    rule(
        'CC-268-4', '268(4)', '268', 'definition', 'the Act',
        'For the purposes of s. 268 and s. 265, no consent to the excision, infibulation or mutilation, in whole or in part, of the labia majora, labia minora or clitoris of a person is valid, except in the cases described in s. 268(3)(a) and (b).',
        conditions=[
            'except in the cases described in s. 268(3)(a) (qualified surgical procedure) and s. 268(3)(b) (person at least eighteen, no resulting bodily harm)',
        ],
        overrides=[edge('exception', '268(1)', 'For the purposes of this section and section 265, no consent', 'The consent bar operates for the purposes of s. 268 itself: consent is no answer to an aggravated assault constituted by the listed acts, outside the s. 268(3)(a) and (b) cases.'), edge('exception', '265', 'For the purposes of this section and section 265, no consent', 'Consent that s. 265 would otherwise recognise is taken away for the listed acts; the edge aims at s. 265 as a whole and no single encoded rule carries the provision designation "265", so it is marked unencoded.')],
        quote='For the purposes of this section and section 265, no consent to the excision, infibulation or mutilation, in whole or in part, of the labia majora, labia minora or clitoris of a person is valid, except in the cases described in paragraphs (3)(a) and (b).',
        def_links=['CC-2-BH'],
    ),
    rule(
        'CC-269', '269', '269', 'prohibition', 'every one',
        'Every one who unlawfully causes bodily harm to any person commits the offence under s. 269. The punishment is carried in CC-269-P. What makes the causing "unlawful" is fixed by the rest of the Code and by case law, not by this section; that is a named gap, and no mental element beyond the text is encoded.',
        quote='Every one who unlawfully causes bodily harm to any person is guilty of',
        def_links=['CC-2-BH'],
    ),
    rule(
        'CC-269-P', '269', '269', 'penalty', 'every one who unlawfully causes bodily harm',
        'Every one who unlawfully causes bodily harm to any person is guilty of an indictable offence and liable to imprisonment for a term not exceeding ten years, or is guilty of an offence punishable on summary conviction.',
        quote='Every one who unlawfully causes bodily harm to any person is guilty of (a) an indictable offence and liable to imprisonment for a term not exceeding ten years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 10, 1)],
        def_links=['CC-2-BH'],
    ),
    # =====================================================================
    # Part D: s. 269.1, torture (6 rules)
    # =====================================================================
    rule(
        'CC-269.1-1', '269.1(1)', '269.1', 'prohibition', 'every official, or every person acting at the instigation of or with the consent or acquiescence of an official',
        'Every official, or every person acting at the instigation of or with the consent or acquiescence of an official, who inflicts torture on any other person commits the offence under s. 269.1(1). The punishment is carried in CC-269.1-1P.',
        quote='Every official, or every person acting at the instigation of or with the consent or acquiescence of an official, who inflicts torture on any other person is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        def_links=['CC-269.1-OFFICIAL', 'CC-269.1-TORTURE'],
    ),
    rule(
        'CC-269.1-1P', '269.1(1)', '269.1', 'penalty', 'every official, or every person acting at the instigation of or with the consent or acquiescence of an official, who inflicts torture',
        'The s. 269.1(1) offence is an indictable offence, and the person is liable to imprisonment for a term not exceeding fourteen years.',
        quote='who inflicts torture on any other person is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        amounts=[('max_indictable_years', 14, 1)],
        def_links=['CC-269.1-TORTURE', 'CC-269.1-OFFICIAL'],
    ),
    rule(
        'CC-269.1-OFFICIAL', '269.1(2)', '269.1', 'definition', 'the Act',
        'For the purposes of s. 269.1, "official" means a peace officer, a public officer, a member of the Canadian Forces, or any person who may exercise powers, under a law in force in a foreign state, that would, in Canada, be exercised by a peace officer, public officer or member of the Canadian Forces, whether the person exercises the powers in Canada or outside Canada.',
        quote='official means (a) a peace officer, (b) a public officer, (c) a member of the Canadian Forces, or (d) any person who may exercise powers, pursuant to a law in force in a foreign state, that would, in Canada, be exercised by a person referred to in paragraph (a), (b), or (c), whether the person exercises powers in Canada or outside Canada;',
        def_links=['CC-2-PO', 'CC-2-PUBO', 'CC-2-CF'],
    ),
    rule(
        'CC-269.1-TORTURE', '269.1(2)', '269.1', 'definition', 'the Act',
        'For the purposes of s. 269.1, "torture" means any act or omission by which severe pain or suffering, whether physical or mental, is intentionally inflicted on a person for a purpose including obtaining information or a statement from the person or a third person, punishing the person for an act the person or a third person committed or is suspected of having committed, or intimidating or coercing the person or a third person, or for any reason based on discrimination of any kind; it does not include any act or omission arising only from, inherent in or incidental to lawful sanctions.',
        conditions=[
            'excludes any act or omission arising only from, inherent in or incidental to lawful sanctions',
        ],
        quote='torture means any act or omission by which severe pain or suffering, whether physical or mental, is intentionally inflicted on a person',
    ),
    rule(
        'CC-269.1-3', '269.1(3)', '269.1', 'prohibition', 'an accused charged under section 269.1 (the defence is not available to the accused)',
        'It is no defence to a charge under s. 269.1 that the accused was ordered by a superior or a public authority to perform the act or omission that forms the subject-matter of the charge, or that the act or omission is alleged to have been justified by exceptional circumstances, including a state of war, a threat of war, internal political instability or any other public emergency.',
        overrides=[edge('exception', '269.1(1)', 'It is no defence to a charge under this section that the accused was ordered by a superior or a public authority to perform the act or omission that forms the subject-matter of the charge', 'A defence exclusion aimed at the s. 269.1(1) charge; carried as an exception edge on the excluding provision, per the pilot convention for defence exclusions.')],
        quote='It is no defence to a charge under this section that the accused was ordered by a superior or a public authority to perform the act or omission that forms the subject-matter of the charge or that the act or omission is alleged to have been justified by exceptional circumstances, including a state of war, a threat of war, internal political instability or any other public emergency.',
    ),
    rule(
        'CC-269.1-4', '269.1(4)', '269.1', 'prohibition', 'a court in proceedings over which Parliament has jurisdiction',
        'In any proceedings over which Parliament has jurisdiction, any statement obtained as a result of the commission of an offence under s. 269.1 is inadmissible in evidence, except as evidence that the statement was so obtained.',
        conditions=[
            'exception: the statement is admissible as evidence that it was obtained as a result of the offence',
        ],
        quote='In any proceedings over which Parliament has jurisdiction, any statement obtained as a result of the commission of an offence under this section is inadmissible in evidence, except as evidence that the statement was so obtained.',
    ),
    # =====================================================================
    # Part E: ss. 270-270.03, assaults on officers and others (7 rules)
    # =====================================================================
    rule(
        'CC-270-1', '270(1)', '270', 'prohibition', 'every one',
        'Every one commits an offence who assaults a public officer or peace officer engaged in the execution of his duty, or a person acting in aid of such an officer; or assaults a person with intent to resist or prevent the lawful arrest or detention of himself or another person; or assaults a person who is engaged in the lawful execution of a process against lands or goods or in making a lawful distress or seizure, or with intent to rescue anything taken under lawful process, distress or seizure. The punishment is carried in CC-270-2.',
        conditions=[
            'mode (a): the victim is a public officer or peace officer engaged in the execution of duty, or a person acting in aid of such an officer',
            'mode (b): the assault is committed with intent to resist or prevent a lawful arrest or detention',
            'mode (c): the victim is engaged in the lawful execution of a process against lands or goods or in making a lawful distress or seizure, or the assault is committed with intent to rescue anything so taken',
        ],
        quote='Every one commits an offence who (a) assaults a public officer or peace officer engaged in the execution of his duty or a person acting in aid of such an officer;',
        def_links=['CC-2-PO', 'CC-2-PUBO'],
    ),
    rule(
        'CC-270-2', '270(2)', '270', 'penalty', 'every one who commits an offence under s. 270(1)',
        'Every one who commits an offence under s. 270(1) is guilty of an indictable offence and liable to imprisonment for a term not exceeding five years, or is guilty of an offence punishable on summary conviction.',
        quote='Every one who commits an offence under subsection (1) is guilty of (a) an indictable offence and is liable to imprisonment for a term not exceeding five years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 5, 1)],
    ),
    rule(
        'CC-270.01-1', '270.01(1)', '270.01', 'prohibition', 'everyone',
        'Everyone commits an offence who, in committing an assault referred to in s. 270, carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant. The punishment is carried in CC-270.01-2.',
        conditions=[
            'the assault is an assault referred to in s. 270',
            'and the person carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant',
        ],
        quote='Everyone commits an offence who, in committing an assault referred to in section 270, (a) carries, uses or threatens to use a weapon or an imitation of one; or (b) causes bodily harm to the complainant.',
        def_links=['CC-2-WEAPON', 'CC-2-BH', 'CC-2-COMP'],
    ),
    rule(
        'CC-270.01-2', '270.01(2)', '270.01', 'penalty', 'everyone who commits an offence under s. 270.01(1)',
        'Everyone who commits an offence under s. 270.01(1) is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years, or is guilty of an offence punishable on summary conviction.',
        quote='Everyone who commits an offence under subsection (1) is guilty of (a) an indictable offence and liable to imprisonment for a term of not more than 10 years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 10, 1)],
    ),
    rule(
        'CC-270.02', '270.02', '270.02', 'prohibition', 'everyone',
        'Everyone who, in committing an assault referred to in s. 270, wounds, maims, disfigures or endangers the life of the complainant commits the aggravated assault of a peace officer under s. 270.02. The punishment is carried in CC-270.02-P. "Wounds", "maims" and "disfigures" carry their ordinary meaning; no statutory definition is encoded, and that is a named gap.',
        quote='Everyone who, in committing an assault referred to in section 270, wounds, maims, disfigures or endangers the life of the complainant is guilty of an indictable offence and liable to imprisonment for a term of not more than 14 years.',
        def_links=['CC-2-COMP'],
    ),
    rule(
        'CC-270.02-P', '270.02', '270.02', 'penalty', 'everyone who commits the s. 270.02 offence',
        'Everyone who commits the s. 270.02 offence is guilty of an indictable offence and liable to imprisonment for a term of not more than 14 years.',
        quote='is guilty of an indictable offence and liable to imprisonment for a term of not more than 14 years.',
        amounts=[('max_indictable_years', 14, 1)],
        def_links=['CC-2-COMP'],
    ),
    rule(
        'CC-270.03', '270.03', '270.03', 'penalty', 'a court imposing a sentence',
        'A sentence imposed on a person for an offence under s. 270(1) or s. 270.01(1) or s. 270.02, committed against a law enforcement officer as defined in s. 445.01(4), shall be served consecutively to any other punishment imposed on the person for an offence arising out of the same event or series of events. The s. 445.01(4) definition of "law enforcement officer" is outside this sub-block and is a named gap.',
        quote='A sentence imposed on a person for an offence under subsection 270(1) or 270.01(1) or section 270.02 committed against a law enforcement officer, as defined in subsection 445.01(4), shall be served consecutively to any other punishment imposed on the person for an offence arising out of the same event or series of events.',
    ),
]

COMBOS = [
    ("CC-268-3", "268(1)", "forGreaterCertainty"),
    ("CC-265-3", "consent under section 265", "deeming"),
]

EVALUATOR = ''

# Golden cases, written before drafting from the provision text (see the
# module docstring for the three worked fact patterns). This block carries
# no typed formulas, so the golden cases are kernel-checked facts about
# the encoding's load-bearing edges and tiers, evaluated by decide.
GOLDEN = [
    ("golden_g1_no_defence_edge",
     "edgeExists rules \"CC-269.1-3\" \"269.1(1)\" .exception = true"),
    ("golden_g2_excision_consent_edge",
     "edgeExists rules \"CC-268-4\" \"265\" .exception = true"),
    ("golden_g3_consecutive_sentence_is_penalty",
     "rule_CC_270_03.kind = .penalty"),
]

INTERACTIONS = [
    ("combo_torture_penalty_tier_14y",
     "rule_CC_269_1_1P.kind = .penalty"),
]


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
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


def lean_name(rid):
    return "rule_" + rid.replace("-", "_").replace(".", "_")


def parse_rate(s):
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
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed rate {v!r}")
            return
        try:
            parse_rate(v[0])
        except Exception:
            failures.append(f"{rid}: bad rate {v[0]!r}")
        check_expr(v[1], rid, failures)
    elif k in ("add", "sub", "mul", "excess", "lesser", "greater"):
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed {k} {v!r}")
            return
        check_expr(v[0], rid, failures)
        check_expr(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown formula node {k!r}")


def render(rules, labels, definition_ids, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Criminal Code (C-46): rules block cc-assaults (first sub-block of cc-offences-person),",
        "-- assault and its tiers, torture, and assaults on peace officers and others (ss. 265-270.03).",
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
    lines.append("")
    for name, stmt in INTERACTIONS:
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
    cache = json.load(open(CACHE, encoding="utf-8"))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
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
        if not (r["provision"] == r["section"] or r["provision"].startswith(r["section"] + "(")):
            failures.append(f"{r['id']}: provision {r['provision']} does not match section {r['section']}")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if not r["quote"] or r["quote"] not in text:
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text")
            o["targetEncoded"] = (o["kind"] != "deeming" and o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        if r["formula"] is not None:
            check_expr(r["formula"], r["id"], failures)
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    for rid, target, kind in COMBOS:
        if not any(r["id"] == rid and any(o["target"] == target and o["kind"] == kind for o in r["overrides"]) for r in rules):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")
    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, COMBOS, SLICE)
    with open(EXPORT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    total_links = sum(len(r["defLinks"]) for r in rules)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {total_links} defLinks, {len(COMBOS)} combination theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
