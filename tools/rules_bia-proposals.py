#!/usr/bin/env python3
# Drafter: Grok Bot cloud coding agent
# Reader: Grok Bot cloud coding agent (same family as the drafter)
"""Rules block bia-proposals: Bankruptcy and Insolvency Act (B-3),
Part III, Proposals, ss. 50 to 66.4: Division I proposals (who may
make one, classes of creditors, the notice of intention, the
creditors' vote, court approval and its conditions, annulment, and the
limits on contract rights during the proceedings) and Division II
consumer proposals (eligibility, the administrator's duties, deemed
acceptance and approval, deemed annulment and revival).

Repealed: s. 66.33, s. 61(3) and ss. 65.1(4)(c) and (8) carry no rule.

This tool is the checker and the renderer, not the encoder. Same
checks and rendering as tools/rules_bia-claims-priorities.py, plus a
check that the generated Lean names do not collide (Part III has
labels such as 50(1.1) and 50.1(1)). It renders
CaLaw/Rules/BiaProposals.lean and writes results/bia-proposals-rules.json.

Statement hash: stmt-25b352e1. Claim issue: #120.

Run: python3 tools/rules_bia-proposals.py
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
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "BiaProposals.lean")
JSON_OUT = os.path.join(ROOT, "results", "bia-proposals-rules.json")

def E(kind, target, words, note=""):
    """An override edge; targetEncoded is computed by main()."""
    return {"kind": kind, "target": target, "targetEncoded": False,
            "words": words, "note": note}


def R(id, provision, section, kind, actor, statement, conditions, quote,
      overrides=(), amounts=(), defLinks=(), formula=None):
    return {"id": id, "provision": provision, "section": section,
            "kind": kind, "actor": actor, "statement": statement,
            "conditions": list(conditions), "overrides": list(overrides),
            "quote": quote, "formula": formula,
            "amounts": [list(a) for a in amounts],
            "defLinks": list(defLinks)}


PRESC = " What is prescribed (General Rules) is not encoded."
REL = " Related persons (s. 4) are not encoded."
DEEMED_ASSIGN = ("deemed to have made an assignment, with the trustee's report, the official receiver's "
                 "certificate of assignment (same effect as an assignment under s. 49) and notice of the s. 102 "
                 "meeting, where the creditors may by ordinary resolution, despite s. 14, affirm the trustee or "
                 "appoint another.")

DATA = []

# ---------------- s. 50: who may make a proposal, classes, filing ----------------
DATA += [
    R("BIA-50-1", "50(1)", "50", "permission", "an insolvent person, a receiver, a liquidator, a bankrupt or a trustee of a bankrupt's estate",
      "Subject to 50(1.1), a proposal may be made by (a) an insolvent person; (b) a receiver within the meaning of "
      "s. 243(2), but only in relation to an insolvent person; (c) a liquidator of an insolvent person's property; "
      "(d) a bankrupt; and (e) a trustee of the estate of a bankrupt.",
      ["The maker is one of the five listed persons",
       "A receiver may make a proposal only in relation to an insolvent person"],
      "a proposal may be made by (a) an insolvent person",
      [E("subjectTo", "50(1.1)", "Subject to subsection (1.1)",
         "No Division I proposal while a consumer proposal administrator is undischarged.")]),
    R("BIA-50-1.1-bar", "50(1.1)", "50", "prohibition", "a debtor",
      "A Division I proposal may not be made for a debtor against whom a consumer proposal has been filed under "
      "Division II until the administrator under the consumer proposal has been discharged.",
      ["A consumer proposal has been filed for the debtor",
       "The administrator under that consumer proposal has not been discharged"],
      "A proposal may not be made under this Division with respect to a debtor in respect of whom a consumer "
      "proposal has been filed under Division II until the administrator under the consumer proposal has been "
      "discharged",
      defLinks=["BIA-66.11-a", "BIA-66.11-cp"]),
    R("BIA-50-1.2-to-whom", "50(1.2)", "50", "duty", "the person making the proposal",
      "A proposal must be made to the creditors generally, as a mass or in classes as the proposal provides, and "
      "may also be made to secured creditors for any class or classes of secured claim, subject to 50(1.3).",
      [],
      "A proposal must be made to the creditors generally, either as a mass or separated into classes as "
      "provided in the proposal",
      [E("subjectTo", "50(1.3)", "subject to subsection (1.3)",
         "A proposal to some secured creditors of a class goes to all of that class.")]),
    R("BIA-50-1.3-class", "50(1.3)", "50", "duty", "the person making the proposal",
      "Where a proposal is made to one or more secured creditors for secured claims of a particular class, it "
      "must be made to all secured creditors for secured claims of that class.",
      ["The proposal is made to at least one secured creditor of the class"],
      "the proposal must be made to all secured creditors in respect of secured claims of that class"),
    R("BIA-50-1.4-classes", "50(1.4)", "50", "permission", "the person making the proposal",
      "Secured claims may be put in the same class if the creditors' interests or rights are sufficiently "
      "similar to give them a commonality of interest, taking into account (a) the nature of the debts; (b) the "
      "nature and rank of the security; (c) the remedies available without the proposal and how far the "
      "creditors would recover by them; (d) the treatment of the claims under the proposal and how far they "
      "would be paid; and (e) further prescribed criteria consistent with (a) to (d)." + PRESC,
      ["The creditors' interests or rights are sufficiently similar to give them a commonality of interest"],
      "Secured claims may be included in the same class if the interests or rights of the creditors holding "
      "those claims are sufficiently similar to give them a commonality of interest"),
    R("BIA-50-1.5-court", "50(1.5)", "50", "power", "the court",
      "On application at any time after a notice of intention or a proposal is filed, the court may determine, "
      "in accordance with 50(1.4), the classes of secured claims appropriate to a proposal and the class into "
      "which any particular secured claim falls.",
      ["An application is made after a notice of intention or a proposal is filed"],
      "determine, in accordance with subsection (1.4), the classes of secured claims appropriate to a proposal"),
    R("BIA-50-1.6", "50(1.6)", "50", "permission", "a creditor",
      "Subject to s. 50.1 for included secured creditors, any creditor may respond to the proposal as made to "
      "the creditors generally by filing a proof of claim with the trustee in the manner of ss. 124 to 126 "
      "(unsecured creditors) or ss. 124 to 134 (secured creditors). Sections 124 to 134 are encoded by block "
      "bia-claims-priorities.",
      ["The proposal is made to the creditors generally"],
      "any creditor may respond to the proposal as made to the creditors generally, by filing with the "
      "trustee a proof of claim",
      [E("subjectTo", "50.1", "Subject to section 50.1 as regards included secured creditors",
         "Secured creditors to whom the proposal was made file proofs of secured claim under s. 50.1."),
       E("subjectTo", "124", "sections 124 to 126",
         "Proof of claims, encoded by block bia-claims-priorities (PR #89).")]),
    R("BIA-50-1.7", "50(1.7)", "50", "definition", "the Act",
      "From 50(1.7) on in Division I, a reference to an unsecured creditor includes a secured creditor who has "
      "filed a proof of claim under 50(1.6), and a reference to an unsecured claim includes that creditor's "
      "claim.",
      ["The secured creditor filed a proof of claim under 50(1.6)"],
      "a reference to an unsecured creditor shall be deemed to include a secured creditor who has filed a "
      "proof of claim under subsection (1.6)",
      [E("deeming", "a secured creditor who has filed a proof of claim under 50(1.6), deemed an unsecured creditor in Division I",
         "a reference to an unsecured creditor shall be deemed to include a secured creditor who has filed a proof of claim under subsection (1.6)",
         "First deeming."),
       E("deeming", "that secured creditor's claim, deemed an unsecured claim in Division I",
         "a reference to an unsecured claim shall be deemed to include that secured creditor’s claim",
         "Second deeming.")]),
    R("BIA-50-1.8", "50(1.8)", "50", "definition", "the Act",
      "Every question on a proposal, except accepting or refusing it, is decided by ordinary resolution of the "
      "creditors to whom the proposal was made.",
      ["The question is not the acceptance or refusal of the proposal"],
      "All questions relating to a proposal, except the question of accepting or refusing the proposal, shall "
      "be decided by ordinary resolution of the creditors to whom the proposal was made"),
    R("BIA-50-2", "50(2)", "50", "duty", "the person making the proposal",
      "Subject to s. 50.4, proceedings for a proposal begin, for an insolvent person, by filing with a licensed "
      "trustee and, for a bankrupt, by filing with the trustee of the estate: (a) a written copy of the "
      "proposal setting out its terms and the particulars of any securities or sureties proposed, signed by "
      "the person making it and any proposed sureties; and (b) the prescribed statement of affairs." + PRESC,
      [],
      "proceedings for a proposal shall be commenced, in the case of an insolvent person, by filing with a "
      "licensed trustee",
      [E("subjectTo", "50.4", "Subject to section 50.4",
         "A notice of intention may come first.")]),
    R("BIA-50-2.1", "50(2.1)", "50", "duty", "the trustee",
      "When the proposal is filed under s. 62(1), the trustee must also file copies of the 50(2) documents with "
      "the official receiver in the debtor's locality.",
      ["At the time the proposal is filed under s. 62(1)"],
      "must, at the time the proposal is filed under subsection 62(1), also be filed by the trustee with the "
      "official receiver"),
    R("BIA-50-3", "50(3)", "50", "duty", "the inspectors",
      "A proposal made for a bankrupt must be approved by the inspectors before any further action is taken on "
      "it.",
      ["The proposal is made in respect of a bankrupt"],
      "A proposal made in respect of a bankrupt shall be approved by the inspectors before any further action "
      "is taken thereon"),
    R("BIA-50-4", "50(4)", "50", "prohibition", "the person making the proposal",
      "No proposal, and no security, guarantee or suretyship tendered with it, may be withdrawn pending the "
      "decision of the creditors and the court.",
      ["The creditors and the court have not yet decided"],
      "No proposal or any security, guarantee or suretyship tendered with the proposal may be withdrawn "
      "pending the decision of the creditors and the court"),
    R("BIA-50-4.1-assign", "50(4.1)", "50", "permission", "an insolvent person",
      "Subsection 50(4) does not prevent an insolvent person who has made a proposal from later making an "
      "assignment.",
      [],
      "shall not be construed as preventing an insolvent person in respect of whom a proposal has been made "
      "from subsequently making an assignment",
      [E("forGreaterCertainty", "50(4)", "Subsection (4) shall not be construed",
         "Clarifies that the bar on withdrawal does not bar an assignment.")]),
    R("BIA-50-5", "50(5)", "50", "duty", "the trustee",
      "The trustee must appraise and investigate the debtor's affairs and property well enough to estimate "
      "with reasonable accuracy the debtor's financial situation and the cause of its difficulties or "
      "insolvency, and report the result to the meeting of creditors.",
      [],
      "The trustee shall make or cause to be made such an appraisal and investigation of the affairs and "
      "property of the debtor"),
    R("BIA-50-6", "50(6)", "50", "duty", "the trustee",
      "When filing a proposal under s. 62(1) for an insolvent person, the trustee must file with it (a) a "
      "cash-flow statement (or a revised one if one was filed under 50.4(2)) projecting cash flow at least "
      "monthly, prepared by the person making the proposal, reviewed for reasonableness and signed by the "
      "trustee and that person; (b) the trustee's report on its reasonableness; and (c) a report of the "
      "prescribed representations by the person making the proposal." + PRESC,
      ["The proposal is in respect of an insolvent person"],
      "The trustee shall, when filing a proposal under subsection 62(1) in respect of an insolvent person, "
      "file with the proposal"),
    R("BIA-50-7", "50(7)", "50", "permission", "a creditor",
      "Subject to 50(8), any creditor may obtain a copy of the cash-flow statement on request to the trustee.",
      [],
      "any creditor may obtain a copy of the cash-flow statement on request made to the trustee",
      [E("subjectTo", "50(8)", "Subject to subsection (8)",
         "The court may order non-release.")]),
    R("BIA-50-8", "50(8)", "50", "power", "the court",
      "The court may order that all or part of a cash-flow statement not be released to some or all creditors "
      "under 50(7) if satisfied that (a) release would unduly prejudice the insolvent person and (b) "
      "non-release would not unduly prejudice those creditors.",
      ["Release would unduly prejudice the insolvent person",
       "Non-release would not unduly prejudice the creditor or creditors in question"],
      "The court may order that a cash-flow statement or any part thereof not be released"),
    R("BIA-50-9", "50(9)", "50", "exemption", "the trustee",
      "A trustee who acts in good faith and takes reasonable care in reviewing the cash-flow statement is not "
      "liable for loss or damage to anyone from reliance on it.",
      ["The trustee acts in good faith", "The trustee takes reasonable care in the review"],
      "he is not liable for loss or damage to any person resulting from that person’s reliance on the "
      "cash-flow statement"),
    R("BIA-50-10", "50(10)", "50", "duty", "the trustee",
      "Subject to any court direction under s. 47.1(2)(a), the trustee under a proposal for an insolvent person "
      "must have access to and examine the person's property, premises, books and records as needed to monitor "
      "its affairs, from the filing of the proposal until court approval or bankruptcy, and must (a) report to "
      "the official receiver without delay on a material adverse change in projected cash flow or financial "
      "circumstances, and to the court when ordered; (a.1) report the change to the creditors without delay; "
      "and (b) send creditors and the official receiver, at least 10 days before the s. 51(1) meeting, a report "
      "on the person's affairs including its opinion on the reasonableness of any decision to exclude ss. 95 to "
      "101 from the proposal." + PRESC,
      ["From the filing of the proposal until court approval or bankruptcy",
       "The report under (b) is sent at least 10 days before the meeting"],
      "the trustee under a proposal in respect of an insolvent person shall, for the purpose of monitoring the "
      "insolvent person’s business and financial affairs, have access to and examine the insolvent person’s "
      "property",
      [E("subjectTo", "47.1(2)(a)", "Subject to any direction of the court under paragraph 47.1(2)(a)",
         "Interim receivers (s. 47.1) are outside this block and not encoded.")],
      amounts=[("days before the meeting, at least", 10, 1)]),
    R("BIA-50-11", "50(11)", "50", "duty", "an interim receiver and the trustee",
      "An interim receiver directed under s. 47.1(2) to carry out the 50(10) duties instead of the trustee must "
      "deliver its report to the trustee at least 15 days before the s. 51(1) meeting, and the trustee must "
      "send it to the creditors and the official receiver at least 10 days before the meeting." + PRESC,
      ["An interim receiver has been directed under s. 47.1(2) to act in substitution for the trustee"],
      "shall deliver a report on the state of the insolvent person’s business and financial affairs, "
      "containing any prescribed information, to the trustee at least fifteen days before the meeting of "
      "creditors",
      amounts=[("days before the meeting, interim receiver to trustee", 15, 1),
               ("days before the meeting, trustee to creditors", 10, 1)]),
    R("BIA-50-12", "50(12)", "50", "power", "the court",
      "On application by the trustee, an interim receiver appointed under s. 47.1 or a creditor, at any time "
      "before the meeting of creditors, the court may declare the proposal deemed refused by the creditors if "
      "satisfied that (a) the debtor has not acted, or is not acting, in good faith and with due diligence; "
      "(b) the proposal will not likely be accepted; or (c) the creditors as a whole would be materially "
      "prejudiced if the application were rejected.",
      ["The application is made before the meeting of creditors",
       "Any one of grounds (a), (b) or (c) is established"],
      "declare that the proposal is deemed to have been refused by the creditors",
      [E("deeming", "the proposal, deemed refused by the creditors",
         "declare that the proposal is deemed to have been refused by the creditors",
         "Court-declared deemed refusal; 50(12.1) then applies s. 57(a) to (c).")]),
    R("BIA-50-12.1", "50(12.1)", "50", "applicationGate", "the Act",
      "If the court declares the proposal deemed refused, s. 57(a) to (c) apply: the insolvent person is deemed "
      "to have made an assignment, with the trustee's report, the certificate of assignment and the meeting of "
      "creditors that follow.",
      ["The court has made a 50(12) declaration"],
      "If the court declares that the proposal is deemed to have been refused by the creditors, paragraphs "
      "57(a) to (c) apply",
      [E("subjectTo", "57", "paragraphs 57(a) to (c) apply",
         "Applies the consequences of a refusal by the creditors."),
       E("subjectTo", "57(b)", "paragraphs 57(a) to (c) apply", ""),
       E("subjectTo", "57(b.1)", "paragraphs 57(a) to (c) apply", ""),
       E("subjectTo", "57(c)", "paragraphs 57(a) to (c) apply", "")]),
    R("BIA-50-13", "50(13)", "50", "permission", "a corporation making a proposal",
      "A proposal for a corporation may provide for compromising claims against its directors that arose "
      "before proceedings under the Act began and relate to obligations of the corporation for which the "
      "directors are liable in law as directors.",
      ["The proposal is made in respect of a corporation",
       "The claims arose before the commencement of proceedings under the Act",
       "The directors are by law liable as directors for the obligations"],
      "may include in its terms provision for the compromise of claims against directors of the corporation",
      ),
    R("BIA-50-14", "50(14)", "50", "prohibition", "a corporation making a proposal",
      "A compromise of claims against directors may not include claims that (a) relate to creditors' "
      "contractual rights under contracts with directors; or (b) rest on allegations of misrepresentation by "
      "directors to creditors or of wrongful or oppressive conduct by directors.",
      [],
      "A provision for the compromise of claims against directors may not include claims that",
      [E("exception", "50(13)", "may not include claims that",
         "Carves the listed claims out of the 50(13) permission.")]),
    R("BIA-50-15", "50(15)", "50", "power", "the court",
      "The court may declare that a claim against directors is not to be compromised if satisfied the "
      "compromise would not be just and equitable in the circumstances.",
      ["The compromise would not be just and equitable in the circumstances"],
      "The court may declare that a claim against directors shall not be compromised"),
    R("BIA-50-16", "50(16)", "50", "applicationGate", "the Act",
      "Section 62(2) and s. 122 apply, with the necessary modifications, to claims against directors "
      "compromised under a corporate debtor's proposal. Section 122 is encoded by block bia-claims-priorities.",
      ["The claims against directors are compromised under the proposal"],
      "Subsection 62(2) and section 122 apply, with such modifications as the circumstances require",
      [E("subjectTo", "62(2)", "Subsection 62(2)", "Binding effect of the approved proposal."),
       E("subjectTo", "122", "section 122",
         "Claims after a proposal, encoded by block bia-claims-priorities (PR #89).")]),
    R("BIA-50-17", "50(17)", "50", "power", "the court",
      "On application at any time after a proposal is filed, the court may determine the classes of claims "
      "against directors and the class into which a particular claimant's claim falls.",
      ["An application is made after the proposal is filed"],
      "may determine the classes of claims of claimants against directors"),
    R("BIA-50-18", "50(18)", "50", "definition", "the Act",
      "Where all the directors have resigned or been removed by the shareholders without replacement, any "
      "person who manages or supervises the management of the corporation's business and affairs is deemed a "
      "director for s. 50.",
      ["All of the directors have resigned or been removed without replacement"],
      "any person who manages or supervises the management of the business and affairs of the corporation "
      "shall be deemed to be a director for the purposes of this section",
      [E("deeming", "a person who manages or supervises the management of the corporation's business and affairs, deemed a director for s. 50",
         "shall be deemed to be a director",
         "Applies where all directors resigned or were removed without replacement.")]),
]

# ---------------- ss. 50.1 to 50.3: secured creditors ----------------
DATA += [
    R("BIA-50.1-1", "50.1(1)", "50.1", "permission", "a secured creditor",
      "Subject to 50.1(2) to (4), a secured creditor to whom a proposal was made for a particular secured claim "
      "may respond by filing a proof of secured claim with the trustee in the prescribed form and may vote on "
      "all questions on the proposal for that entire claim; ss. 124 to 126 apply with the necessary "
      "modifications." + PRESC,
      ["The proposal was made to the secured creditor for that secured claim"],
      "may respond to the proposal by filing with the trustee a proof of secured claim in the prescribed form, "
      "and may vote, on all questions relating to the proposal, in respect of that entire claim",
      [E("subjectTo", "50.1(2)", "Subject to subsections (2) to (4)",
         "A proposed assessed value changes the voting amounts."),
       E("subjectTo", "50.1(3)", "Subject to subsections (2) to (4)", "The unsecured balance vote."),
       E("subjectTo", "50.1(4)", "Subject to subsections (2) to (4)", "Revision of the assessed value."),
       E("subjectTo", "sections 124 to 126", "sections 124 to 126 apply, in so far as they are applicable",
         "Proof of claims applied to proofs of secured claim; encoded by block bia-claims-priorities (PR #89).")]),
    R("BIA-50.1-2", "50.1(2)", "50.1", "permission", "a secured creditor",
      "Where the proposal to a secured creditor includes a proposed assessed value of the security, the "
      "creditor may file a proof of secured claim and vote as a secured creditor on all questions for the "
      "lesser of (a) the amount of the claim and (b) the proposed assessed value.",
      ["The proposal includes a proposed assessed value of the security"],
      "may vote as a secured creditor on all questions relating to the proposal in respect of an amount equal "
      "to the lesser of",
      formula={"lesser": [{"var": "securedClaim"}, {"var": "proposedAssessedValue"}]}),
    R("BIA-50.1-3", "50.1(3)", "50.1", "permission", "a secured creditor",
      "Where the proposed assessed value is less than the claim, the secured creditor may file a proof of claim "
      "and vote as an unsecured creditor on all questions for the difference between the claim and the "
      "proposed assessed value.",
      ["The proposed assessed value is less than the amount of the claim"],
      "may vote as an unsecured creditor on all questions relating to the proposal in respect of an amount "
      "equal to the difference between the amount of the claim and the proposed assessed value",
      formula={"sub": [{"var": "securedClaim"}, {"var": "proposedAssessedValue"}]}),
    R("BIA-50.1-4", "50.1(4)", "50.1", "power", "a secured creditor and the court",
      "A secured creditor dissatisfied with the proposed assessed value may apply to the court, within 15 days "
      "after the proposal is sent to the creditors, to revise it; the court may revise it, and the revised value "
      "then applies for Part III.",
      ["The application is made within 15 days after the proposal is sent to the creditors"],
      "may apply to the court, within fifteen days after the proposal is sent to the creditors, to have the "
      "proposed assessed value revised",
      amounts=[("days after the proposal is sent", 15, 1)]),
    R("BIA-50.1-5", "50.1(5)", "50.1", "definition", "the Act",
      "Where no secured creditor with a secured claim of a particular class files a proof of secured claim at or "
      "before the meeting of creditors, the secured creditors of that class are deemed to have voted to refuse "
      "the proposal.",
      ["No secured creditor of the class files a proof of secured claim at or before the meeting"],
      "the secured creditors having claims of that class shall be deemed to have voted for the refusal of the "
      "proposal",
      [E("deeming", "the secured creditors of a class with no proof of secured claim filed, deemed to have voted to refuse",
         "shall be deemed to have voted for the refusal of the proposal",
         "Deemed refusal by the class.")]),
    R("BIA-50.2-excluded", "50.2", "50.2", "prohibition", "a secured creditor",
      "A secured creditor to whom a proposal has not been made for a particular secured claim may not file a "
      "proof of secured claim for that claim.",
      ["The proposal was not made to the creditor for that secured claim"],
      "may not file a proof of secured claim in respect of that claim"),
    R("BIA-50.3-bankruptcy", "50.3", "50.3", "definition", "the Act",
      "On the bankruptcy of an insolvent person who made a proposal to secured creditors, any proof of secured "
      "claim filed under s. 50.1 ceases to be valid or effective, and ss. 112 and 127 to 134 apply to a proof of "
      "claim filed by any secured creditor in the bankruptcy. Those sections are encoded by block "
      "bia-claims-priorities.",
      ["The insolvent person made a proposal to one or more secured creditors", "The insolvent person becomes bankrupt"],
      "any proof of secured claim filed pursuant to section 50.1 ceases to be valid or effective",
      [E("subjectTo", "sections 112 and 127 to 134", "sections 112 and 127 to 134 apply",
         "Encoded by block bia-claims-priorities (PR #89).")]),
]

# ---------------- s. 50.4: notice of intention ----------------
DATA += [
    R("BIA-50.4-1", "50.4(1)", "50.4", "permission", "an insolvent person",
      "Before filing a proposal with a licensed trustee, an insolvent person may file a notice of intention in "
      "the prescribed form with the official receiver in its locality, stating (a) its intention to make a "
      "proposal, (b) the name and address of the licensed trustee who has consented in writing to act, and (c) "
      "the names of creditors with claims of $250 or more and the amounts, as known or shown by its books, with "
      "a copy of the trustee's consent attached." + PRESC,
      ["Before a copy of a proposal is filed with a licensed trustee",
       "The creditor list covers claims of $250 or more"],
      "an insolvent person may file a notice of intention, in the prescribed form, with the official receiver "
      "in the insolvent person’s locality",
      amounts=[("claim threshold for the creditor list, dollars", 250, 1)]),
    R("BIA-50.4-2", "50.4(2)", "50.4", "duty", "an insolvent person",
      "Within 10 days after filing a notice of intention, the insolvent person must file with the official "
      "receiver (a) a cash-flow statement projecting cash flow at least monthly, prepared by it, reviewed for "
      "reasonableness by the trustee and signed by both; (b) the trustee's report on its reasonableness; and "
      "(c) a report of its prescribed representations on the statement's preparation." + PRESC,
      ["Within 10 days after filing the notice of intention"],
      "Within ten days after filing a notice of intention under subsection (1), the insolvent person shall "
      "file with the official receiver",
      amounts=[("days after the notice of intention", 10, 1)]),
    R("BIA-50.4-3", "50.4(3)", "50.4", "permission", "a creditor",
      "Subject to 50.4(4), any creditor may obtain a copy of the cash-flow statement on request to the trustee.",
      [],
      "any creditor may obtain a copy of the cash-flow statement on request made to the trustee",
      [E("subjectTo", "50.4(4)", "Subject to subsection (4)", "The court may order non-release.")]),
    R("BIA-50.4-4", "50.4(4)", "50.4", "power", "the court",
      "The court may order that all or part of the cash-flow statement not be released to some or all "
      "creditors if satisfied that (a) release would unduly prejudice the insolvent person and (b) "
      "non-release would not unduly prejudice those creditors.",
      ["Release would unduly prejudice the insolvent person",
       "Non-release would not unduly prejudice the creditor or creditors in question"],
      "The court may order that a cash-flow statement or any part thereof not be released"),
    R("BIA-50.4-5", "50.4(5)", "50.4", "exemption", "the trustee",
      "A trustee who acts in good faith and takes reasonable care in reviewing the cash-flow statement is not "
      "liable for loss or damage to anyone from reliance on it.",
      ["The trustee acts in good faith", "The trustee takes reasonable care in the review"],
      "the trustee is not liable for loss or damage to any person resulting from that person’s reliance on the "
      "cash-flow statement"),
    R("BIA-50.4-6", "50.4(6)", "50.4", "duty", "the trustee",
      "Within 5 days after a notice of intention is filed, the trustee named in it must send every known "
      "creditor a copy of the notice with all the information in 50.4(1)(a) to (c)." + PRESC,
      ["Within 5 days after the notice of intention is filed"],
      "Within five days after the filing of a notice of intention under subsection (1), the trustee named in "
      "the notice shall send to every known creditor",
      amounts=[("days after the notice of intention", 5, 1)]),
    R("BIA-50.4-7", "50.4(7)", "50.4", "duty", "the trustee",
      "Subject to any court direction under s. 47.1(2)(a), the trustee under a notice of intention (a) must have "
      "access to and examine the insolvent person's property, premises, books and records as needed to monitor "
      "its affairs, from the notice until a proposal is filed or bankruptcy; (b) must report to the official "
      "receiver without delay on a material adverse change, and to the court at or before the hearing of any "
      "50.4(9) application and when ordered; and (c) must report the change to the creditors without delay."
      + PRESC,
      ["From the filing of the notice of intention until a proposal is filed or the person becomes bankrupt"],
      "for the purpose of monitoring the insolvent person’s business and financial affairs, have access to and "
      "examine the insolvent person’s property",
      [E("subjectTo", "47.1(2)(a)", "Subject to any direction of the court under paragraph 47.1(2)(a)",
         "Interim receivers (s. 47.1) are outside this block and not encoded.")]),
    R("BIA-50.4-8", "50.4(8)", "50.4", "definition", "the Act",
      "If the insolvent person does not comply with 50.4(2), or the trustee does not file a proposal with the "
      "official receiver under s. 62(1) within 30 days after the notice of intention was filed (or any "
      "extension under 50.4(9)), the insolvent person is deemed to have made an assignment on the expiry of "
      "that period or extension.",
      ["The insolvent person fails to comply with 50.4(2), or no proposal is filed within 30 days or the extension"],
      "the insolvent person is, on the expiration of that period or that extension, as the case may be, deemed "
      "to have thereupon made an assignment",
      [E("deeming", "the insolvent person, deemed to have made an assignment",
         "deemed to have thereupon made an assignment",
         "Deemed assignment on expiry; assignments (s. 49) are outside this block.")],
      amounts=[("days to file a proposal after the notice of intention", 30, 1)]),
    R("BIA-50.4-8-b", "50.4(8)(b)", "50.4", "duty", "the trustee",
      "On a deemed assignment under 50.4(8), the trustee must without delay file with the official receiver a "
      "report of the deemed assignment in the prescribed form." + PRESC,
      ["The insolvent person is deemed to have made an assignment under 50.4(8)"],
      "the trustee shall, without delay, file with the official receiver, in the prescribed form, a report of "
      "the deemed assignment"),
    R("BIA-50.4-8-b.1", "50.4(8)(b.1)", "50.4", "duty", "the official receiver",
      "The official receiver must issue a certificate of assignment in the prescribed form, which has the same "
      "effect for the purposes of the Act as an assignment filed under s. 49." + PRESC,
      ["The insolvent person is deemed to have made an assignment under 50.4(8)"],
      "the official receiver shall issue a certificate of assignment, in the prescribed form, which has the "
      "same effect for the purposes of this Act as an assignment filed under section 49",
      [E("deeming", "the official receiver's certificate of assignment, given the effect of an assignment filed under s. 49",
         "which has the same effect for the purposes of this Act as an assignment filed under section 49",
         "Assignments (s. 49) are outside this block.")]),
    R("BIA-50.4-8-c", "50.4(8)(c)", "50.4", "duty", "the trustee",
      "Within 5 days after the certificate is issued, the trustee must send notice of the meeting of creditors "
      "under s. 102 (encoded by block bia-claims-priorities), at which the creditors may by ordinary "
      "resolution, despite s. 14, affirm the trustee's appointment or appoint another licensed trustee.",
      ["Within 5 days after the certificate of assignment is issued"],
      "the trustee shall, within five days after the day the certificate mentioned in paragraph (b.1) is "
      "issued, send notice of the meeting of creditors under section 102",
      [E("notwithstanding", "14", "notwithstanding section 14",
         "Appointment of trustees (s. 14) is outside this block and not encoded.")],
      amounts=[("days after the certificate to send notice", 5, 1)]),
    R("BIA-50.4-9", "50.4(9)", "50.4", "power", "the court",
      "Before the 30-day period or any extension expires, the insolvent person may apply for an extension, and "
      "the court, on notice to interested persons it directs, may grant extensions of at most 45 days each and "
      "at most five months in total after the 30-day period, if satisfied on each application that (a) the "
      "person has acted, and is acting, in good faith and with due diligence; (b) the person would likely be "
      "able to make a viable proposal if the extension were granted; and (c) no creditor would be materially "
      "prejudiced by it.",
      ["The application is made before the current period expires",
       "The person has acted, and is acting, in good faith and with due diligence",
       "The person would likely be able to make a viable proposal with the extension",
       "No creditor would be materially prejudiced by the extension"],
      "not exceeding 45 days for any individual extension and not exceeding in the aggregate five months after "
      "the expiry of the 30-day period",
      amounts=[("days, most for any one extension", 45, 1),
               ("months, most for all extensions together", 5, 1)]),
    R("BIA-50.4-10", "50.4(10)", "50.4", "prohibition", "the court",
      "Section 187(11), the court's general power to extend time, does not apply to the time limits in "
      "50.4(9).",
      [],
      "Subsection 187(11) does not apply in respect of time limitations imposed by subsection (9)",
      [E("exception", "187(11)", "Subsection 187(11) does not apply",
         "The general power to extend time (s. 187(11)) is outside this block and not encoded.")]),
    R("BIA-50.4-11", "50.4(11)", "50.4", "power", "the court",
      "On application by the trustee, an interim receiver appointed under s. 47.1, or a creditor, the court may "
      "declare the 30-day period or any extension terminated early if satisfied that (a) the insolvent person "
      "has not acted, or is not acting, in good faith and with due diligence; (b) it will not likely be able to "
      "make a viable proposal before the period ends; (c) it will not likely be able to make a proposal the "
      "creditors will accept before then; or (d) the creditors as a whole would be materially prejudiced if "
      "the application were rejected. On such a declaration, 50.4(8)(a) to (c) apply as if the period had "
      "expired.",
      ["Any one of grounds (a) to (d) is established"],
      "declare terminated, before its actual expiration, the thirty day period mentioned in subsection (8)",
      [E("subjectTo", "50.4(8)", "paragraphs (8)(a) to (c) thereupon apply as if that period had expired",
         "The deemed assignment follows the termination."),
       E("subjectTo", "50.4(8)(b)", "paragraphs (8)(a) to (c) thereupon apply as if that period had expired", ""),
       E("subjectTo", "50.4(8)(b.1)", "paragraphs (8)(a) to (c) thereupon apply as if that period had expired", ""),
       E("subjectTo", "50.4(8)(c)", "paragraphs (8)(a) to (c) thereupon apply as if that period had expired", "")]),
]

# ---------------- ss. 50.5 and 50.6 ----------------
DATA += [
    R("BIA-50.5-trustee", "50.5", "50.5", "duty", "the trustee",
      "Between the filing of the notice of intention and the filing of a proposal, the trustee under the notice "
      "must advise on and take part in preparing the proposal, including negotiations on it.",
      ["Between the notice of intention and the filing of the proposal"],
      "advise on and participate in the preparation of the proposal, including negotiations thereon"),
    R("BIA-50.6-1", "50.6(1)", "50.6", "power", "the court",
      "On application by a debtor for whom a notice of intention or a proposal has been filed, and on notice to "
      "the secured creditors likely to be affected, the court may declare all or part of the debtor's property "
      "subject to a security or charge, in an amount it considers appropriate, in favour of a lender who agrees "
      "to lend an amount the court approves as required, having regard to the cash-flow statement. The charge "
      "may not secure an obligation that existed before the order.",
      ["A notice of intention or a proposal has been filed for the debtor",
       "Notice is given to the secured creditors likely to be affected",
       "The charge secures only obligations arising after the order"],
      "The security or charge may not secure an obligation that exists before the order is made"),
    R("BIA-50.6-2", "50.6(2)", "50.6", "prohibition", "an individual debtor",
      "An individual may apply under 50.6(1) only if carrying on a business, and only property acquired for or "
      "used in the business may be charged.",
      ["The debtor is an individual"],
      "they may not make an application under subsection (1) unless they are carrying on a business",
      [E("exception", "50.6(1)", "they may not make an application under subsection (1)",
         "Limits the interim financing power for individuals.")]),
    R("BIA-50.6-3", "50.6(3)", "50.6", "power", "the court",
      "The court may order that the interim financing charge rank ahead of the claim of any secured creditor "
      "of the debtor.",
      [],
      "The court may order that the security or charge rank in priority over the claim of any secured creditor "
      "of the debtor"),
    R("BIA-50.6-4", "50.6(4)", "50.6", "power", "the court",
      "The court may rank the charge ahead of a charge from an earlier 50.6(1) order only with the consent of "
      "the person in whose favour the earlier order was made.",
      ["The person favoured by the earlier order consents"],
      "only with the consent of the person in whose favour the previous order was made"),
    R("BIA-50.6-5", "50.6(5)", "50.6", "duty", "the court",
      "In deciding whether to make an interim financing order, the court must consider, among other things, "
      "(a) how long the debtor is expected to be in proceedings; (b) how its affairs will be managed; (c) "
      "whether management has the confidence of its major creditors; (d) whether the loan would enhance the "
      "prospects of a viable proposal; (e) the nature and value of its property; (f) whether any creditor "
      "would be materially prejudiced; and (g) the trustee's report on the cash-flow statement.",
      [],
      "In deciding whether to make an order, the court is to consider, among other things"),
]

# ---------------- ss. 51 to 53: the meeting of creditors ----------------
DATA += [
    R("BIA-51-1", "51(1)", "51", "duty", "the trustee",
      "The trustee must call a meeting of creditors, to be held within 21 days after the proposal is filed with "
      "the official receiver under s. 62(1), by sending every known creditor and the official receiver, at "
      "least 10 days before the meeting, (a) notice of its date, time and place; (b) a condensed statement of "
      "assets and liabilities; (c) a list of creditors with claims of $250 or more and their amounts; (d) a "
      "copy of the proposal; (e) blank forms of proof of claim, proof of secured claim (for secured creditors "
      "to whom the proposal was made) and proxy; and (f) a voting letter." + PRESC,
      ["The meeting is held within 21 days after the filing under s. 62(1)",
       "The documents are sent at least 10 days before the meeting",
       "The creditor list covers claims of $250 or more"],
      "The trustee shall call a meeting of the creditors, to be held within twenty-one days after the filing of "
      "the proposal with the official receiver",
      amounts=[("days after filing to hold the meeting", 21, 1),
               ("days before the meeting to send the documents, at least", 10, 1),
               ("claim threshold for the creditor list, dollars", 250, 1)]),
    R("BIA-51-2", "51(2)", "51", "permission", "the trustee",
      "Where a meeting of the debtor's creditors already received a statement or list of its assets, "
      "liabilities and creditors, and the estate remains substantially the same when the debtor requires the "
      "meeting on the proposal, the trustee may omit 51(1)(b) and (c).",
      ["An earlier meeting received a statement or list of assets, liabilities and creditors",
       "The condition of the estate remains substantially the same"],
      "the trustee may omit observance of the provisions of paragraphs (1)(b) and (c)",
      [E("exception", "51(1)", "the trustee may omit observance of the provisions of paragraphs (1)(b) and (c)",
         "Relieves the trustee of two of the 51(1) documents.")]),
    R("BIA-51-3", "51(3)", "51", "duty", "the official receiver",
      "The official receiver or its nominee chairs the 51(1) meeting and decides any questions or disputes "
      "arising at it; any creditor may appeal such a decision to the court.",
      [],
      "The official receiver, or the nominee thereof, shall be the chair of the meeting referred to in "
      "subsection (1)"),
    R("BIA-51-3-appeal", "51(3)", "51", "permission", "a creditor",
      "Any creditor may appeal to the court a decision of the chair of the 51(1) meeting.",
      [],
      "any creditor may appeal any such decision to the court"),
    R("BIA-52", "52", "52", "duty", "the chair of the meeting",
      "Where the creditors so require by ordinary resolution at the meeting considering a proposal, the meeting "
      "must be adjourned to a time and place the chair fixes (a) for a further appraisal and investigation of "
      "the debtor's affairs and property; or (b) for the examination under oath of the debtor or another person "
      "believed to know its affairs or property; the transcribed testimony goes before the adjourned meeting or "
      "may be read in court on the approval application.",
      ["The creditors require the adjournment by ordinary resolution"],
      "the meeting shall be adjourned to such time and place as may be fixed by the chair"),
    R("BIA-53", "53", "53", "permission", "a creditor",
      "Any creditor who has proved a claim, secured or unsecured, may indicate assent to or dissent from the "
      "proposal to the trustee before the meeting, and an assent or dissent received at or before the meeting "
      "has effect as if the creditor had been present and voted." + PRESC,
      ["The creditor has proved a claim",
       "The assent or dissent is received by the trustee at or before the meeting"],
      "may indicate assent to or dissent from the proposal in the prescribed manner to the trustee prior to the "
      "meeting",
      [E("deeming", "an assent or dissent received by the trustee at or before the meeting, treated as the creditor's vote at the meeting",
         "has effect as if the creditor had been present and had voted at the meeting",
         "Deems a vote at the meeting.")]),
]

# ---------------- ss. 54 to 56: the vote, supervision, inspectors ----------------
DATA += [
    R("BIA-54-1", "54(1)", "54", "power", "the creditors",
      "The creditors may, in accordance with s. 54, resolve to accept or refuse the proposal as made or as "
      "altered at the meeting or an adjournment.",
      [],
      "The creditors may, in accordance with this section, resolve to accept or may refuse the proposal as made "
      "or as altered at the meeting"),
    R("BIA-54-2-a", "54(2)(a)", "54", "definition", "the Act",
      "Creditors with proven claims entitled to vote on the proposal are (i) all unsecured creditors and (ii) "
      "the secured creditors for whose secured claims the proposal was made.",
      ["The creditor's claim is proven"],
      "the following creditors with proven claims are entitled to vote: (i) all unsecured creditors, and (ii) "
      "those secured creditors in respect of whose secured claims the proposal was made",
      defLinks=["BIA-50-1.7"]),
    R("BIA-54-2-b", "54(2)(b)", "54", "definition", "the Act",
      "Creditors vote by class: (i) all unsecured claims form one class unless the proposal provides for more "
      "than one class of unsecured claim; (ii) the classes of secured claims are determined under s. 50(1.4).",
      [],
      "the creditors shall vote by class, according to the class of their respective claims",
      [E("subjectTo", "50(1.4)", "the classes of secured claims shall be determined as provided by subsection "
         "50(1.4)", "Classes of secured claims.")]),
    R("BIA-54-2-c", "54(2)(c)", "54", "definition", "the Act",
      "The votes of secured creditors do not count for s. 54; they matter only for s. 62(2) (whether the "
      "proposal binds their class).",
      [],
      "the votes of the secured creditors do not count for the purpose of this section, but are relevant only "
      "for the purpose of subsection 62(2)"),
    R("BIA-54-2-d", "54(2)(d)", "54", "definition", "the Act",
      "The proposal is deemed accepted by the creditors if, and only if, every class of unsecured creditors "
      "(other than a class of equity claims, unless the court orders otherwise) votes to accept by a majority "
      "in number and two thirds in value of the unsecured creditors of that class present in person or by proxy "
      "and voting. The formula gives the two-thirds value threshold; the majority in number is a count and stays "
      "in the conditions.",
      ["Every class of unsecured creditors, other than an equity class unless the court orders otherwise, votes "
       "to accept",
       "In each class, a majority in number of those present and voting votes yes",
       "In each class, the yes votes are at least two thirds in value of the claims of those present and voting"],
      "the proposal is deemed to be accepted by the creditors if, and only if, all classes of unsecured "
      "creditors",
      [E("deeming", "the proposal, deemed accepted by the creditors on the double majority in every voting unsecured class",
         "the proposal is deemed to be accepted by the creditors if, and only if",
         "Deemed acceptance.")],
      formula={"rate": ["2/3", {"var": "valueVoting"}]},
      amounts=[("share of value voting needed, two thirds", 2, 3)],
      defLinks=["BIA-50-1.7"]),
    R("BIA-54-2.1", "54(2.1)", "54", "definition", "the Act",
      "For greater certainty, s. 224(1.2) of the Income Tax Act does not make secured claims, for 54(2), of "
      "Crown claims for amounts that could be subject to a demand under (a) ITA s. 224(1.2); (b) the provisions "
      "of the Canada Pension Plan or the Employment Insurance Act referring to it for contributions, premiums "
      "and related amounts; or (c) similar provincial legislation for withheld income-tax-like sums or "
      "contributions to a provincial pension plan of a province providing a comprehensive pension plan (CPP "
      "s. 3(1)).",
      [],
      "subsection 224(1.2) of the Income Tax Act shall not be construed as classifying as secured claims",
      [E("forGreaterCertainty", "54(2)", "For greater certainty",
         "Crown deemed-trust claims vote as unsecured claims; the ITA, CPP and EI provisions are not encoded.")]),
    R("BIA-54-2.2", "54(2.2)", "54", "definition", "the Act",
      "Where there is no quorum of secured creditors for a class of secured claims, the secured creditors of "
      "that class are deemed to have voted to refuse the proposal.",
      ["No quorum of secured creditors for the class"],
      "the secured creditors having claims of that class shall be deemed to have voted for the refusal of the "
      "proposal",
      [E("deeming", "the secured creditors of a class with no quorum, deemed to have voted to refuse",
         "shall be deemed to have voted for the refusal of the proposal",
         "Deemed refusal by the class.")]),
    R("BIA-54-3", "54(3)", "54", "prohibition", "a creditor related to the debtor",
      "A creditor related to the debtor may vote against, but not for, acceptance of the proposal." + REL,
      ["The creditor is related to the debtor"],
      "A creditor who is related to the debtor may vote against but not for the acceptance of the proposal"),
    R("BIA-54-4", "54(4)", "54", "prohibition", "the trustee",
      "The trustee, as a creditor, may not vote on the proposal.",
      ["The trustee is also a creditor"],
      "The trustee, as a creditor, may not vote on the proposal"),
    R("BIA-54.1-equity", "54.1", "54.1", "definition", "the Act",
      "Despite 54(2)(a) and (b), creditors with equity claims form one class for those claims unless the court "
      "orders otherwise, and may not vote as members of that class at any meeting unless the court orders "
      "otherwise.",
      ["The creditor holds an equity claim", "The court has not ordered otherwise"],
      "creditors having equity claims are to be in the same class of creditors in relation to those claims "
      "unless the court orders otherwise",
      [E("notwithstanding", "54(2)(a)", "Despite paragraphs 54(2)(a) and (b)",
         "Overrides the general voting entitlement."),
       E("notwithstanding", "54(2)(b)", "Despite paragraphs 54(2)(a) and (b)",
         "Overrides the general classing.")]),
    R("BIA-55", "55", "55", "permission", "the creditors",
      "At a meeting considering a proposal, the creditors, with the debtor's consent, may include terms on the "
      "supervision of the debtor's affairs as they deem advisable.",
      ["The debtor consents"],
      "the creditors, with the consent of the debtor, may include such provisions or terms in the proposal with "
      "respect to the supervision of the affairs of the debtor"),
    R("BIA-56", "56", "56", "permission", "the creditors",
      "The creditors may appoint one or more, but not more than five, inspectors of the debtor's estate, with an "
      "inspector's powers under the Act subject to any extension or restriction in the proposal.",
      ["No more than five inspectors"],
      "The creditors may appoint one or more, but not exceeding five, inspectors of the estate of the debtor",
      amounts=[("inspectors, most", 5, 1)]),
]

# ---------------- ss. 57 to 59: refusal, application, court hearing ----------------
DATA += [
    R("BIA-57", "57", "57", "definition", "the Act",
      "Where the creditors refuse a proposal for an insolvent person, the insolvent person is deemed to have "
      "made an assignment.",
      ["The creditors refuse the proposal", "The proposal is in respect of an insolvent person"],
      "the insolvent person is deemed to have thereupon made an assignment",
      [E("deeming", "the insolvent person, deemed to have made an assignment",
         "deemed to have thereupon made an assignment",
         "Deemed assignment on refusal; assignments (s. 49) are outside this block.")]),
    R("BIA-57-b", "57(b)", "57", "duty", "the trustee",
      "On the deemed assignment that follows the creditors' refusal of the proposal, the trustee must without delay file with the official "
      "receiver a report of the deemed assignment in the prescribed form." + PRESC,
      ["The creditors refused a proposal in respect of an insolvent person"],
      "the trustee shall, without delay, file with the official receiver, in the prescribed form, a report of "
      "the deemed assignment"),
    R("BIA-57-b.1", "57(b.1)", "57", "duty", "the official receiver",
      "The official receiver must issue a certificate of assignment in the prescribed form, which has the same "
      "effect for the purposes of the Act as an assignment filed under s. 49." + PRESC,
      ["The creditors refused a proposal in respect of an insolvent person"],
      "the official receiver shall issue a certificate of assignment, in the prescribed form, which has the "
      "same effect for the purposes of this Act as an assignment filed under section 49",
      [E("deeming", "the official receiver's certificate of assignment, given the effect of an assignment filed under s. 49", "which has the same effect for the purposes of this Act as an assignment filed under section 49", "Assignments (s. 49) are outside this block.")]),
    R("BIA-57-c", "57(c)", "57", "duty", "the trustee",
      "The trustee must either (i) at once call a meeting of the creditors present, which is deemed a meeting "
      "under s. 102, or (ii) if there is no quorum for that, send notice of the s. 102 meeting within 5 days "
      "after the certificate is issued; at either meeting the creditors may by ordinary resolution, despite "
      "s. 14, affirm the trustee's appointment or appoint another licensed trustee. Section 102 is encoded by "
      "block bia-claims-priorities.",
      ["The creditors refused a proposal in respect of an insolvent person",
       "Notice under (ii) is sent within 5 days after the certificate, where no quorum exists for (i)"],
      "forthwith call a meeting of creditors present at that time",
      [E("deeming", "the meeting of creditors present at that time, deemed a meeting called under s. 102",
         "which meeting shall be deemed to be a meeting called under section 102",
         "s. 102 is encoded by block bia-claims-priorities (PR #89)."),
       E("notwithstanding", "14", "notwithstanding section 14", "Appointment of trustees (s. 14) is outside this block and not encoded.")],
      amounts=[("days after the certificate to send notice", 5, 1)]),
    R("BIA-57.1", "57.1", "57.1", "power", "the court",
      "Where a declaration has been made under s. 50(12) or 50.4(11), the court may appoint a trustee in place "
      "of the trustee under the notice of intention or proposal, if satisfied it is in the creditors' best "
      "interests.",
      ["A declaration has been made under s. 50(12) or 50.4(11)",
       "The appointment is in the best interests of the creditors"],
      "the court may, if it is satisfied that it would be in the best interests of the creditors to do so, "
      "appoint a trustee in lieu of the trustee appointed"),
    R("BIA-58", "58", "58", "duty", "the trustee",
      "On acceptance of a proposal by the creditors, the trustee must (a) within 5 days apply to the court for "
      "a hearing date for approval; (b) send notice of the hearing at least 15 days before it to the debtor, "
      "every creditor who has proved a claim, the person making the proposal and the official receiver; (c) "
      "send the official receiver a copy of its report at least 10 days before the hearing; and (d) file the "
      "report on the proposal with the court at least 2 days before the hearing." + PRESC,
      ["The creditors have accepted the proposal"],
      "within five days after the acceptance, apply to the court for an appointment for a hearing of the "
      "application for the court’s approval of the proposal",
      amounts=[("days after acceptance to apply", 5, 1),
               ("days before the hearing to send notice, at least", 15, 1),
               ("days before the hearing to send the report to the official receiver, at least", 10, 1),
               ("days before the hearing to file the report, at least", 2, 1)]),
    R("BIA-59-1", "59(1)", "59", "duty", "the court",
      "Before approving the proposal, the court must hear the trustee's report on its terms and on the debtor's "
      "conduct, and must hear the trustee, the debtor, the person making the proposal, any opposing, objecting "
      "or dissenting creditor and any further evidence it requires." + PRESC,
      ["Before approving the proposal"],
      "The court shall, before approving the proposal, hear a report of the trustee in the prescribed form "
      "respecting the terms thereof and the conduct of the debtor"),
    R("BIA-59-2", "59(2)", "59", "prohibition", "the court",
      "The court must refuse to approve the proposal if it considers its terms not reasonable or not calculated "
      "to benefit the general body of creditors.",
      ["The terms are not reasonable, or not calculated to benefit the general body of creditors"],
      "the court shall refuse to approve the proposal"),
    R("BIA-59-2-offence", "59(2)", "59", "power", "the court",
      "The court may refuse to approve the proposal whenever it is established that the debtor has committed "
      "an offence under ss. 198 to 200.",
      ["It is established that the debtor committed an offence under ss. 198 to 200"],
      "the court may refuse to approve the proposal whenever it is established that the debtor has committed "
      "any one of the offences mentioned in sections 198 to 200"),
    R("BIA-59-3", "59(3)", "59", "prohibition", "the court",
      "Where any fact in s. 173 is proved against the debtor, the court must refuse to approve the proposal "
      "unless it provides reasonable security for payment of at least fifty cents on the dollar on all "
      "unsecured claims provable against the estate, or a percentage the court directs. Section 173 is encoded "
      "by block bia-discharge. The formula gives the minimum secured payment at fifty cents on the dollar.",
      ["A fact mentioned in s. 173 is proved against the debtor",
       "The proposal does not provide reasonable security for at least fifty cents on the dollar, or the "
       "percentage the court directs"],
      "the court shall refuse to approve the proposal unless it provides reasonable security for the payment of "
      "not less than fifty cents on the dollar",
      formula={"rate": ["1/2", {"var": "unsecuredClaims"}]},
      amounts=[("cents on the dollar, at least", 50, 1)]),
    R("BIA-59-4", "59(4)", "59", "power", "the court",
      "If the court approves a proposal, it may order the debtor's constating instrument amended in accordance "
      "with the proposal to reflect any change that may lawfully be made under federal or provincial law.",
      ["The court approves the proposal"],
      "it may order that the debtor’s constating instrument be amended in accordance with the proposal"),
]

# ---------------- s. 60: conditions on court approval, payment, distribution ----------------
DATA += [
    R("BIA-60-1", "60(1)", "60", "prohibition", "the court",
      "The court may not approve a proposal that does not provide for payment, in priority to other claims, of "
      "all claims directed to be paid in priority in the distribution of the debtor's property, and of all "
      "proper fees and expenses of the trustee on the proposal proceedings or in the bankruptcy. The priority "
      "scheme (s. 136) is encoded by block bia-claims-priorities.",
      ["The proposal does not provide for the priority claims and the trustee's proper fees and expenses"],
      "No proposal shall be approved by the court that does not provide for the payment in priority to other "
      "claims"),
    R("BIA-60-1.1", "60(1.1)", "60", "prohibition", "the court",
      "Unless the Crown consents, the court may not approve a proposal that does not provide for payment in "
      "full to the Crown, within six months after court approval, of all amounts outstanding when the notice of "
      "intention (or, if none, the proposal) was filed that could be subject to a demand under (a) ITA "
      "s. 224(1.2); (b) the CPP or EI provisions referring to it for contributions and premiums with related "
      "amounts; or (c) similar provincial legislation for withheld income-tax-like sums or contributions to a "
      "provincial pension plan of a province providing a comprehensive pension plan (CPP s. 3(1)).",
      ["The Crown has not consented",
       "The proposal does not provide for payment in full within six months after court approval"],
      "Unless Her Majesty consents, no proposal shall be approved by the court that does not provide for the "
      "payment in full to Her Majesty",
      amounts=[("months after court approval to pay the Crown", 6, 1)]),
    R("BIA-60-1.2", "60(1.2)", "60", "prohibition", "the court",
      "The court may not approve a proposal if, at the approval hearing, the Crown satisfies it that the debtor "
      "is in default on a remittance of a 60(1.1) amount that fell due after the notice of intention (or, if "
      "none, the proposal) was filed.",
      ["The Crown shows a default on a post-filing remittance of a 60(1.1) amount"],
      "No proposal shall be approved by the court if, at the time the court hears the application for approval"),
    R("BIA-60-1.3", "60(1.3)", "60", "prohibition", "the court",
      "The court may not approve a proposal for an employer unless (a) it provides for payment to employees and "
      "former employees, immediately after approval, of at least what they would receive under s. 136(1)(d) if "
      "the employer had become bankrupt on the filing date of the notice of intention (or proposal), plus wages, "
      "salaries, commissions or compensation for services after that date and before approval, and travelling "
      "salespersons' proper disbursements for the same period; and (b) the court is satisfied the employer can "
      "and will make those payments. The formula gives the minimum payment.",
      ["The proposal is in respect of an employer",
       "The proposal does not provide for the payment, or the court is not satisfied it can and will be made"],
      "No proposal in respect of an employer shall be approved by the court unless",
      formula={"add": [{"add": [{"var": "wagePriorityAmount"}, {"var": "postFilingWages"}]},
                       {"var": "salespersonDisbursements"}]}),
    R("BIA-60-1.4", "60(1.4)", "60", "definition", "the Act",
      "For voting on any question about a proposal for an employer, no person has a claim for an amount "
      "referred to in 60(1.3)(a).",
      ["The proposal is in respect of an employer"],
      "no person has a claim for an amount referred to in paragraph (1.3)(a)"),
    R("BIA-60-1.5", "60(1.5)", "60", "prohibition", "the court",
      "The court may not approve a proposal for an employer that participates in a prescribed pension plan "
      "unless (a) it provides for payment of the unpaid amounts owed to the plan's fund: (i) amounts deducted "
      "from employees' remuneration; (ii) for a federally regulated plan, the normal cost, the special payments "
      "to liquidate an unfunded liability or solvency deficiency, any other unfunded liability or solvency "
      "deficiency as at the filing date, defined contribution amounts and pooled registered pension plan "
      "amounts; (iii) for any other prescribed plan, the same amounts computed as if it were federally "
      "regulated; and (b) the court is satisfied the employer can and will pay them. The formula sums the "
      "unpaid amounts; the federal pension statutes and regulations that measure them are not encoded." + PRESC,
      ["The employer participates in a prescribed pension plan",
       "The proposal does not provide for the payment, or the court is not satisfied it can and will be made"],
      "No proposal in respect of an employer who participates in a prescribed pension plan for the benefit of "
      "its employees shall be approved by the court unless",
      formula={"add": [{"add": [{"add": [{"var": "employeeDeductions"}, {"var": "normalCost"}]},
                                {"add": [{"var": "specialPayments"}, {"var": "otherUnfundedLiability"}]}]},
                       {"add": [{"var": "definedContributionAmounts"}, {"var": "prppAmounts"}]}]}),
    R("BIA-60-1.6", "60(1.6)", "60", "power", "the court",
      "Despite 60(1.5), the court may approve a proposal that does not provide for those pension amounts if "
      "satisfied the relevant parties have an agreement, approved by the relevant pension regulator, on paying "
      "them.",
      ["The relevant parties have an agreement on payment of the amounts",
       "The relevant pension regulator approved the agreement"],
      "the court may approve a proposal that does not allow for the payment of the amounts referred to in that "
      "subsection",
      [E("notwithstanding", "60(1.5)", "Despite subsection (1.5)",
         "An approved agreement displaces the pension payment condition.")]),
    R("BIA-60-1.7", "60(1.7)", "60", "prohibition", "the court",
      "The court may not approve a proposal that provides for payment of an equity claim unless it provides "
      "that all claims that are not equity claims are paid in full before the equity claim is paid.",
      ["The proposal provides for payment of an equity claim",
       "It does not provide that all non-equity claims are paid in full first"],
      "No proposal that provides for the payment of an equity claim is to be approved by the court unless"),
    R("BIA-60-2", "60(2)", "60", "duty", "the trustee",
      "All moneys payable under the proposal are paid to the trustee, who, after paying the proper fees and "
      "expenses in 60(1), must distribute them to the creditors.",
      [],
      "All moneys payable under the proposal shall be paid to the trustee"),
    R("BIA-60-3", "60(3)", "60", "duty", "the trustee",
      "Where the proposal distributes promissory notes or other evidence of the debtor's obligations, or shares "
      "of a corporate debtor, the trustee deals with them as nearly as may be in the manner of 60(2).",
      ["The proposal distributes notes, other evidence of obligations, or shares"],
      "the property shall be dealt with in the manner prescribed in subsection (2) as nearly as may be"),
    R("BIA-60-4", "60(4)", "60", "applicationGate", "the Act",
      "Section 147 (the levy) applies to all distributions by the trustee under 60(2) or (3). Section 147 is "
      "encoded by block bia-claims-priorities.",
      [],
      "Section 147 applies to all distributions made to the creditors by the trustee",
      [E("subjectTo", "147", "Section 147 applies",
         "The Superintendent's levy, encoded by block bia-claims-priorities (PR #89).")]),
    R("BIA-60-5", "60(5)", "60", "power", "the court",
      "Subject to 60(1) to (1.7), the court may either approve or refuse to approve the proposal.",
      [],
      "the court may either approve or refuse to approve the proposal",
      [E("subjectTo", "60(1)", "Subject to subsections (1) to (1.7)",
         "The approval conditions in 60(1) to (1.7) bind the discretion."),
       E("subjectTo", "60(1.1)", "Subject to subsections (1) to (1.7)", ""),
       E("subjectTo", "60(1.2)", "Subject to subsections (1) to (1.7)", ""),
       E("subjectTo", "60(1.3)", "Subject to subsections (1) to (1.7)", ""),
       E("subjectTo", "60(1.4)", "Subject to subsections (1) to (1.7)", ""),
       E("subjectTo", "60(1.5)", "Subject to subsections (1) to (1.7)", ""),
       E("subjectTo", "60(1.6)", "Subject to subsections (1) to (1.7)", ""),
       E("subjectTo", "60(1.7)", "Subject to subsections (1) to (1.7)", "")]),
]

# ---------------- ss. 61 to 62.1: annulment of bankruptcy, binding effect ----------------
DATA += [
    R("BIA-61-1", "61(1)", "61", "definition", "the Act",
      "Court approval of a proposal made after bankruptcy annuls the bankruptcy and revests in the debtor, or "
      "another person the court approves, all the trustee's right, title and interest in the debtor's "
      "property, unless the proposal provides otherwise.",
      ["The proposal was made after bankruptcy", "The court approved it",
       "The proposal does not provide otherwise"],
      "operates to annul the bankruptcy and to revest in the debtor"),
    R("BIA-61-2", "61(2)", "61", "definition", "the Act",
      "Where the court refuses to approve a proposal for an insolvent person filed under s. 62, the insolvent "
      "person is deemed to have made an assignment.",
      ["The court refuses to approve the proposal", "The proposal is in respect of an insolvent person"],
      "the insolvent person is deemed to have thereupon made an assignment",
      [E("deeming", "the insolvent person, deemed to have made an assignment",
         "deemed to have thereupon made an assignment",
         "Deemed assignment on the court's refusal; assignments (s. 49) are outside this block.")]),
    R("BIA-61-2-b", "61(2)(b)", "61", "duty", "the trustee",
      "On the deemed assignment that follows the court's refusal to approve the proposal, the trustee must without delay file with the official "
      "receiver a report of the deemed assignment in the prescribed form." + PRESC,
      ["The court refused to approve a proposal in respect of an insolvent person"],
      "the trustee shall, without delay, file with the official receiver, in the prescribed form, a report of "
      "the deemed assignment"),
    R("BIA-61-2-b.1", "61(2)(b.1)", "61", "duty", "the official receiver",
      "The official receiver must issue a certificate of assignment in the prescribed form, which has the same "
      "effect for the purposes of the Act as an assignment filed under s. 49." + PRESC,
      ["The court refused to approve a proposal in respect of an insolvent person"],
      "the official receiver shall issue a certificate of assignment, in the prescribed form, which has the "
      "same effect for the purposes of this Act as an assignment filed under section 49",
      [E("deeming", "the official receiver's certificate of assignment, given the effect of an assignment filed under s. 49", "which has the same effect for the purposes of this Act as an assignment filed under section 49", "Assignments (s. 49) are outside this block.")]),
    R("BIA-61-2-c", "61(2)(c)", "61", "duty", "the trustee",
      "Within 5 days after the certificate is issued, the trustee must send notice of the meeting of creditors "
      "under s. 102 (encoded by block bia-claims-priorities), at which the creditors may by ordinary "
      "resolution, despite s. 14, affirm the trustee's appointment or appoint another licensed trustee.",
      ["Within 5 days after the certificate of assignment is issued"],
      "the trustee shall, within five days after the day the certificate mentioned in paragraph (b.1) is "
      "issued, send notice of the meeting of creditors under section 102",
      [E("notwithstanding", "14", "notwithstanding section 14", "Appointment of trustees (s. 14) is outside this block and not encoded.")],
      amounts=[("days after the certificate to send notice", 5, 1)]),
    R("BIA-61-4", "61(4)", "61", "prohibition", "the court",
      "If the court refuses to approve the proposal, no costs incurred by the debtor on or incidental to the "
      "approval application, other than the trustee's costs, are allowed out of the debtor's estate.",
      ["The court refuses to approve the proposal", "The costs are not the trustee's"],
      "No costs incurred by a debtor on or incidental to an application to approve a proposal, other than the "
      "costs incurred by the trustee, shall be allowed out of the estate"),
    R("BIA-62-1", "62(1)", "62", "duty", "the trustee",
      "If a proposal is made for an insolvent person, the trustee must file with the official receiver a copy "
      "of the proposal and the prescribed statement of affairs." + PRESC,
      ["The proposal is in respect of an insolvent person"],
      "the trustee shall file with the official receiver a copy of the proposal and the prescribed statement of "
      "affairs"),
    R("BIA-62-1.1", "62(1.1)", "62", "definition", "the Act",
      "Except for claims under s. 14.06(8), for a proposal by an insolvent person, creditors' claims are "
      "determined as at the filing of (a) the notice of intention or (b) the proposal, if no notice was filed.",
      ["The proposal is in respect of an insolvent person"],
      "the time with respect to which the claims of creditors shall be determined is the time of the filing of",
      [E("exception", "14.06(8)", "Except in respect of claims referred to in subsection 14.06(8)",
         "Environmental remediation claims (s. 14.06(8)) are outside this block and not encoded.")]),
    R("BIA-62-1.2", "62(1.2)", "62", "definition", "the Act",
      "Except for claims under s. 14.06(8), for a proposal by a bankrupt, creditors' claims are determined as at "
      "the date of the bankruptcy.",
      ["The proposal is in respect of a bankrupt"],
      "the time with respect to which the claims of creditors shall be determined is the date on which the "
      "bankrupt became bankrupt",
      [E("exception", "14.06(8)", "Except in respect of claims referred to in subsection 14.06(8)",
         "Environmental remediation claims (s. 14.06(8)) are outside this block and not encoded.")]),
    R("BIA-62-2", "62(2)", "62", "definition", "the Act",
      "Subject to 62(2.1), a proposal accepted by the creditors and approved by the court binds creditors for "
      "(a) all unsecured claims; and (b) the secured claims it was made for, in classes where the secured "
      "creditors voted to accept by a majority in number and two thirds in value of those present or "
      "represented by proxy and voting. The formula gives the two-thirds value threshold for a secured class.",
      ["The creditors accepted the proposal and the court approved it",
       "For a secured class: a majority in number and at least two thirds in value of those present and voting "
       "voted yes"],
      "a proposal accepted by the creditors and approved by the court is binding on creditors in respect of",
      [E("subjectTo", "62(2.1)", "Subject to subsection (2.1)",
         "Debts under s. 178(1) are released only on the stated terms.")],
      formula={"rate": ["2/3", {"var": "valueVoting"}]},
      amounts=[("share of value voting needed, two thirds", 2, 3)],
      defLinks=["BIA-50-1.7"]),
    R("BIA-62-2.1", "62(2.1)", "62", "saving", "the insolvent person",
      "An accepted and approved proposal does not release the insolvent person from a debt or liability in "
      "s. 178(1) unless the proposal explicitly provides for compromising it and the creditor concerned voted to "
      "accept. Section 178 is encoded by block bia-discharge.",
      ["The debt or liability is one referred to in s. 178(1)",
       "The proposal does not explicitly compromise it, or that creditor did not vote to accept"],
      "does not release the insolvent person from any particular debt or liability referred to in subsection "
      "178(1)",
      [E("exception", "liability for a debt or liability referred to in s. 178(1)",
         "does not release the insolvent person from any particular debt or liability referred to in subsection 178(1)",
         "Saving against the binding effect in 62(2); s. 178 is encoded by block bia-discharge (PR #53).")]),
    R("BIA-62-3", "62(3)", "62", "saving", "a creditor",
      "A creditor's acceptance of a proposal does not release any person who would not be released by the "
      "debtor's discharge under the Act.",
      [],
      "The acceptance of a proposal by a creditor does not release any person who would not be released under "
      "this Act by the discharge of the debtor",
      [E("exception", "the liability of any person who would not be released by the debtor's discharge",
         "does not release any person who would not be released under this Act by the discharge of the debtor",
         "Saving: co-obligors stay liable despite a creditor's acceptance.")]),
    R("BIA-62.1-default", "62.1", "62.1", "duty", "the trustee",
      "Where (a) a provision of a proposal is in default, (b) the default is not waived by the inspectors (or, if "
      "none, by the creditors), and (c) the insolvent person does not remedy it within the prescribed time, the "
      "trustee must inform all the creditors and the official receiver within the prescribed time and in the "
      "prescribed form and manner." + PRESC,
      ["Default is made in the performance of a provision in the proposal",
       "The default is not waived by the inspectors or, if none, the creditors",
       "The default is not remedied within the prescribed time"],
      "the trustee shall, within such time and in such form and manner as are prescribed, so inform all the "
      "creditors and the official receiver"),
]

# ---------------- s. 63: annulment of a proposal ----------------
DATA += [
    R("BIA-63-1", "63(1)", "63", "power", "the court",
      "Where a provision of a proposal is in default, or it appears to the court that the proposal cannot "
      "continue without injustice or undue delay or that court approval was obtained by fraud, the court may, "
      "on application and with the notice it directs to the debtor and, if applicable, the trustee and the "
      "creditors, annul the proposal.",
      ["Default in performing a provision, or the proposal cannot continue without injustice or undue delay, "
       "or approval was obtained by fraud",
       "An application is made"],
      "the court may, on application thereto, with such notice as the court may direct to the debtor, and, if "
      "applicable to the trustee and to the creditors, annul the proposal"),
    R("BIA-63-2", "63(2)", "63", "saving", "the Act",
      "An annulment order is without prejudice to any sale, disposition of property, payment or other thing "
      "duly done under the proposal, and a guarantee given under the proposal stays in force on its terms.",
      ["An annulment order has been made under 63(1)"],
      "shall be made without prejudice to the validity of any sale, disposition of property or payment duly "
      "made",
      [E("exception", "the validity of any sale, disposition of property or payment duly made, or anything duly done under the proposal",
         "without prejudice to the validity of any sale, disposition of property or payment duly made",
         "Saving against the 63(1) annulment order."),
       E("notwithstanding", "63(1)", "notwithstanding the annulment of the proposal",
         "A guarantee given under the proposal survives the annulment.")]),
    R("BIA-63-3", "63(3)", "63", "power", "the court",
      "Although accepted or approved, a proposal may be annulled by court order at the request of the trustee "
      "or any creditor whenever the debtor is afterwards convicted of an offence under the Act.",
      ["The debtor is afterwards convicted of an offence under the Act",
       "The trustee or a creditor requests the annulment"],
      "may be annulled by order of the court at the request of the trustee or of any creditor whenever the "
      "debtor is afterwards convicted of any offence under this Act"),
    R("BIA-63-4", "63(4)", "63", "definition", "the Act",
      "On annulment of a proposal the debtor is deemed to have made an assignment, and the annulling order must "
      "say so.",
      ["The proposal is annulled"],
      "the debtor shall be deemed to have thereupon made an assignment and the order annulling the proposal "
      "shall so state",
      [E("deeming", "the debtor, deemed to have made an assignment",
         "shall be deemed to have thereupon made an assignment",
         "Deemed assignment on annulment; assignments (s. 49) are outside this block.")]),
    R("BIA-63-5", "63(5)", "63", "duty", "the trustee",
      "Within 5 days after an annulment order, the trustee must send notice of the s. 102 meeting, where the "
      "creditors may by ordinary resolution, despite s. 14, affirm the trustee or appoint another licensed "
      "trustee.",
      ["An order annulling the proposal has been made"],
      "the trustee shall, within five days after the order is made, send notice of the meeting of creditors "
      "under section 102",
      [E("notwithstanding", "14", "notwithstanding section 14",
         "Appointment of trustees (s. 14) is outside this block and not encoded.")],
      amounts=[("days after the order to send notice", 5, 1)]),
    R("BIA-63-6", "63(6)", "63", "duty", "the trustee and the official receiver",
      "After an annulment order, the trustee must at once file a report with the official receiver, who must "
      "then issue a certificate of assignment with the same effect as an assignment under s. 49." + PRESC,
      ["An order annulling the proposal has been made"],
      "the trustee shall forthwith file a report thereof in the prescribed form with the official receiver, who "
      "shall thereupon issue a certificate of assignment",
      [E("deeming", "the official receiver's certificate of assignment, given the effect of an assignment filed under s. 49",
         "which has the same effect for the purposes of this Act as an assignment filed pursuant to section 49",
         "Assignments (s. 49) are outside this block.")]),
]

# ---------------- ss. 64 to 64.2: directors and court-ordered charges ----------------
DATA += [
    R("BIA-64-1", "64(1)", "64", "power", "the court",
      "On application by any interested person, the court may remove from office any director of a debtor for "
      "whom a notice of intention or a proposal has been filed if satisfied the director is unreasonably "
      "impairing, or is likely to unreasonably impair, the possibility of a viable proposal, or is acting or "
      "likely to act inappropriately as a director in the circumstances.",
      ["A notice of intention or a proposal has been filed for the debtor",
       "The director impairs or is likely to impair a viable proposal, or acts or is likely to act "
       "inappropriately"],
      "make an order removing from office any director of a debtor"),
    R("BIA-64-2", "64(2)", "64", "power", "the court",
      "The court may by order fill any vacancy created by a removal under 64(1).",
      ["A vacancy was created under 64(1)"],
      "The court may, by order, fill any vacancy created under subsection (1)"),
    R("BIA-64.1-1", "64.1(1)", "64.1", "power", "the court",
      "On application by a person for whom a notice of intention or a proposal has been filed, and on notice to "
      "the secured creditors likely to be affected, the court may declare all or part of the person's property "
      "subject to a security or charge, in an amount it considers appropriate, in favour of a director or "
      "officer, to indemnify them against obligations and liabilities they may incur as director or officer "
      "after the filing.",
      ["A notice of intention or a proposal has been filed",
       "Notice is given to the secured creditors likely to be affected",
       "The obligations are incurred after the filing"],
      "in favour of any director or officer of the person to indemnify the director or officer against "
      "obligations and liabilities"),
    R("BIA-64.1-2", "64.1(2)", "64.1", "power", "the court",
      "The court may order that the indemnification charge rank ahead of the claim of any secured creditor of "
      "the person.",
      [],
      "The court may order that the security or charge rank in priority over the claim of any secured creditor "
      "of the person"),
    R("BIA-64.1-3", "64.1(3)", "64.1", "prohibition", "the court",
      "The court may not make the indemnification order if in its opinion the person could obtain adequate "
      "indemnification insurance for the director or officer at a reasonable cost.",
      ["Adequate indemnification insurance is available at a reasonable cost"],
      "The court may not make the order if in its opinion the person could obtain adequate indemnification "
      "insurance",
      [E("exception", "64.1(1)", "The court may not make the order",
         "Limits the indemnification charge power.")]),
    R("BIA-64.1-4", "64.1(4)", "64.1", "duty", "the court",
      "The court must declare that the charge does not apply to a specific obligation or liability incurred by "
      "a director or officer as a result of their gross negligence or wilful misconduct or, in Quebec, gross or "
      "intentional fault.",
      ["The obligation resulted from gross negligence or wilful misconduct (in Quebec, gross or intentional "
       "fault)"],
      "The court shall make an order declaring that the security or charge does not apply in respect of a "
      "specific obligation or liability",
      [E("exception", "64.1(1)", "the security or charge does not apply in respect of a specific obligation or liability",
         "Gross negligence or wilful misconduct (in Quebec, gross or intentional fault) falls outside the charge.")]),
    R("BIA-64.2-1", "64.2(1)", "64.2", "power", "the court",
      "On notice to the secured creditors likely to be affected, the court may declare all or part of the "
      "property of a person for whom a notice of intention or a proposal has been filed subject to a security "
      "or charge, in an amount it considers appropriate, for the fees and expenses of (a) the trustee and the "
      "experts it engages; (b) experts the person engages for the Division I proceedings; and (c) experts "
      "engaged by any other interested person, if the charge is necessary for that person's effective "
      "participation.",
      ["A notice of intention or a proposal has been filed",
       "Notice is given to the secured creditors likely to be affected",
       "For (c): the court is satisfied the charge is necessary for that person's effective participation"],
      "is subject to a security or charge, in an amount that the court considers appropriate, in respect of the "
      "fees and expenses of"),
    R("BIA-64.2-2", "64.2(2)", "64.2", "power", "the court",
      "The court may order that the fees charge rank ahead of the claim of any secured creditor of the person.",
      [],
      "The court may order that the security or charge rank in priority over the claim of any secured creditor "
      "of the person"),
    R("BIA-64.2-3", "64.2(3)", "64.2", "prohibition", "the court",
      "For an individual, the court may make the fees charge order only if the individual carries on a "
      "business, and only property acquired for or used in the business may be charged.",
      ["The person is an individual"],
      "the court may not make the order unless the individual is carrying on a business",
      [E("exception", "64.2(1)", "the court may not make the order unless the individual is carrying on a business",
         "Limits the fees charge power for individuals.")]),
]

# ---------------- s. 65: conditional proposals ----------------
DATA += [
    R("BIA-65", "65", "65", "duty", "the person making the proposal",
      "A proposal conditional on creditors buying shares or securities, or on any other payment or contribution "
      "by them, must provide that the claim of any creditor who elects not to participate is valued by the "
      "court and paid in cash on approval of the proposal.",
      ["The proposal is conditional on a purchase, payment or contribution by the creditors"],
      "shall provide that the claim of any creditor who elects not to participate in the proposal shall be "
      "valued by the court and shall be paid in cash on approval of the proposal"),
]

# ---------------- s. 65.1: rights limited during the proceedings ----------------
DATA += [
    R("BIA-65.1-1", "65.1(1)", "65.1", "prohibition", "any person",
      "Once a notice of intention or a proposal has been filed for an insolvent person, no person may terminate "
      "or amend an agreement with it (including a security agreement), or claim an accelerated payment or a "
      "forfeiture of the term, by reason only that (a) it is insolvent; or (b) the notice of intention or "
      "proposal has been filed.",
      ["A notice of intention or a proposal has been filed",
       "The only reason is the insolvency or the filing"],
      "no person may terminate or amend any agreement, including a security agreement, with the insolvent "
      "person",
      ),
    R("BIA-65.1-2", "65.1(2)", "65.1", "definition", "the Act",
      "For a lease or licensing agreement, 65.1(1) also bars acting by reason only that (c) the insolvent person "
      "has not paid rent, royalties or similar payments for a period before the filing of the notice of "
      "intention (or, if none, the proposal).",
      ["The agreement is a lease or a licensing agreement"],
      "the insolvent person has not paid rent or royalties, as the case may be, or other payments of a similar "
      "nature",
      [E("deeming", "65.1(1), read as also covering unpaid pre-filing rent or royalties under a lease or licensing agreement", "subsection (1) shall be read as including the following paragraph", "Read-in for leases and licensing agreements.")]),
    R("BIA-65.1-3", "65.1(3)", "65.1", "prohibition", "a public utility",
      "Once a notice of intention or a proposal has been filed, no public utility may discontinue service to "
      "the insolvent person by reason only that (a) it is insolvent; (b) the filing was made; or (c) it has not "
      "paid for services or material provided before the filing.",
      ["A notice of intention or a proposal has been filed",
       "The only reason is the insolvency, the filing, or non-payment for pre-filing services"],
      "no public utility may discontinue service to that insolvent person by reason only that"),
    R("BIA-65.1-4", "65.1(4)", "65.1", "saving", "the Act",
      "Subsections 65.1(1) to (3) do not (a) prohibit requiring immediate payment for goods, services, use of "
      "leased or licensed property or other consideration provided after the filing; or (b) require any further "
      "advance of money or credit.",
      [],
      "as prohibiting a person from requiring immediate payment for goods, services, use of leased or licensed "
      "property or other valuable consideration provided after the filing",
      [E("exception", "65.1(1)", "Nothing in subsections (1) to (3) shall be construed",
         "Saving: post-filing supply may be paid for on delivery; no further advances are required."),
       E("exception", "65.1(2)", "Nothing in subsections (1) to (3) shall be construed", ""),
       E("exception", "65.1(3)", "Nothing in subsections (1) to (3) shall be construed", "")]),
    R("BIA-65.1-5", "65.1(5)", "65.1", "prohibition", "any person",
      "Any provision of an agreement that provides for or permits anything that in substance is contrary to "
      "65.1(1) to (3) is of no force or effect.",
      [],
      "Any provision in an agreement that has the effect of providing for, or permitting, anything that, in "
      "substance, is contrary to subsections (1) to (3) is of no force or effect"),
    R("BIA-65.1-6", "65.1(6)", "65.1", "power", "the court",
      "On application by a party to an agreement or a public utility, the court may declare that 65.1(1) to (3) "
      "do not apply, or apply only to the extent declared, if the applicant shows their operation would likely "
      "cause it significant financial hardship.",
      ["The applicant shows the subsections would likely cause it significant financial hardship"],
      "declare that subsections (1) to (3) do not apply, or apply only to the extent declared by the court",
      [E("exception", "65.1(1)", "declare that subsections (1) to (3) do not apply", "Court may lift the limits on significant financial hardship."),
       E("exception", "65.1(2)", "declare that subsections (1) to (3) do not apply", ""),
       E("exception", "65.1(3)", "declare that subsections (1) to (3) do not apply", "")]),
    R("BIA-65.1-7", "65.1(7)", "65.1", "exemption", "a party to an eligible financial contract or a clearing agent",
      "Subsection 65.1(1) does not apply (a) to an eligible financial contract; or (b) to prevent a member of "
      "the Canadian Payments Association from ceasing to act as clearing agent or group clearer for an "
      "insolvent person under the Canadian Payments Act and the Association's by-laws and rules.",
      [],
      "Subsection (1) does not apply (a) in respect of an eligible financial contract",
      [E("exception", "65.1(1)", "Subsection (1) does not apply",
         "Carves eligible financial contracts and clearing agents out of 65.1(1).")]),
    R("BIA-65.1-9", "65.1(9)", "65.1", "permission", "a party to an eligible financial contract",
      "Despite ss. 69(1) and 69.1(1), for an eligible financial contract entered into before the filing of the "
      "notice of intention (or, if none, the proposal) and terminated on or after it, the following are "
      "permitted, but only in accordance with the contract: (a) netting, setting off or compensation of "
      "obligations; and (b) any dealing with financial collateral, including its sale, foreclosure or (in "
      "Quebec) surrender, and setting off or applying its proceeds or value.",
      ["The contract was entered into before the filing", "It is terminated on or after the filing",
       "The action is in accordance with the contract"],
      "the following actions are permitted in respect of an eligible financial contract",
      [E("notwithstanding", "69(1)", "Despite subsections 69(1) and 69.1(1)",
         "The stays, encoded by block bia-property-exemptions (PR #61)."),
       E("notwithstanding", "69.1(1)", "Despite subsections 69(1) and 69.1(1)",
         "The stays, encoded by block bia-property-exemptions (PR #61).")]),
    R("BIA-65.1-10", "65.1(10)", "65.1", "definition", "the Act",
      "If net termination values under such an eligible financial contract are owed by the insolvent person to "
      "another party, that party is deemed, for ss. 69(1)(a) and 69.1(1)(a), a creditor with a claim provable "
      "in bankruptcy for those values.",
      ["Net termination values are owed by the insolvent person under the contract"],
      "is deemed, for the purposes of paragraphs 69(1)(a) and 69.1(1)(a), to be a creditor of the insolvent "
      "person with a claim provable in bankruptcy",
      [E("deeming", "a party owed net termination values, deemed a creditor with a claim provable in bankruptcy for ss. 69(1)(a) and 69.1(1)(a)",
         "is deemed, for the purposes of paragraphs 69(1)(a) and 69.1(1)(a)", "The stays are encoded by block bia-property-exemptions (PR #61).")]),
]

# ---------------- s. 65.11: disclaimer or resiliation of agreements ----------------
DATA += [
    R("BIA-65.11-1", "65.11(1)", "65.11", "power", "a debtor",
      "Subject to 65.11(3) and (4), a debtor for whom a notice of intention or a proposal has been filed may, "
      "on notice to the other parties and the trustee, disclaim or resiliate any agreement it was party to on "
      "the filing day; it may not give notice unless the trustee approves." + PRESC,
      ["A notice of intention or a proposal has been filed",
       "The debtor was a party to the agreement on the filing day",
       "The trustee approves the disclaimer or resiliation"],
      "The debtor may not give notice unless the trustee approves the proposed disclaimer or resiliation",
      [E("subjectTo", "65.11(3)", "Subject to subsections (3) and (4)", "A party may apply to stop it."),
       E("subjectTo", "65.11(4)", "Subject to subsections (3) and (4)", "The court may order it without the trustee.")]),
    R("BIA-65.11-2", "65.11(2)", "65.11", "prohibition", "an individual debtor",
      "An individual may disclaim or resiliate under 65.11(1) only if carrying on a business, and only an "
      "agreement relating to the business.",
      ["The debtor is an individual"],
      "they may not disclaim or resiliate an agreement under subsection (1) unless they are carrying on a "
      "business",
      [E("exception", "65.11(1)",
         "they may not disclaim or resiliate an agreement under subsection (1) unless they are carrying on a business",
         "Individual-debtor restriction on the disclaimer or resiliation power in subsection 65.11(1).")]),
    R("BIA-65.11-3", "65.11(3)", "65.11", "permission", "a party to the agreement",
      "Within 15 days after the debtor's notice, a party to the agreement may, on notice to the other parties and "
      "the trustee, apply to the court for an order that the agreement not be disclaimed or resiliated.",
      ["Within 15 days after the debtor gives notice"],
      "Within 15 days after the day on which the debtor gives notice under subsection (1), a party to the "
      "agreement may",
      amounts=[("days after the notice to apply", 15, 1)]),
    R("BIA-65.11-4", "65.11(4)", "65.11", "permission", "a debtor",
      "If the trustee does not approve the proposed disclaimer or resiliation, the debtor may, on notice to the "
      "other parties and the trustee, apply to the court for an order that the agreement be disclaimed or "
      "resiliated.",
      ["The trustee does not approve"],
      "the debtor may, on notice to the other parties to the agreement and the trustee, apply to a court for an "
      "order that the agreement be disclaimed or resiliated"),
    R("BIA-65.11-5", "65.11(5)", "65.11", "duty", "the court",
      "In deciding whether to make the order, the court must consider, among other things, (a) whether the "
      "trustee approved; (b) whether the disclaimer or resiliation would enhance the prospects of a viable "
      "proposal; and (c) whether it would likely cause significant financial hardship to a party.",
      [],
      "In deciding whether to make the order, the court is to consider, among other things"),
    R("BIA-65.11-6", "65.11(6)", "65.11", "definition", "the Act",
      "An agreement is disclaimed or resiliated (a) if no 65.11(3) application is made, 30 days after the "
      "debtor's notice; (b) if the court dismisses that application, 30 days after the notice or a later day the "
      "court fixes; or (c) if the court orders it under 65.11(4), 30 days after the notice or a later day the "
      "court fixes.",
      [],
      "on the day that is 30 days after the day on which the debtor gives notice under subsection (1)",
      amounts=[("days after the notice", 30, 1)]),
    R("BIA-65.11-7", "65.11(7)", "65.11", "saving", "a licensee of intellectual property",
      "If the debtor granted a party a right to use intellectual property, the disclaimer or resiliation does "
      "not affect that right (including enforcing an exclusive use) for the term of the agreement and any "
      "extension as of right, as long as the party keeps performing its obligations on that use.",
      ["The debtor granted the party a right to use intellectual property",
       "The party continues to perform its obligations on the use"],
      "the disclaimer or resiliation does not affect the party’s right to use the intellectual property",
      [E("exception", "the party's right to use the intellectual property", "the disclaimer or resiliation does not affect the party’s right to use the intellectual property", "Saving against a disclaimer under 65.11(1), while the party keeps performing.")]),
    R("BIA-65.11-8", "65.11(8)", "65.11", "definition", "the Act",
      "A party who suffers a loss in relation to a disclaimer or resiliation is considered to have a provable "
      "claim.",
      ["The agreement is disclaimed or resiliated", "The party suffers a loss in relation to it"],
      "a party to the agreement who suffers a loss in relation to the disclaimer or resiliation is considered "
      "to have a provable claim",
      [E("deeming", "a party who suffers a loss from the disclaimer or resiliation, considered to have a provable claim", "is considered to have a provable claim", "")]),
    R("BIA-65.11-9", "65.11(9)", "65.11", "duty", "a debtor",
      "On request by a party, the debtor must give written reasons for the proposed disclaimer or resiliation "
      "within 5 days after the request.",
      ["A party to the agreement requests the reasons"],
      "provide in writing the reasons for the proposed disclaimer or resiliation within five days after the "
      "day on which the party requests them",
      amounts=[("days after the request", 5, 1)]),
    R("BIA-65.11-10", "65.11(10)", "65.11", "exemption", "the Act",
      "Section 65.11 does not apply to (a) an eligible financial contract; (b) a lease under s. 65.2(1); (c) a "
      "collective agreement; (d) a financing agreement where the debtor is the borrower; or (e) a lease of real "
      "property or an immovable where the debtor is the lessor.",
      [],
      "This section does not apply in respect of (a) an eligible financial contract",
      [E("exception", "65.11(1)", "This section does not apply",
         "The excluded agreements fall outside 65.11.")]),
]

# ---------------- s. 65.12: collective agreements ----------------
DATA += [
    R("BIA-65.12-1", "65.12(1)", "65.12", "permission", "an insolvent person",
      "An insolvent person for whom a notice of intention or a proposal has been filed, who is party to a "
      "collective agreement and cannot reach a voluntary agreement with the bargaining agent to revise it, may, "
      "on 5 days' notice to the bargaining agent, apply to the court for an order authorizing it to serve a "
      "notice to bargain under the governing collective bargaining law.",
      ["A notice of intention or a proposal has been filed",
       "The insolvent person is a party to a collective agreement",
       "The insolvent person cannot reach a voluntary agreement with the bargaining agent",
       "Five days' notice is given to the bargaining agent"],
      "apply to the court for an order authorizing the insolvent person to serve a notice to bargain",
      amounts=[("days of notice to the bargaining agent", 5, 1)]),
    R("BIA-65.12-2", "65.12(2)", "65.12", "power", "the court",
      "The court may issue the order only if satisfied that (a) the insolvent person could not make a viable "
      "proposal given the collective agreement's terms; (b) it has made good faith efforts to renegotiate; and "
      "(c) failing to issue the order is likely to cause it irreparable damage.",
      ["No viable proposal is possible under the agreement's terms",
       "Good faith efforts to renegotiate have been made",
       "Without the order irreparable damage is likely"],
      "The court may issue the order only if it is satisfied that"),
    R("BIA-65.12-3", "65.12(3)", "65.12", "prohibition", "the court and the trustee",
      "The creditors' vote on a proposal may not be delayed solely because the period under the governing "
      "collective bargaining law has not expired.",
      [],
      "The vote of the creditors in respect of a proposal may not be delayed solely because the period provided "
      "in the laws of the jurisdiction governing collective bargaining"),
    R("BIA-65.12-4", "65.12(4)", "65.12", "definition", "the Act",
      "If the parties agree to revise the collective agreement after proceedings under the Act have begun, the "
      "bargaining agent has a claim, as an unsecured creditor, for the value of its concessions for the "
      "remaining term.",
      ["The parties agree to revise the collective agreement after proceedings began"],
      "the bargaining agent that is a party to the agreement has a claim, as an unsecured creditor, for an "
      "amount equal to the value of concessions granted",
      defLinks=["BIA-65.12-7"]),
    R("BIA-65.12-5", "65.12(5)", "65.12", "power", "the court",
      "On application by the bargaining agent, and only after the insolvent person has been authorized to serve "
      "a notice to bargain, the court may order the person to make available specified information on the "
      "insolvent person's business or financial affairs relevant to the collective bargaining.",
      ["The bargaining agent applies, on notice",
       "The insolvent person has been authorized to serve a notice to bargain"],
      "The court may make the order only after the insolvent person has been authorized to serve a notice to "
      "bargain under subsection (1)"),
    R("BIA-65.12-6", "65.12(6)", "65.12", "saving", "the Act",
      "For greater certainty, a collective agreement the parties have not agreed to revise remains in force.",
      [],
      "any collective agreement that the insolvent person and the bargaining agent have not agreed to revise "
      "remains in force",
      [E("forGreaterCertainty", "65.12(1)", "For greater certainty",
         "No unilateral change to an unrevised collective agreement.")]),
    R("BIA-65.12-7", "65.12(7)", "65.12", "definition", "the Act",
      "For s. 65.12, the parties to a collective agreement are the insolvent person and the bargaining agent "
      "bound by it.",
      [],
      "the parties to a collective agreement are the insolvent person and the bargaining agent who are bound by "
      "the collective agreement"),
]

# ---------------- s. 65.13: disposition of assets ----------------
DATA += [
    R("BIA-65.13-1", "65.13(1)", "65.13", "prohibition", "an insolvent person",
      "An insolvent person for whom a notice of intention or a proposal has been filed may not sell or dispose "
      "of assets outside the ordinary course of business unless the court authorizes it; the court may do so "
      "despite any requirement for shareholder approval.",
      ["A notice of intention or a proposal has been filed",
       "The sale or disposition is outside the ordinary course of business",
       "The court has not authorized it"],
      "may not sell or otherwise dispose of assets outside the ordinary course of business unless authorized to "
      "do so by a court",
      [E("notwithstanding", "any requirement for shareholder approval, including one under federal or provincial law", "Despite any requirement for shareholder approval, including one under federal or provincial law", "Target outside the slice.")]),
    R("BIA-65.13-2", "65.13(2)", "65.13", "prohibition", "the court",
      "For an individual carrying on a business, the court may authorize the sale or disposition only of assets "
      "acquired for or used in the business.",
      ["The insolvent person is an individual carrying on a business"],
      "the court may authorize the sale or disposition only if the assets were acquired for or used in "
      "relation to the business"),
    R("BIA-65.13-3", "65.13(3)", "65.13", "duty", "an insolvent person",
      "An insolvent person applying for authorization must give notice of the application to the secured "
      "creditors likely to be affected.",
      ["The insolvent person applies for an authorization"],
      "shall give notice of the application to the secured creditors who are likely to be affected"),
    R("BIA-65.13-4", "65.13(4)", "65.13", "duty", "the court",
      "In deciding whether to authorize, the court must consider, among other things, (a) whether the sale "
      "process was reasonable; (b) whether the trustee approved it; (c) whether the trustee reported that the "
      "sale would be more beneficial to creditors than one in bankruptcy; (d) how far creditors were consulted; "
      "(e) the effects on creditors and other interested parties; and (f) whether the consideration is "
      "reasonable and fair, taking market value into account.",
      [],
      "In deciding whether to grant the authorization, the court is to consider, among other things"),
    R("BIA-65.13-5", "65.13(5)", "65.13", "prohibition", "the court",
      "If the sale is to a person related to the insolvent person, the court may authorize it, after "
      "considering 65.13(4), only if satisfied that (a) good faith efforts were made to sell to unrelated "
      "persons; and (b) the consideration is better than under any other offer made in the sale process.",
      ["The buyer is related to the insolvent person",
       "Good faith efforts to sell to unrelated persons were not made, or the consideration is not superior"],
      "grant the authorization only if it is satisfied that",
      defLinks=["BIA-65.13-6"]),
    R("BIA-65.13-6", "65.13(6)", "65.13", "definition", "the Act",
      "For 65.13(5), a person related to the insolvent person includes (a) its directors and officers; (b) a "
      "person who has or had, directly or indirectly, control in fact of it; and (c) a person related to a "
      "person in (a) or (b)." + REL,
      [],
      "a person who is related to the insolvent person includes"),
    R("BIA-65.13-7", "65.13(7)", "65.13", "power", "the court",
      "The court may authorize a sale free and clear of any security, charge or other restriction, and if it "
      "does it must order that other assets or the sale proceeds be subject to a security, charge or "
      "restriction in favour of the affected creditor.",
      ["The court authorizes the sale free and clear"],
      "The court may authorize a sale or disposition free and clear of any security, charge or other "
      "restriction"),
    R("BIA-65.13-8", "65.13(8)", "65.13", "prohibition", "the court",
      "The court may authorize the sale only if satisfied the insolvent person can and will make the payments "
      "s. 60(1.3)(a) and (1.5)(a) would have required had the court approved the proposal.",
      ["The court is not satisfied the employee and pension payments can and will be made"],
      "The court may grant the authorization only if the court is satisfied that the insolvent person can and "
      "will make the payments"),
    R("BIA-65.13-9", "65.13(9)", "65.13", "saving", "a licensee of intellectual property",
      "If on the filing day the insolvent person is party to an agreement granting another party a right to use "
      "intellectual property included in an authorized sale, the sale does not affect that right (including "
      "enforcing an exclusive use) for the term and any extension as of right, as long as the party keeps "
      "performing its obligations on that use.",
      ["The agreement existed on the filing day",
       "The agreement grants the other party a right to use intellectual property included in a sale authorized under 65.13(7)",
       "The other party continues to perform its obligations on the use"],
      "that sale or disposition does not affect the other party’s right to use the intellectual property",
      [E("exception", "the other party's right to use the intellectual property", "that sale or disposition does not affect the other party’s right to use the intellectual property", "Saving against a sale authorized under 65.13(7).")]),
]

# ---------------- ss. 65.2 to 65.22: commercial leases ----------------
DATA += [
    R("BIA-65.2-1", "65.2(1)", "65.2", "power", "an insolvent person",
      "Between the filing of a notice of intention and the filing of a proposal, or on filing a proposal, an "
      "insolvent commercial lessee under a lease of real property or an immovable may disclaim or resiliate the "
      "lease on 30 days' notice to the lessor, subject to 65.2(2)." + PRESC,
      ["The insolvent person is a commercial lessee of real property or an immovable",
       "Between the notice of intention and the proposal, or on filing the proposal",
       "Thirty days' notice is given to the lessor"],
      "the insolvent person may disclaim or resiliate the lease on giving thirty days notice to the lessor",
      [E("subjectTo", "65.2(2)", "subject to subsection (2)", "The lessor may challenge.")],
      amounts=[("days of notice to the lessor", 30, 1)]),
    R("BIA-65.2-2", "65.2(2)", "65.2", "duty", "the court",
      "Within 15 days after notice of the disclaimer or resiliation, the lessor may apply for a declaration that "
      "65.2(1) does not apply to the lease, and the court, on notice to any parties that it may direct and "
      "subject to 65.2(3), must make it.",
      ["The lessor applies within 15 days after the notice",
       "On notice to any parties that the court may direct"],
      "the lessor may apply to the court for a declaration that subsection (1) does not apply in respect of "
      "that lease, and the court, on notice to any parties that it may direct, shall, subject to subsection (3), "
      "make that declaration",
      [E("subjectTo", "65.2(3)", "shall, subject to subsection (3), make that declaration",
         "No declaration where the disclaimer is needed for a viable proposal.")],
      amounts=[("days after the notice to apply", 15, 1)]),
    R("BIA-65.2-3", "65.2(3)", "65.2", "prohibition", "the court",
      "No 65.2(2) declaration may be made if the court is satisfied the insolvent person could not make a viable "
      "proposal without disclaiming or resiliating this lease and all the other leases it has disclaimed or "
      "resiliated.",
      ["No viable proposal is possible without disclaiming this lease and the others"],
      "No declaration under subsection (2) shall be made if the court is satisfied that the insolvent person "
      "would not be able to make a viable proposal"),
    R("BIA-65.2-4-a", "65.2(4)(a)", "65.2", "definition", "the Act",
      "If a lease is disclaimed or resiliated under 65.2(1), the lessor has no claim for accelerated rent.",
      ["The lease is disclaimed or resiliated under 65.2(1)"],
      "the lessor has no claim for accelerated rent"),
    R("BIA-65.2-4-b", "65.2(4)(b)", "65.2", "duty", "the person making the proposal",
      "The proposal must state whether the lessor may prove a claim for its actual losses from the disclaimer "
      "or resiliation, or for the lesser of (i) the rent for the first year after it takes effect plus fifteen "
      "per cent of the rent for the rest of the term after that year, and (ii) three years' rent. The formula "
      "gives the second measure.",
      ["The lease is disclaimed or resiliated under 65.2(1)"],
      "the proposal must indicate whether the lessor may file a proof of claim for the actual losses resulting "
      "from the disclaimer or resiliation",
      formula={"lesser": [{"add": [{"var": "firstYearRent"}, {"rate": ["15/100", {"var": "remainderRent"}]}]},
                          {"var": "threeYearsRent"}]},
      amounts=[("per cent of the remaining rent", 15, 1), ("years of rent, cap", 3, 1)]),
    R("BIA-65.2-4-c", "65.2(4)(c)", "65.2", "permission", "the lessor",
      "The lessor may file a proof of claim as the proposal indicates.",
      ["The lease is disclaimed or resiliated under 65.2(1)"],
      "the lessor may file a proof of claim as indicated in the proposal"),
    R("BIA-65.2-5", "65.2(5)", "65.2", "duty", "the person making the proposal",
      "The lessor's claim must be put either (a) in a separate class of similar lessors' claims; or (b) in a "
      "class of unsecured claims that includes creditors who are not lessors.",
      [],
      "The lessor’s claim shall be included in either"),
    R("BIA-65.2-6", "65.2(6)", "65.2", "permission", "the lessor",
      "The lessor may vote on the proposal in whichever class its claim is in, for the amount of the claim as "
      "proven.",
      [],
      "The lessor is entitled to vote on the proposal in whichever class referred to in subsection (5) the "
      "lessor’s claim is included"),
    R("BIA-65.2-7", "65.2(7)", "65.2", "power", "the court",
      "On application at any time after the proposal is filed, the court may determine the classes of lessors' "
      "claims and the class into which a particular lessor's claim falls.",
      ["An application is made after the proposal is filed"],
      "determine the classes of claims of lessors and the class into which the claim of any of those particular "
      "lessors falls"),
    R("BIA-65.2-8", "65.2(8)", "65.2", "saving", "the Act",
      "Subsections 65.2(1) to (7) do not affect s. 146 (landlord and tenant rights in a bankruptcy) if the "
      "lessee becomes bankrupt. Section 146 is encoded by block bia-claims-priorities.",
      [],
      "Nothing in subsections (1) to (7) affects the operation of section 146 in the event of bankruptcy",
      [E("exception", "146", "Nothing in subsections (1) to (7) affects the operation of section 146",
         "Saving: s. 146 is encoded by block bia-claims-priorities (PR #89).")]),
    R("BIA-65.21", "65.21", "65.21", "applicationGate", "the Act",
      "Where, in a proposal by a bankrupt commercial lessee of real property or an immovable, the lease was "
      "surrendered, disclaimed or resiliated in the bankruptcy, 65.2(3) to (7) apply as if the person were an "
      "insolvent person who had disclaimed or resiliated under those provisions.",
      ["The proposal concerns a bankrupt commercial lessee",
       "The lease was surrendered, disclaimed or resiliated in the bankruptcy"],
      "subsections 65.2(3) to (7) apply in the same manner and to the same extent as if the person was not a "
      "bankrupt",
      [E("subjectTo", "65.2(3)", "subsections 65.2(3) to (7) apply",
         "Applies the lease provisions to a bankrupt lessee's proposal."),
       E("subjectTo", "65.2(4)(a)", "subsections 65.2(3) to (7) apply", ""),
       E("subjectTo", "65.2(4)(b)", "subsections 65.2(3) to (7) apply", ""),
       E("subjectTo", "65.2(4)(c)", "subsections 65.2(3) to (7) apply", ""),
       E("subjectTo", "65.2(5)", "subsections 65.2(3) to (7) apply", ""),
       E("subjectTo", "65.2(6)", "subsections 65.2(3) to (7) apply", ""),
       E("subjectTo", "65.2(7)", "subsections 65.2(3) to (7) apply", ""),
       E("deeming", "a bankrupt commercial lessee, treated as an insolvent person who disclaimed or resiliated under 65.2",
         "as if the person was not a bankrupt but was an insolvent person", "")]),
    R("BIA-65.22", "65.22", "65.22", "definition", "the Act",
      "If an insolvent person who disclaimed or resiliated a lease under 65.2(1) becomes bankrupt after court "
      "approval of the proposal and before it is fully performed, the lessor's claim for losses from the "
      "disclaimer (including accelerated rent) is reduced by the compensation paid under the proposal for those "
      "losses. The formula floors the reduced claim at zero.",
      ["The lease was disclaimed or resiliated under 65.2(1)",
       "Bankruptcy follows court approval and precedes full performance"],
      "shall be reduced by the amount of compensation paid under the proposal for losses resulting from the "
      "disclaimer or resiliation",
      formula={"excess": [{"var": "lessorClaim"}, {"var": "compensationPaid"}]}),
    R("BIA-65.3", "65.3", "65.3", "duty", "the trustee",
      "When a proposal is fully performed, the trustee must give a certificate to that effect to the debtor "
      "and the official receiver." + PRESC,
      ["The proposal is fully performed"],
      "Where a proposal is fully performed, the trustee shall give a certificate to that effect"),
]

# ---------------- s. 66: the Act applies; CCAA ----------------
DATA += [
    R("BIA-66-1", "66(1)", "66", "applicationGate", "the Act",
      "All the Act's provisions, except Division II of Part III, apply as far as applicable, with the necessary "
      "modifications, to Division I proposals.",
      [],
      "All the provisions of this Act, except Division II of this Part, in so far as they are applicable, apply",
      [E("subjectTo", "this Act", "All the provisions of this Act, except Division II of this Part, in so far as they are applicable, apply", "Gate: the rest of the Act applies to Division I proposals; target outside the slice."),
       E("exception", "Division II of this Part", "except Division II of this Part", "Division II rules do not apply to Division I proposals.")]),
    R("BIA-66-1.1", "66(1.1)", "66", "duty", "the court",
      "For 66(1), in deciding whether to order an assignment of the debtor's rights under s. 84.1(1), the court "
      "must consider, besides the s. 84.1(3) factors, whether the trustee approved the proposed assignment. "
      "Section 84.1 is encoded by block bia-property-exemptions.",
      ["The court is deciding an order under s. 84.1(1) in a proposal"],
      "the court is to consider, in addition to the factors referred to in subsection 84.1(3), whether the "
      "trustee approved the proposed assignment",
      ),
    R("BIA-66-1.2", "66(1.2)", "66", "duty", "the trustee",
      "For 66(1), the trustee must prepare the s. 151 final statement of receipts and disbursements without "
      "delay after (a) the debtor files or is deemed to file an assignment; (b) the trustee informs the "
      "creditors and the official receiver of a default under the proposal; or (c) the trustee gives the "
      "s. 65.3 certificate.",
      ["One of the three events has occurred"],
      "the trustee is to prepare the final statement of receipts and disbursements referred to in section 151 "
      "without delay",
      ),
    R("BIA-66-1.3", "66(1.3)", "66", "duty", "the official receiver",
      "For 66(1), the official receiver's examination under oath under s. 161(1) is held, on the attendance of "
      "the person for whom a notice of intention or proposal was filed, before court approval of the proposal "
      "or the person's bankruptcy.",
      ["Before the proposal is approved or the person becomes bankrupt"],
      "the examination under oath by the official receiver under subsection 161(1) is to be held",
      ),
    R("BIA-66-1.4", "66(1.4)", "66", "permission", "the Act",
      "Division I may be applied together with a federal or provincial Act that authorizes or provides for the "
      "sanction of compromises or arrangements between a corporation and its shareholders or a class of them.",
      [],
      "The provisions of this Division may be applied together with the provisions of an Act of Parliament, or "
      "of the legislature of a province"),
    R("BIA-66-2", "66(2)", "66", "prohibition", "any person",
      "Despite the Companies' Creditors Arrangement Act, (a) proceedings begun under that Act may not be dealt "
      "with or continued under this Act; and (b) Part III proceedings may not be begun for a company while a "
      "compromise or arrangement proposed under that Act has not been agreed to by the creditors or sanctioned "
      "by the court.",
      ["For (b): a CCAA compromise or arrangement is proposed and not yet agreed to or sanctioned"],
      "proceedings commenced under that Act shall not be dealt with or continued under this Act",
      [E("notwithstanding", "CCAA", "Notwithstanding the Companies’ Creditors Arrangement Act",
         "The Companies' Creditors Arrangement Act is outside this block and not encoded.")]),
]

# ---------------- Division II: consumer proposals ----------------
CD = ["BIA-66.11-cd"]
CP = ["BIA-66.11-cp"]
AD = ["BIA-66.11-a"]

# ---- s. 66.11 definitions; ss. 66.12 to 66.14 making and filing ----
DATA += [
    R("BIA-66.11-a", "66.11", "66.11", "definition", "the Act",
      "In Division II, administrator means (a) a trustee, or (b) a person appointed or designated by the "
      "Superintendent to administer consumer proposals.",
      [],
      "administrator means (a) a trustee, or (b) a person appointed or designated by the Superintendent to "
      "administer consumer proposals",
      defLinks=CP),
    R("BIA-66.11-cd", "66.11", "66.11", "definition", "the Act",
      "In Division II, consumer debtor means an individual who is bankrupt or insolvent and whose aggregate "
      "debts, excluding debts secured by the individual's principal residence, are not more than $250,000 or "
      "another prescribed amount. The formula gives the debts counted against the limit." + PRESC,
      ["The person is an individual", "The individual is bankrupt or insolvent",
       "Aggregate debts, less debts secured by the principal residence, are not more than $250,000 (or the "
       "prescribed amount)"],
      "consumer debtor means an individual who is bankrupt or insolvent and whose aggregate debts, excluding "
      "any debts secured by the individual’s principal residence, are not more than $250,000 or any other "
      "prescribed amount",
      formula={"sub": [{"var": "aggregateDebts"}, {"var": "residenceSecuredDebts"}]},
      amounts=[("debt limit, dollars", 250000, 1)]),
    R("BIA-66.11-cp", "66.11", "66.11", "definition", "the Act",
      "In Division II, consumer proposal means a proposal made under Division II.",
      [],
      "consumer proposal means a proposal made under this Division"),
    R("BIA-66.12-1", "66.12(1)", "66.12", "permission", "a consumer debtor",
      "A consumer debtor may make a consumer proposal, subject to 66.12(2) and s. 66.32(1).",
      [],
      "A consumer proposal may be made by a consumer debtor, subject to subsections (2) and 66.32(1)",
      [E("subjectTo", "66.12(2)", "subject to subsections (2) and 66.32(1)",
         "No consumer proposal while a Division I trustee is undischarged."),
       E("subjectTo", "66.32(1)", "subject to subsections (2) and 66.32(1)",
         "No new consumer proposal after an annulment until claims are paid.")],
      defLinks=CD + CP),
    R("BIA-66.12-1.1", "66.12(1.1)", "66.12", "permission", "the administrator",
      "Two or more consumer proposals may, in circumstances set by Superintendent's directives, be dealt with as "
      "one where the debtors' financial relationship makes that reasonable.",
      ["The circumstances are those specified in the Superintendent's directives",
       "The proposals could reasonably be dealt with together because of the debtors' financial relationship"],
      "Two or more consumer proposals may, in such circumstances as are specified in directives of the "
      "Superintendent, be dealt with as one consumer proposal",
      defLinks=CD + CP),
    R("BIA-66.12-2", "66.12(2)", "66.12", "prohibition", "a consumer debtor",
      "A consumer debtor who has filed a Division I notice of intention or proposal may not make a consumer "
      "proposal until the trustee under it has been discharged.",
      ["A Division I notice of intention or proposal has been filed",
       "The trustee under it has not been discharged"],
      "may not make a consumer proposal until the trustee appointed in respect of the notice of intention or "
      "proposal under Division I has been discharged",
      defLinks=CD + CP),
    R("BIA-66.12-3", "66.12(3)", "66.12", "duty", "a consumer debtor",
      "A consumer proposal must be made to the creditors generally.",
      [],
      "A consumer proposal shall be made to the creditors generally",
      defLinks=CP),
    R("BIA-66.12-4", "66.12(4)", "66.12", "permission", "a creditor",
      "Any creditor may respond to a consumer proposal by filing a proof of claim with the administrator in the "
      "manner of ss. 124 to 126 (unsecured) or ss. 124 to 134 (secured). Those sections are encoded by block "
      "bia-claims-priorities.",
      [],
      "Any creditor may respond to a consumer proposal by filing with the administrator a proof of claim",
      [E("subjectTo", "124", "sections 124 to 126",
         "Proof of claims, encoded by block bia-claims-priorities (PR #89).")],
      defLinks=CP + AD),
    R("BIA-66.12-5", "66.12(5)", "66.12", "duty", "a consumer debtor",
      "A consumer proposal must provide that its performance is completed within five years.",
      [],
      "A consumer proposal must provide that its performance is to be completed within five years",
      amounts=[("years to complete performance, most", 5, 1)],
      defLinks=CP),
    R("BIA-66.12-6", "66.12(6)", "66.12", "duty", "a consumer debtor",
      "A consumer proposal must provide (a) for paying, in priority to other claims, all claims directed to be "
      "paid in priority in the distribution of the debtor's property; (b) for paying all prescribed fees and "
      "expenses of the administrator and of any person giving counselling under s. 66.13(2)(b); and (c) for the "
      "manner of distributing dividends." + PRESC,
      [],
      "A consumer proposal must provide (a) for the payment in priority to other claims",
      defLinks=CD + CP + AD),
    R("BIA-66.13-1", "66.13(1)", "66.13", "duty", "a consumer debtor",
      "A consumer debtor who wishes to make a consumer proposal begins proceedings by (a) obtaining an "
      "administrator's help in preparing it; and (b) giving the administrator the prescribed information on "
      "its current financial situation." + PRESC,
      ["The consumer debtor wishes to make a consumer proposal"],
      "A consumer debtor who wishes to make a consumer proposal shall commence proceedings by",
      defLinks=CD + CP + AD),
    R("BIA-66.13-2", "66.13(2)", "66.13", "duty", "the administrator",
      "An administrator who agrees to help a consumer debtor must (a) investigate the debtor's property and "
      "financial affairs well enough to assess with reasonable accuracy its financial situation and the cause of "
      "its insolvency; (b) provide or arrange counselling under the Superintendent's directives under "
      "s. 5(4)(b); (c) prepare the consumer proposal in the prescribed form; and (d) subject to 66.13(3), file "
      "with the official receiver a copy of the proposal signed by the debtor and the prescribed statement of "
      "affairs." + PRESC,
      ["The administrator has agreed to assist the consumer debtor"],
      "An administrator who agrees to assist a consumer debtor shall",
      [E("subjectTo", "66.13(3)", "subject to subsection (3)", "No filing where the debtor appears ineligible.")],
      defLinks=CD + CP + AD),
    R("BIA-66.13-3", "66.13(3)", "66.13", "prohibition", "the administrator",
      "The administrator must not file a consumer proposal if it has reason to believe that (a) the debtor is "
      "not eligible to make one; or (b) something required by s. 66.13 or 66.12 has not been complied with.",
      ["The administrator has reason to believe the debtor is ineligible, or that ss. 66.12 or 66.13 were not "
       "complied with"],
      "The administrator shall not file a consumer proposal under paragraph (2)(d) if he has reason to believe "
      "that",
      defLinks=CP + AD),
    R("BIA-66.13-4", "66.13(4)", "66.13", "duty", "the administrator",
      "If, after filing, the administrator determines the debtor was not eligible, it must at once inform the "
      "creditors and the official receiver; the consumer proposal is not invalid by reason only of the "
      "ineligibility.",
      ["After filing, the administrator determines the debtor was not eligible"],
      "the consumer proposal is not invalid by reason only that the debtor was not eligible to make the "
      "consumer proposal",
      defLinks=CP + AD),
    R("BIA-66.14", "66.14", "66.14", "duty", "the administrator",
      "Within 10 days after filing a consumer proposal, the administrator must (a) file with the official "
      "receiver a report on its investigation, its opinion whether the proposal is reasonable and fair to the "
      "debtor and the creditors and whether the debtor can perform it, and a list of creditors with claims over "
      "$250; and (b) send every known creditor the proposal, the statement of affairs, the report, a proof of "
      "claim form and a statement that a meeting will be called only if s. 66.15 requires it and a court review "
      "only if requested under s. 66.22(1)." + PRESC,
      ["Within 10 days after filing the consumer proposal",
       "The creditor list covers claims exceeding $250"],
      "The administrator shall, within ten days after filing a consumer proposal with the official receiver",
      amounts=[("days after filing", 10, 1),
               ("claim threshold for the creditor list, dollars, exceeded", 250, 1)],
      defLinks=CD + CP + AD),
]

# ---- ss. 66.15 to 66.21: meeting, vote, deemed acceptance, inspectors ----
DATA += [
    R("BIA-66.15-1", "66.15(1)", "66.15", "power", "the official receiver",
      "The official receiver may, at any time within 45 days after the consumer proposal is filed, direct the "
      "administrator to call a meeting of creditors.",
      ["Within 45 days after the filing"],
      "The official receiver may, at any time within the forty-five day period following the filing of the "
      "consumer proposal, direct the administrator to call a meeting of creditors",
      amounts=[("days after filing", 45, 1)],
      defLinks=CP + AD),
    R("BIA-66.15-2", "66.15(2)", "66.15", "duty", "the administrator",
      "The administrator must call a meeting of creditors (a) at once when directed by the official receiver; "
      "or (b) at the end of the 45-day period if creditors with at least 25 per cent in value of the proven "
      "claims have asked for one; the meeting must be held within 21 days after it is called. The formula gives "
      "the 25 per cent threshold.",
      ["The official receiver directed it, or creditors with at least 25 per cent in value of the proven claims "
       "requested it by the end of the 45 days"],
      "if at that time creditors having in the aggregate at least twenty-five per cent in value of the proven "
      "claims have so requested",
      formula={"rate": ["25/100", {"var": "provenClaimsValue"}]},
      amounts=[("days after filing", 45, 1), ("per cent in value of proven claims, at least", 25, 1),
               ("days after calling to hold the meeting", 21, 1)],
      defLinks=CP + AD),
    R("BIA-66.15-3", "66.15(3)", "66.15", "duty", "the administrator",
      "At least 10 days before the meeting, the administrator must send the consumer debtor, every known "
      "creditor and the official receiver a notice of its time and place, a proxy form and other prescribed "
      "information." + PRESC,
      ["At least 10 days before the meeting"],
      "at least ten days before a meeting called pursuant to this section, send to the consumer debtor, every "
      "known creditor and the official receiver",
      amounts=[("days before the meeting, at least", 10, 1)],
      defLinks=CD + AD),
    R("BIA-66.16-1", "66.16(1)", "66.16", "duty", "the official receiver",
      "The official receiver or its nominee chairs a meeting under s. 66.15 or 66.37 and decides any questions "
      "or disputes at it; any creditor may appeal a decision to the court.",
      [],
      "The official receiver, or the nominee thereof, shall be the chair of a meeting called pursuant to section "
      "66.15"),
    R("BIA-66.16-2", "66.16(2)", "66.16", "duty", "the chair of the meeting",
      "Where the creditors so require by ordinary resolution, the meeting must be adjourned to a time and place "
      "the chair fixes (a) for further appraisal and investigation of the consumer debtor's affairs and "
      "property; or (b) for examination under oath of the debtor or another knowledgeable person. Transcribed "
      "testimony is placed before the adjourned meeting and may be read in court on any application to approve "
      "the consumer proposal.",
      ["The creditors require it by ordinary resolution"],
      "the meeting shall be adjourned to such time and place as may be fixed by the chair",
      defLinks=CP + CD),
    R("BIA-66.17-1", "66.17(1)", "66.17", "permission", "a creditor",
      "Any creditor who has proved a claim may indicate assent or dissent to the administrator at or before a "
      "meeting, or before the 45-day period after filing expires." + PRESC,
      ["The creditor has proved a claim"],
      "may indicate assent to or dissent from the consumer proposal in the prescribed manner to the "
      "administrator",
      amounts=[("days after filing", 45, 1)],
      defLinks=CP + AD),
    R("BIA-66.17-2", "66.17(2)", "66.17", "definition", "the Act",
      "Unless rescinded, an assent or dissent received by the administrator at or before a meeting has effect "
      "as if the creditor had been present and voted.",
      ["The assent or dissent was received at or before the meeting", "It has not been rescinded"],
      "has effect as if the creditor had been present and had voted at the meeting",
      [E("deeming", "an assent or dissent received at or before the meeting, treated as the creditor's vote at the meeting",
         "has effect as if the creditor had been present and had voted at the meeting", "")],
      defLinks=AD),
    R("BIA-66.18-1", "66.18(1)", "66.18", "definition", "the Act",
      "If, when the 45-day period after filing ends, no obligation has arisen under 66.15(2) to call a meeting, "
      "the consumer proposal is deemed accepted by the creditors.",
      ["The 45-day period after filing has ended", "No obligation to call a meeting has arisen under 66.15(2)"],
      "the consumer proposal is deemed to be accepted by the creditors",
      [E("deeming", "the consumer proposal, deemed accepted by the creditors when no meeting is owed at day 45",
         "the consumer proposal is deemed to be accepted by the creditors", "")],
      amounts=[("days after filing", 45, 1)],
      defLinks=CP),
    R("BIA-66.18-2", "66.18(2)", "66.18", "definition", "the Act",
      "If there is no quorum at a meeting of creditors, the consumer proposal is deemed accepted by the "
      "creditors.",
      ["No quorum at the meeting"],
      "Where there is no quorum at a meeting of creditors, the consumer proposal shall be deemed to be accepted "
      "by the creditors",
      [E("deeming", "the consumer proposal, deemed accepted by the creditors for want of quorum",
         "shall be deemed to be accepted by the creditors", "")],
      defLinks=CP),
    R("BIA-66.19-1", "66.19(1)", "66.19", "power", "the creditors",
      "At a meeting, the creditors may by ordinary resolution, all voting as one class, accept or refuse the "
      "consumer proposal as filed or as altered, subject to the rights of secured creditors.",
      [],
      "the creditors may by ordinary resolution, voting all as one class, accept or refuse the consumer proposal",
      [E("subjectTo", "secured creditors", "subject to the rights of secured creditors",
         "No single target provision; s. 2 secured creditor and s. 69.2 are linked by note.")],
      defLinks=CP),
    R("BIA-66.19-2", "66.19(2)", "66.19", "prohibition", "a creditor related to the consumer debtor",
      "A creditor related to the consumer debtor may vote against, but not for, acceptance of the consumer "
      "proposal." + REL,
      ["The creditor is related to the consumer debtor"],
      "A creditor who is related to the consumer debtor may vote against but not for the acceptance of the "
      "consumer proposal",
      defLinks=CD + CP),
    R("BIA-66.19-3", "66.19(3)", "66.19", "prohibition", "the administrator",
      "The administrator, as a creditor, may not vote on the consumer proposal.",
      ["The administrator is also a creditor"],
      "The administrator, as a creditor, may not vote on the consumer proposal",
      defLinks=CP + AD),
    R("BIA-66.2-supervision", "66.2", "66.2", "permission", "the creditors",
      "The creditors, with the consumer debtor's consent, may include terms on the supervision of the debtor's "
      "affairs in the consumer proposal as they deem advisable.",
      ["The consumer debtor consents"],
      "with the consent of the consumer debtor, may include such provisions or terms in the consumer proposal",
      defLinks=CD + CP),
    R("BIA-66.21", "66.21", "66.21", "permission", "the creditors",
      "The creditors may appoint up to three inspectors of the consumer debtor's estate, with an inspector's "
      "powers under the Act subject to any extension or restriction in the consumer proposal.",
      ["No more than three inspectors"],
      "The creditors may appoint up to three inspectors of the estate of the consumer debtor",
      amounts=[("inspectors, most", 3, 1)],
      defLinks=CP + CD),
]

# ---- ss. 66.22 to 66.27: court review, approval, payments ----
DATA += [
    R("BIA-66.22-1", "66.22(1)", "66.22", "duty", "the administrator",
      "Where a consumer proposal is accepted or deemed accepted, the administrator must at once apply to the "
      "court for a review if the official receiver or another interested party asks within 15 days after the "
      "acceptance or deemed acceptance.",
      ["The consumer proposal is accepted or deemed accepted",
       "The official receiver or an interested party requests a review within 15 days"],
      "if requested by the official receiver or any other interested party within fifteen days after the day "
      "of acceptance or deemed acceptance, forthwith apply to the court to have the consumer proposal reviewed",
      amounts=[("days after acceptance to request a review", 15, 1)],
      defLinks=CP + AD),
    R("BIA-66.22-2", "66.22(2)", "66.22", "definition", "the Act",
      "If, at the end of the fifteenth day after acceptance or deemed acceptance, no obligation has arisen under "
      "66.22(1) to apply to the court, the consumer proposal is deemed approved by the court.",
      ["Fifteen days have passed since acceptance or deemed acceptance",
       "No review was requested under 66.22(1)"],
      "the consumer proposal is deemed to be approved by the court",
      [E("deeming", "the consumer proposal, deemed approved by the court when no review is requested",
         "the consumer proposal is deemed to be approved by the court", "")],
      amounts=[("days after acceptance", 15, 1)],
      defLinks=CP),
    R("BIA-66.23", "66.23", "66.23", "duty", "the administrator",
      "On applying under 66.22(1), the administrator must (a) send notice of the hearing at least 15 days before "
      "it to the consumer debtor, every creditor who has proved a claim and the official receiver; (b) send the "
      "official receiver a copy of its report at least 10 days before the hearing; and (c) file with the court, "
      "at least 2 days before the hearing, a report on the consumer proposal and the debtor's conduct." + PRESC,
      ["The administrator has applied under 66.22(1)"],
      "send a notice of the hearing of the application, in the prescribed manner and at least fifteen days "
      "before the date of the hearing",
      amounts=[("days before the hearing to send notice, at least", 15, 1),
               ("days before the hearing to send the report, at least", 10, 1),
               ("days before the hearing to file the report, at least", 2, 1)],
      defLinks=CD + CP + AD),
    R("BIA-66.24-1", "66.24(1)", "66.24", "duty", "the court",
      "Before approving the consumer proposal, the court must hear the administrator's report and the official "
      "receiver, the administrator, the consumer debtor, any opposing, objecting or dissenting creditor or other "
      "interested party, and any further evidence it requires.",
      ["Before approving the consumer proposal"],
      "The court shall, before approving the consumer proposal, hear the report mentioned in paragraph 66.23(c)",
      defLinks=CD + CP + AD),
    R("BIA-66.24-2", "66.24(2)", "66.24", "prohibition", "the court",
      "The court must refuse to approve the consumer proposal if it considers its terms not reasonable or not "
      "fair to the consumer debtor and the creditors.",
      ["The terms are not reasonable, or not fair to the consumer debtor and the creditors"],
      "the court shall refuse to approve the consumer proposal",
      defLinks=CD + CP),
    R("BIA-66.24-2-may", "66.24(2)", "66.24", "power", "the court",
      "The court may refuse to approve the consumer proposal whenever it is established that the consumer "
      "debtor (a) committed an offence under ss. 198 to 200; or (b) was not eligible to make a consumer proposal "
      "when it was filed.",
      ["An offence under ss. 198 to 200, or ineligibility at filing, is established"],
      "the court may refuse to approve the consumer proposal whenever it is established that the consumer "
      "debtor",
      defLinks=CD + CP),
    R("BIA-66.24-3", "66.24(3)", "66.24", "prohibition", "the court",
      "The court must refuse to approve a consumer proposal that does not comply with s. 66.12(5) and (6).",
      ["The consumer proposal does not comply with s. 66.12(5) and (6)"],
      "The court shall refuse to approve a consumer proposal if it does not comply with subsections 66.12(5) "
      "and (6)",
      defLinks=CP),
    R("BIA-66.24-4", "66.24(4)", "66.24", "power", "the court",
      "Subject to 66.24(1) to (3), the court may either approve or refuse to approve the consumer proposal.",
      [],
      "the court may either approve or refuse to approve the consumer proposal",
      [E("subjectTo", "66.24(1)", "Subject to subsections (1) to (3)",
         "The hearing and refusal rules bind the discretion."),
       E("subjectTo", "66.24(2)", "Subject to subsections (1) to (3)", ""),
       E("subjectTo", "66.24(3)", "Subject to subsections (1) to (3)", "")],
      defLinks=CP),
    R("BIA-66.25", "66.25", "66.25", "permission", "a consumer debtor",
      "A consumer debtor may withdraw a consumer proposal (a) at any time before its deemed approval under "
      "66.22(2), where no court review is requested; or (b) where a review is requested, at any time before the "
      "court approves or refuses it under s. 66.24.",
      ["Before deemed approval, or before the court's decision on a requested review"],
      "A consumer debtor may withdraw a consumer proposal",
      defLinks=CD + CP),
    R("BIA-66.251", "66.251", "66.251", "duty", "the administrator",
      "Where a proposal is approved or deemed approved and does not provide for distributing available moneys "
      "at least once every three months, the administrator, on learning of a change in the consumer debtor's "
      "circumstances that it concludes (after consulting the debtor where practicable) could jeopardize the "
      "debtor's ability to meet the proposal, must at once notify the official receiver and every known "
      "creditor in writing.",
      ["The proposal is approved or deemed approved",
       "It does not provide for distributions at least once every three months",
       "The change could jeopardize the debtor's ability to perform"],
      "the administrator shall forthwith, upon ascertaining any change in the consumer debtor’s circumstances",
      amounts=[("months between distributions, most, for the rule not to apply", 3, 1)],
      defLinks=CD + AD),
    R("BIA-66.26-1", "66.26(1)", "66.26", "duty", "the administrator",
      "All moneys payable under the consumer proposal are paid to the administrator, who, after paying the fees "
      "and expenses in s. 66.12(6)(b), must distribute available moneys to the creditors as the proposal "
      "provides.",
      [],
      "All moneys payable under the consumer proposal shall be paid to the administrator",
      defLinks=CP + AD),
    R("BIA-66.26-2", "66.26(2)", "66.26", "permission", "the administrator",
      "In circumstances set by Superintendent's directives and with the Superintendent's approval, the "
      "administrator may deposit all moneys relating to the administration of consumer proposals in a single "
      "trust account.",
      ["The circumstances are those specified in the Superintendent's directives",
       "The Superintendent approves"],
      "the administrator may deposit all moneys relating to the administration of consumer proposals in a "
      "single trust account",
      defLinks=AD + CP),
    R("BIA-66.26-3", "66.26(3)", "66.26", "applicationGate", "the Act",
      "Section 147 (the levy) applies, with the necessary modifications, to all distributions by the "
      "administrator under 66.26(1). Section 147 is encoded by block bia-claims-priorities.",
      [],
      "Section 147 applies, with such modifications as the circumstances require, to all distributions made to "
      "the creditors by the administrator",
      [E("subjectTo", "147", "Section 147 applies",
         "The Superintendent's levy, encoded by block bia-claims-priorities (PR #89).")],
      defLinks=AD),
    R("BIA-66.27", "66.27", "66.27", "duty", "the administrator",
      "Within 5 days after (a) refusal of a consumer proposal by the creditors, (b) refusal by the court, or (c) "
      "withdrawal by the consumer debtor, the administrator must notify the consumer debtor, every known "
      "creditor and the official receiver." + PRESC,
      ["The consumer proposal was refused by the creditors or the court, or withdrawn"],
      "The administrator shall, within five days after",
      amounts=[("days after the event", 5, 1)],
      defLinks=CD + CP + AD),
]

# ---- ss. 66.28 to 66.29: claims, binding effect, certificate ----
DATA += [
    R("BIA-66.28-1", "66.28(1)", "66.28", "definition", "the Act",
      "Creditors' claims under a consumer proposal are determined as at the filing of the consumer proposal.",
      [],
      "The time with respect to which the claims of creditors shall be determined is the time of the filing of "
      "the consumer proposal",
      defLinks=CP),
    R("BIA-66.28-2", "66.28(2)", "66.28", "definition", "the Act",
      "Subject to 66.28(2.1), a consumer proposal accepted or deemed accepted and approved or deemed approved "
      "binds creditors for (a) all unsecured claims; and (b) secured claims for which proofs of claim were filed "
      "under ss. 124 to 134.",
      ["The consumer proposal is accepted or deemed accepted, and approved or deemed approved"],
      "is binding on creditors in respect of (a) all unsecured claims",
      [E("subjectTo", "66.28(2.1)", "Subject to subsection (2.1)",
         "Debts under s. 178(1) are released only on the stated terms.")],
      defLinks=CP),
    R("BIA-66.28-2.1", "66.28(2.1)", "66.28", "saving", "the consumer debtor",
      "An accepted and approved consumer proposal does not release the consumer debtor from a debt or liability "
      "in s. 178(1) unless the proposal explicitly provides for compromising it and the creditor concerned voted "
      "to accept. Section 178 is encoded by block bia-discharge.",
      ["The debt or liability is one referred to in s. 178(1)",
       "The proposal does not explicitly compromise it, or that creditor did not vote to accept"],
      "does not release the consumer debtor from any particular debt or liability referred to in subsection "
      "178(1)",
      [E("exception", "liability for a debt or liability referred to in s. 178(1)",
         "does not release the consumer debtor from any particular debt or liability referred to in subsection 178(1)",
         "Saving against the binding effect in 66.28(2); s. 178 is encoded by block bia-discharge (PR #53).")],
      defLinks=CD + CP),
    R("BIA-66.28-3", "66.28(3)", "66.28", "saving", "a creditor",
      "A creditor's acceptance of a consumer proposal does not release any person who would not be released by "
      "the consumer debtor's discharge.",
      [],
      "The acceptance of a consumer proposal by a creditor does not release any person who would not be "
      "released under this Act by the discharge of the consumer debtor",
      [E("exception", "the liability of any person who would not be released by the consumer debtor's discharge",
         "does not release any person who would not be released under this Act by the discharge of the consumer debtor",
         "Saving: co-obligors stay liable despite a creditor's acceptance.")],
      defLinks=CD + CP),
    R("BIA-66.29-1", "66.29(1)", "66.29", "power", "the administrator",
      "If a consumer proposal is approved or deemed approved, the administrator may, if it believes on "
      "reasonable grounds that the debtor owns land or other valuable property, issue a certificate for the "
      "proposal and file it wherever a certificate of judgment, writ of seizure and sale or similar document "
      "may be filed, or a legal hypothec of judgment creditors registered.",
      ["The consumer proposal is approved or deemed approved",
       "The administrator believes on reasonable grounds the debtor owns land or other valuable property"],
      "issue a certificate in respect of the proposal",
      defLinks=CP + AD),
    R("BIA-66.29-2", "66.29(2)", "66.29", "definition", "the Act",
      "A certificate filed under 66.29(1) operates as a certificate of judgment, writ of execution or legal "
      "hypothec of judgment creditors until the proposal is fully performed.",
      ["The certificate has been filed", "The proposal is not yet fully performed"],
      "operates as a certificate of judgment, writ of execution or legal hypothec of judgment creditors until "
      "the proposal is fully performed",
      [E("deeming", "the administrator's filed certificate, treated as a certificate of judgment, writ of execution or legal hypothec", "operates as a certificate of judgment, writ of execution or legal hypothec of judgment creditors", "Until the proposal is fully performed.")]),
]

# ---- ss. 66.3 to 66.32: annulment, deemed annulment, revival ----
DATA += [
    R("BIA-66.3-1", "66.3(1)", "66.3", "power", "the court",
      "Where a provision of a consumer proposal is in default, or it appears to the court that (a) the debtor "
      "was not eligible when the proposal was filed, (b) the proposal cannot continue without injustice or undue "
      "delay, or (c) court approval was obtained by fraud, the court may, on application and with the notice it "
      "directs, annul the consumer proposal.",
      ["Default, ineligibility at filing, injustice or undue delay, or fraud", "An application is made"],
      "the court may, on application, with such notice as the court may direct to the consumer debtor",
      defLinks=AD + CD + CP),
    R("BIA-66.3-2", "66.3(2)", "66.3", "saving", "the Act",
      "An annulment order is without prejudice to any sale, disposition, payment or other thing duly done under "
      "the consumer proposal, and a guarantee given under it stays in force on its terms.",
      ["An annulment order has been made"],
      "shall be made without prejudice to the validity of any sale, disposition of property or payment duly "
      "made",
      [E("exception", "the validity of any sale, disposition of property or payment duly made, or anything duly done under the consumer proposal",
         "without prejudice to the validity of any sale, disposition of property or payment duly made",
         "Saving against the 66.3(1) annulment order."),
       E("notwithstanding", "66.3(1)", "notwithstanding the annulment of the consumer proposal",
         "A guarantee given under the consumer proposal survives the annulment.")],
      defLinks=CP),
    R("BIA-66.3-3", "66.3(3)", "66.3", "power", "the court",
      "Although accepted or approved, a consumer proposal may be annulled by court order at the request of the "
      "administrator or any creditor whenever the consumer debtor is afterwards convicted of an offence under "
      "the Act.",
      ["The consumer debtor is afterwards convicted of an offence under the Act",
       "The administrator or a creditor requests the annulment"],
      "may be annulled by order of the court at the request of the administrator or of any creditor",
      defLinks=CD + CP + AD),
    R("BIA-66.3-4", "66.3(4)", "66.3", "duty", "the administrator",
      "Where the consumer proposal of a consumer debtor who is not a bankrupt is annulled under s. 66.3, the "
      "administrator must at once inform the creditors and file a report with the official receiver." + PRESC,
      ["The consumer debtor is not a bankrupt", "The consumer proposal has been annulled under s. 66.3"],
      "the administrator shall forthwith so inform the creditors and file a report thereof in the prescribed "
      "form with the official receiver",
      defLinks=CD + CP + AD),
    R("BIA-66.3-5", "66.3(5)", "66.3", "definition", "the Act",
      "Where a consumer proposal made by a bankrupt is annulled, (a) the consumer debtor is deemed to have made "
      "an assignment on the annulment, and the order must say so; (b) the trustee who is administrator must, "
      "within 5 days after the order, send notice of the s. 102 meeting, where the creditors may by ordinary "
      "resolution, despite s. 14, affirm the trustee or appoint another; and (c) the trustee must at once file a "
      "report with the official receiver, who must issue a certificate of assignment with the same effect as an "
      "assignment under s. 49." + PRESC,
      ["The consumer proposal was made by a bankrupt", "It is annulled"],
      "the consumer debtor is deemed on the annulment to have made an assignment and the order annulling the "
      "proposal shall so state",
      [E("deeming", "the consumer debtor, deemed to have made an assignment on the annulment",
         "is deemed on the annulment to have made an assignment", ""),
       E("deeming", "the official receiver's certificate of assignment, given the effect of an assignment filed under s. 49", "which has the same effect for the purposes of this Act as an assignment filed pursuant to section 49", "Assignments (s. 49) are outside this block."),
       E("notwithstanding", "14", "notwithstanding section 14",
         "Appointment of trustees (s. 14) is outside this block and not encoded.")],
      amounts=[("days after the order to send notice", 5, 1)],
      defLinks=AD + CD + CP),
    R("BIA-66.31-1-a", "66.31(1)(a)", "66.31", "definition", "the Act",
      "Unless the court has ordered otherwise or an amendment has been filed, a consumer proposal with payments "
      "monthly or more often is deemed annulled on the day the consumer debtor is in default for an amount equal "
      "to or more than three payments. The formula gives that default amount where the payments are equal; with "
      "unequal instalments the three payments are summed as scheduled.",
      ["The court has not ordered otherwise", "No amendment has been filed",
       "Payments are monthly or more frequent",
       "The amount in default is equal to or more than three payments"],
      "the day on which the consumer debtor is in default for an amount that is equal to or more than the amount "
      "of three payments",
      [E("deeming", "the consumer proposal, deemed annulled on a default of three payments",
         "a consumer proposal is deemed to be annulled on", "Deemed annulment without a court order.")],
      formula={"mul": [{"lit": "3"}, {"var": "paymentAmount"}]},
      amounts=[("payments in default", 3, 1)],
      defLinks=CD + CP),
    R("BIA-66.31-1-b", "66.31(1)(b)", "66.31", "definition", "the Act",
      "Unless the court has ordered otherwise or an amendment has been filed, a consumer proposal with payments "
      "less often than monthly is deemed annulled three months after the day the consumer debtor defaults on "
      "any payment.",
      ["The court has not ordered otherwise", "No amendment has been filed",
       "Payments are less frequent than monthly",
       "Three months have passed since a default on any payment"],
      "the day that is three months after the day on which the consumer debtor is in default in respect of any "
      "payment",
      [E("deeming", "the consumer proposal, deemed annulled three months after a default",
         "a consumer proposal is deemed to be annulled on", "Deemed annulment without a court order.")],
      amounts=[("months after the default", 3, 1)],
      defLinks=CD + CP),
    R("BIA-66.31-2", "66.31(2)", "66.31", "definition", "the Act",
      "If an amendment filed before a deemed annulment under 66.31(1) is withdrawn or refused by the creditors "
      "or the court, the consumer proposal is deemed annulled when the amendment is withdrawn or refused.",
      ["An amendment was filed before the deemed annulment", "It is withdrawn or refused"],
      "the consumer proposal is deemed to be annulled at the time that the amendment is withdrawn or refused",
      [E("deeming", "the consumer proposal, deemed annulled when the amendment is withdrawn or refused",
         "is deemed to be annulled at the time that the amendment is withdrawn or refused", "")],
      defLinks=CP),
    R("BIA-66.31-3", "66.31(3)", "66.31", "duty", "the administrator",
      "Without delay after a deemed annulment, the administrator must (a) file a report with the official "
      "receiver; and (b) notify the creditors." + PRESC,
      ["The consumer proposal is deemed annulled"],
      "Without delay after a consumer proposal is deemed to be annulled, the administrator shall",
      defLinks=CP + AD),
    R("BIA-66.31-4", "66.31(4)", "66.31", "definition", "the Act",
      "If a consumer proposal made by a bankrupt is deemed annulled, (a) the consumer debtor is deemed to have "
      "made an assignment on that day; (b) the trustee who is administrator must, within 5 days, send notice of "
      "the s. 102 meeting, where the creditors may by ordinary resolution, despite s. 14, affirm the trustee or "
      "appoint another; and (c) the trustee must file a report without delay and the official receiver must "
      "issue a certificate of assignment with the same effect as an assignment under s. 49." + PRESC,
      ["The consumer proposal was made by a bankrupt", "It is deemed annulled"],
      "the consumer debtor is deemed to have made an assignment on the day on which the consumer proposal is "
      "deemed to be annulled",
      [E("deeming", "the consumer debtor, deemed to have made an assignment on the day of the deemed annulment",
         "is deemed to have made an assignment", ""),
       E("deeming", "the official receiver's certificate of assignment, given the effect of an assignment filed under s. 49", "which has the same effect for the purposes of this Act as an assignment filed under section 49", "Assignments (s. 49) are outside this block."),
       E("notwithstanding", "14", "despite section 14",
         "Appointment of trustees (s. 14) is outside this block and not encoded.")],
      amounts=[("days after the deemed annulment to send notice", 5, 1)],
      defLinks=AD + CD + CP),
    R("BIA-66.31-5", "66.31(5)", "66.31", "saving", "the Act",
      "A deemed annulment does not prejudice any sale, disposition, payment or other thing duly done under the "
      "consumer proposal, and a guarantee given under it stays in force on its terms.",
      ["The consumer proposal is deemed annulled"],
      "A deemed annulment of a consumer proposal does not prejudice the validity of any sale or disposition of "
      "property or payment duly made",
      [E("exception", "the validity of any sale or disposition of property or payment duly made, or anything duly done under the consumer proposal",
         "does not prejudice the validity of any sale or disposition of property or payment duly made",
         "Saving against a deemed annulment."),
       E("notwithstanding", "66.31(1)(a)", "despite the deemed annulment", "A guarantee survives the deemed annulment."),
       E("notwithstanding", "66.31(1)(b)", "despite the deemed annulment", ""),
       E("notwithstanding", "66.31(2)", "despite the deemed annulment", "")],
      defLinks=CP),
    R("BIA-66.31-6", "66.31(6)", "66.31", "permission", "the administrator",
      "After a deemed annulment of a consumer proposal made by someone other than a bankrupt, the administrator "
      "may, if it considers it appropriate and with notice to the official receiver, send the creditors, within "
      "30 days (or a prescribed number) after the deemed annulment, a notice that the proposal will be revived "
      "automatically 60 days (or a prescribed number) after the deemed annulment unless a creditor files a "
      "notice of objection." + PRESC,
      ["The consumer debtor is not a bankrupt",
       "The notice is sent within 30 days (or the prescribed number) after the deemed annulment"],
      "a notice in the prescribed form informing them that the consumer proposal will be automatically revived",
      amounts=[("days after the deemed annulment to send the notice", 30, 1),
               ("days after the deemed annulment for automatic revival", 60, 1)],
      defLinks=CP + AD),
    R("BIA-66.31-7", "66.31(7)", "66.31", "definition", "the Act",
      "If the administrator sent the notice and no notice of objection is filed in the 66.31(6) period, the "
      "consumer proposal is revived automatically when that period ends.",
      ["The administrator sent the 66.31(6) notice", "No notice of objection was filed in the period"],
      "the consumer proposal is automatically revived on the expiry of that period",
      defLinks=AD + CP),
    R("BIA-66.31-8", "66.31(8)", "66.31", "duty", "the administrator",
      "If a notice of objection is filed in the 66.31(6) period, the administrator must without delay notify the "
      "official receiver and each creditor that the proposal will not be revived automatically." + PRESC,
      ["A notice of objection was filed in the period"],
      "the administrator is to send, without delay, to the official receiver and to each creditor a notice",
      defLinks=CP + AD),
    R("BIA-66.31-9", "66.31(9)", "66.31", "power", "the court",
      "The administrator may at any time apply to the court, with notice to the official receiver and the "
      "creditors, to revive a deemed-annulled consumer proposal of a debtor who is not a bankrupt, and the court "
      "may revive it on terms it considers appropriate.",
      ["The consumer debtor is not a bankrupt", "The consumer proposal was deemed annulled"],
      "may make an order reviving the consumer proposal, on any terms that the court considers appropriate",
      defLinks=CD + CP + AD),
    R("BIA-66.31-10", "66.31(10)", "66.31", "duty", "the administrator",
      "Without delay after a revival, the administrator must (a) file a report with the official receiver; and "
      "(b) notify the creditors." + PRESC,
      ["The consumer proposal is revived"],
      "Without delay after a consumer proposal is revived, the administrator shall",
      defLinks=CP + AD),
    R("BIA-66.31-11", "66.31(11)", "66.31", "saving", "the Act",
      "A revival does not prejudice anything duly done, between the deemed annulment and the revival, by a "
      "creditor exercising rights revived by s. 66.32(2).",
      ["The consumer proposal is revived"],
      "The revival of a consumer proposal does not prejudice the validity of anything duly done",
      [E("exception", "anything duly done by a creditor under rights revived by 66.32(2) before the revival",
         "The revival of a consumer proposal does not prejudice the validity of anything duly done",
         "Saving against the revival.")],
      defLinks=CP),
    R("BIA-66.32-1", "66.32(1)", "66.32", "prohibition", "a consumer debtor",
      "Unless the court orders otherwise, where a consumer proposal is annulled or deemed annulled, the consumer "
      "debtor (a) may not make another consumer proposal, and (b) is not entitled to the stays in ss. 69 to "
      "69.2, until all claims proved and accepted are paid in full or extinguished under s. 178(2).",
      ["The consumer proposal is annulled or deemed annulled", "The court has not ordered otherwise",
       "Not all proved and accepted claims are paid in full or extinguished under s. 178(2)"],
      "may not make another consumer proposal",
      [E("exception", "69", "is not entitled to any relief provided by sections 69 to 69.2",
         "The stays, encoded by block bia-property-exemptions (PR #61)."),
       E("exception", "69.1", "is not entitled to any relief provided by sections 69 to 69.2", ""),
       E("exception", "69.2", "is not entitled to any relief provided by sections 69 to 69.2", "")],
      defLinks=CD + CP),
    R("BIA-66.32-2", "66.32(2)", "66.32", "definition", "the Act",
      "Where a consumer proposal is annulled or deemed annulled, the creditors' rights revive for the amount of "
      "their claims less any dividends received. The formula floors the revived amount at zero.",
      ["The consumer proposal is annulled or deemed annulled"],
      "the rights of the creditors are revived for the amount of their claims less any dividends received",
      formula={"excess": [{"var": "creditorClaim"}, {"var": "dividendsReceived"}]},
      defLinks=CP),
]

# ---- ss. 66.34 to 66.4: rights limited, wages, employment, amendment, certificate ----
DATA += [
    R("BIA-66.34-1", "66.34(1)", "66.34", "prohibition", "any person",
      "Once a consumer proposal has been filed, no person may terminate or amend an agreement with the consumer "
      "debtor (including a security agreement), or claim an accelerated payment or forfeiture of the term, by "
      "reason only that (a) the debtor is insolvent or (b) the proposal was filed, until the proposal is "
      "withdrawn, refused by the creditors or the court, annulled or deemed annulled.",
      ["A consumer proposal has been filed", "The only reason is the insolvency or the filing",
       "The proposal has not been withdrawn, refused, annulled or deemed annulled"],
      "no person may terminate or amend any agreement, including a security agreement, with the consumer "
      "debtor",
      defLinks=CD + CP),
    R("BIA-66.34-2", "66.34(2)", "66.34", "definition", "the Act",
      "For a lease, 66.34(1) also bars acting by reason only that (c) the consumer debtor has not paid rent for "
      "a period before the filing of the consumer proposal.",
      ["The agreement is a lease"],
      "the consumer debtor has not paid rent in respect of a period preceding the filing of the consumer "
      "proposal",
      [E("deeming", "66.34(1), read as also covering unpaid pre-filing rent under a lease",
         "subsection (1) shall be read as including the following paragraph", "Read-in for leases.")],
      defLinks=CD + CP),
    R("BIA-66.34-3", "66.34(3)", "66.34", "prohibition", "a public utility",
      "Once a consumer proposal has been filed, no public utility may discontinue service to the consumer "
      "debtor by reason only that (a) it is insolvent, (b) the proposal was filed, or (c) it has not paid for "
      "services or material provided before the filing, until the proposal is withdrawn, refused, annulled or "
      "deemed annulled.",
      ["A consumer proposal has been filed",
       "The only reason is the insolvency, the filing, or non-payment for services or material provided before the filing",
       "The proposal has not been withdrawn, refused, annulled or deemed annulled"],
      "no public utility may discontinue service to that consumer debtor by reason only that",
      defLinks=CD + CP),
    R("BIA-66.34-4", "66.34(4)", "66.34", "saving", "the Act",
      "Subsections 66.34(1) to (3) do not (a) prohibit requiring cash payment for goods, services, use of leased "
      "property or other consideration provided after the filing; or (b) require any further advance of money "
      "or credit.",
      [],
      "as prohibiting a person from requiring payments to be made in cash for goods, services, use of leased "
      "property or other valuable consideration provided after the filing of the consumer proposal",
      [E("exception", "66.34(1)", "Nothing in subsections (1) to (3) shall be construed",
         "Saving: cash payment for post-filing supply may be required; no further advances are required."),
       E("exception", "66.34(2)", "Nothing in subsections (1) to (3) shall be construed", ""),
       E("exception", "66.34(3)", "Nothing in subsections (1) to (3) shall be construed", "")],
      defLinks=CP),
    R("BIA-66.34-5", "66.34(5)", "66.34", "prohibition", "any person",
      "Any provision of an agreement that provides for or permits anything that in substance is contrary to "
      "66.34(1) to (3) is of no force or effect.",
      [],
      "Any provision in an agreement that has the effect of providing for, or permitting, anything that, in "
      "substance, is contrary to subsections (1) to (3) is of no force or effect"),
    R("BIA-66.34-6", "66.34(6)", "66.34", "power", "the court",
      "On application by a party to an agreement or a public utility, the court may declare that s. 66.34 does "
      "not apply, or applies only to the extent declared, if the applicant shows its operation would likely "
      "cause it significant financial hardship.",
      ["The applicant shows the section would likely cause it significant financial hardship"],
      "declare that this section does not apply, or applies only to the extent declared by the court",
      [E("exception", "66.34(1)", "declare that this section does not apply", "Court may lift s. 66.34 on significant financial hardship."),
       E("exception", "66.34(2)", "declare that this section does not apply", ""),
       E("exception", "66.34(3)", "declare that this section does not apply", "")]),
    R("BIA-66.34-7", "66.34(7)", "66.34", "exemption", "a party to an eligible financial contract",
      "Subsection 66.34(1) does not apply to an eligible financial contract.",
      [],
      "Subsection (1) does not apply in respect of an eligible financial contract",
      [E("exception", "66.34(1)", "Subsection (1) does not apply",
         "Carves eligible financial contracts out of 66.34(1).")]),
    R("BIA-66.34-8", "66.34(8)", "66.34", "permission", "a party to an eligible financial contract",
      "Despite s. 69.2, for an eligible financial contract entered into before the filing of a consumer proposal "
      "and terminated on or after it, the following are permitted, but only in accordance with the contract: "
      "(a) netting, setting off or compensation of obligations; and (b) any dealing with financial collateral, "
      "including its sale, foreclosure or (in Quebec) surrender, and setting off or applying its proceeds or "
      "value.",
      ["The contract was entered into before the filing", "It is terminated on or after the filing",
       "The action is in accordance with the contract"],
      "the following actions are permitted in respect of an eligible financial contract",
      [E("notwithstanding", "69.2", "Despite section 69.2",
         "The consumer proposal stay, encoded by block bia-property-exemptions (PR #61).")],
      defLinks=CD + CP),
    R("BIA-66.34-9", "66.34(9)", "66.34", "definition", "the Act",
      "If net termination values under such a contract are owed by the consumer debtor to another party, that "
      "party is deemed, for s. 69.2(1), a creditor with a claim provable in bankruptcy for those values.",
      ["Net termination values are owed by the consumer debtor under the contract"],
      "is deemed, for the purposes of subsection 69.2(1), to be a creditor of the consumer debtor with a claim "
      "provable in bankruptcy",
      [E("deeming", "a party owed net termination values, deemed a creditor with a claim provable in bankruptcy for s. 69.2(1)",
         "is deemed, for the purposes of subsection 69.2(1)", "The stay is encoded by block bia-property-exemptions (PR #61).")],
      defLinks=CD),
    R("BIA-66.35-1", "66.35(1)", "66.35", "prohibition", "an assignee of wages",
      "An assignment of existing or future wages made by a consumer debtor before the consumer proposal was "
      "filed has no effect on wages earned after the filing.",
      ["The assignment was made before the filing", "The wages are earned after the filing"],
      "is of no effect in respect of wages earned after the filing of the consumer proposal",
      defLinks=CD + CP),
    R("BIA-66.35-2", "66.35(2)", "66.35", "power", "the administrator",
      "To ensure compliance with the consumer proposal, the administrator may at any time after filing require "
      "and take from the consumer debtor an assignment of any amount, including future wages, payable to the "
      "debtor, but not, unless the debtor agrees, for more than is due under the proposal.",
      ["After the consumer proposal is filed",
       "The assignment is for no more than is due under the proposal, unless the debtor agrees"],
      "the administrator may, at any time after the consumer proposal is filed, require of, and take from, the "
      "consumer debtor an assignment of any amount payable to the consumer debtor",
      defLinks=CD + CP + AD),
    R("BIA-66.35-3", "66.35(3)", "66.35", "definition", "the Act",
      "An assignment under 66.35(2) has no effect against a person owing the amount until notice of it is "
      "served on that person.",
      ["Notice of the assignment has not been served on the person owing the amount"],
      "is of no effect against a person owing the amount payable until a notice of the assignment is served on "
      "that person"),
    R("BIA-66.35-4", "66.35(4)", "66.35", "applicationGate", "the Act",
      "Section 66.35 ceases to apply when the consumer proposal is refused by the creditors or the court, or is "
      "withdrawn, annulled or deemed annulled.",
      ["The consumer proposal is refused, withdrawn, annulled or deemed annulled"],
      "This section ceases to apply where the consumer proposal is refused by the creditors or by the court",
      [E("exception", "66.35(1)", "This section ceases to apply", ""),
       E("exception", "66.35(2)", "This section ceases to apply", ""),
       E("exception", "66.35(3)", "This section ceases to apply", "")],
      defLinks=CP),
    R("BIA-66.36", "66.36", "66.36", "prohibition", "an employer",
      "No employer may dismiss, suspend, lay off or otherwise discipline a consumer debtor on the sole ground "
      "that a consumer proposal has been filed for that debtor.",
      ["The sole ground is the filing of the consumer proposal"],
      "No employer shall dismiss, suspend, lay off or otherwise discipline a consumer debtor on the sole ground "
      "that a consumer proposal has been filed",
      defLinks=CD + CP),
    R("BIA-66.37", "66.37", "66.37", "definition", "the Act",
      "If the administrator files an amendment to a consumer proposal before its withdrawal, refusal, approval "
      "or deemed approval, or after approval and before full performance, annulment or deemed annulment, "
      "Division II applies to the proposal and the amended proposal with the necessary modifications, and for "
      "that purpose consumer debtor means an individual who is insolvent (the debt limit does not apply).",
      ["The administrator files an amendment within the stated window"],
      "consumer debtor means an individual who is insolvent",
      [E("deeming", "the consumer debtor definition, read for an amendment as an individual who is insolvent",
         "the definition consumer debtor in section 66.11 is to be read as follows",
         "The debt limit in 66.11 does not apply to an amended consumer proposal.")],
      defLinks=CD + CP + AD),
    R("BIA-66.38-1", "66.38(1)", "66.38", "duty", "the administrator",
      "If a consumer proposal is fully performed, the administrator must issue a certificate to that effect to "
      "the consumer debtor and the official receiver, subject to 66.38(2)." + PRESC,
      ["The consumer proposal is fully performed"],
      "If a consumer proposal is fully performed, the administrator shall issue a certificate to that effect",
      defLinks=CD + CP + AD),
    R("BIA-66.38-2", "66.38(2)", "66.38", "exemption", "the administrator",
      "Subsection 66.38(1) does not apply to a consumer debtor who has refused or neglected to receive the "
      "counselling provided under s. 66.13(2)(b).",
      ["The consumer debtor refused or neglected to receive the counselling"],
      "Subsection (1) does not apply in respect of a consumer debtor who has refused or neglected to receive "
      "counselling",
      [E("exception", "66.38(1)", "Subsection (1) does not apply",
         "No performance certificate without counselling.")],
      defLinks=CD),
    R("BIA-66.39", "66.39", "66.39", "definition", "the Act",
      "The form and content of the administrator's accounts, the procedure for preparing and taxing them, and "
      "the procedure for discharging the administrator are as prescribed." + PRESC,
      [],
      "the procedure for the discharge of the administrator shall be as prescribed",
      defLinks=AD),
    R("BIA-66.4-1", "66.4(1)", "66.4", "applicationGate", "the Act",
      "All the Act's provisions, except Division I of Part III, apply as far as applicable, with the necessary "
      "modifications, to consumer proposals.",
      [],
      "All the provisions of this Act, except Division I of this Part, in so far as they are applicable, apply",
      [E("subjectTo", "this Act", "All the provisions of this Act, except Division I of this Part, in so far as they are applicable, apply",
         "Gate: the rest of the Act applies to consumer proposals; target outside the slice."),
       E("exception", "Division I of this Part", "except Division I of this Part",
         "Division I rules do not apply to consumer proposals.")],
      defLinks=CP),
    R("BIA-66.4-2-a", "66.4(2)(a)", "66.4", "prohibition", "the trustee acting as administrator",
      "Where a consumer debtor who is a bankrupt makes a consumer proposal, no further action may be taken on it "
      "until the inspectors, if any, have approved it.",
      ["The consumer debtor is a bankrupt", "There are inspectors"],
      "the consumer proposal must be approved by the inspectors, if any, before any further action is taken "
      "thereon",
      defLinks=CD + CP),
    R("BIA-66.4-2-b", "66.4(2)(b)", "66.4", "duty", "a consumer debtor",
      "A bankrupt consumer debtor must have obtained the assistance of a trustee, who acts as administrator of "
      "the proposal in its preparation and execution.",
      ["The consumer debtor is a bankrupt"],
      "the consumer debtor must have obtained the assistance of a trustee who shall act as administrator of the "
      "proposal",
      defLinks=CD + CP + AD),
    R("BIA-66.4-2-c", "66.4(2)(c)", "66.4", "definition", "the Act",
      "For a consumer proposal by a bankrupt, creditors' claims are determined as at the time the consumer "
      "debtor became bankrupt, not at the filing of the proposal (s. 66.28(1)).",
      ["The consumer debtor is a bankrupt"],
      "the time with respect to which the claims of creditors shall be determined is the time at which the "
      "consumer debtor became bankrupt",
      [E("exception", "66.28(1)", "the time with respect to which the claims of creditors shall be determined is "
         "the time at which the consumer debtor became bankrupt",
         "Displaces the filing time in 66.28(1) for a bankrupt consumer debtor.")],
      defLinks=CD + CP),
    R("BIA-66.4-2-d", "66.4(2)(d)", "66.4", "definition", "the Act",
      "Approval or deemed approval of a bankrupt's consumer proposal annuls the bankruptcy and revests in the "
      "consumer debtor, or another person the court approves, all the trustee's right, title and interest in "
      "the debtor's property, unless the proposal provides otherwise.",
      ["The consumer debtor is a bankrupt", "The consumer proposal is approved or deemed approved",
       "The proposal does not provide otherwise"],
      "the approval or deemed approval by the court of the consumer proposal operates to annul the bankruptcy",
      defLinks=CD + CP),
]


KINDS = {"duty", "prohibition", "permission", "power", "definition",
         "penalty", "exemption", "applicationGate", "saving"}
OKINDS = {"subjectTo", "notwithstanding", "forGreaterCertainty",
          "exception", "deeming"}
VARS = {"securedClaim", "proposedAssessedValue", "valueVoting", "unsecuredClaims",
        "wagePriorityAmount", "postFilingWages", "salespersonDisbursements",
        "employeeDeductions", "normalCost", "specialPayments", "otherUnfundedLiability",
        "definedContributionAmounts", "prppAmounts"}

COMBOS = []
VARS |= {"firstYearRent", "remainderRent", "threeYearsRent", "lessorClaim", "compensationPaid"}
VARS |= {"aggregateDebts", "residenceSecuredDebts", "provenClaimsValue", "paymentAmount",
         "creditorClaim", "dividendsReceived"}

# Edge-existence combination theorems (rule id, target, kind).
COMBOS = [
    ("BIA-50-1", "50(1.1)", "subjectTo"),
    ("BIA-50.4-11", "50.4(8)", "subjectTo"),
    ("BIA-54.1-equity", "54(2)(a)", "notwithstanding"),
    ("BIA-60-1.6", "60(1.5)", "notwithstanding"),
    ("BIA-60-5", "60(1)", "subjectTo"),
    ("BIA-62-2", "62(2.1)", "subjectTo"),
    ("BIA-65.1-7", "65.1(1)", "exception"),
    ("BIA-65.11-10", "65.11(1)", "exception"),
    ("BIA-65.2-2", "65.2(3)", "subjectTo"),
    ("BIA-66.12-1", "66.12(2)", "subjectTo"),
    ("BIA-66.24-4", "66.24(1)", "subjectTo"),
    ("BIA-66.28-2", "66.28(2.1)", "subjectTo"),
    ("BIA-66.34-7", "66.34(1)", "exception"),
    ("BIA-66.38-2", "66.38(1)", "exception"),
    ("BIA-50-12.1", "57(c)", "subjectTo"),
    ("BIA-66.4-2-c", "66.28(1)", "exception"),
    ("BIA-60-5", "60(1.7)", "subjectTo"),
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

/-- s. 50.1(2): the secured voting amount. -/
def securedVote (claim assessed : Amount) : Amount :=
  evalExpr [("securedClaim", claim), ("proposedAssessedValue", assessed)]
    (ruleFormula rule_BIA_50_1_2)

/-- s. 50.1(3): the unsecured voting amount (assessed value below the claim). -/
def unsecuredVote (claim assessed : Amount) : Amount :=
  evalExpr [("securedClaim", claim), ("proposedAssessedValue", assessed)]
    (ruleFormula rule_BIA_50_1_3)

/-- s. 54(2)(d): two thirds of the value present and voting. -/
def acceptThreshold (value : Amount) : Amount :=
  evalExpr [("valueVoting", value)] (ruleFormula rule_BIA_54_2_d)

/-- s. 62(2)(b): the same threshold for a secured class. -/
def bindThreshold (value : Amount) : Amount :=
  evalExpr [("valueVoting", value)] (ruleFormula rule_BIA_62_2)

/-- s. 59(3): reasonable security at fifty cents on the dollar. -/
def securityFloor (unsecured : Amount) : Amount :=
  evalExpr [("unsecuredClaims", unsecured)] (ruleFormula rule_BIA_59_3)

/-- s. 60(1.3)(a): the minimum payment to employees. -/
def employeeMinimum (priority wages disbursements : Amount) : Amount :=
  evalExpr [("wagePriorityAmount", priority), ("postFilingWages", wages),
            ("salespersonDisbursements", disbursements)]
    (ruleFormula rule_BIA_60_1_3)

/-- s. 60(1.5)(a): the unpaid pension amounts. -/
def pensionMinimum (ded normal special other dc prpp : Amount) : Amount :=
  evalExpr [("employeeDeductions", ded), ("normalCost", normal),
            ("specialPayments", special), ("otherUnfundedLiability", other),
            ("definedContributionAmounts", dc), ("prppAmounts", prpp)]
    (ruleFormula rule_BIA_60_1_5)

/-- s. 65.2(4)(b): the lessor's claim on a disclaimed commercial lease. -/
def lessorClaim (firstYear remainder threeYears : Amount) : Amount :=
  evalExpr [("firstYearRent", firstYear), ("remainderRent", remainder),
            ("threeYearsRent", threeYears)]
    (ruleFormula rule_BIA_65_2_4_b)

/-- s. 65.22: the lessor's claim after compensation under the proposal. -/
def reducedLessorClaim (claim paid : Amount) : Amount :=
  evalExpr [("lessorClaim", claim), ("compensationPaid", paid)]
    (ruleFormula rule_BIA_65_22)

/-- s. 66.11: the debts counted against the consumer debtor limit. -/
def consumerDebts (total residence : Amount) : Amount :=
  evalExpr [("aggregateDebts", total), ("residenceSecuredDebts", residence)]
    (ruleFormula rule_BIA_66_11_cd)

/-- s. 66.11: the consumer debtor test on the counted debts. -/
def consumerEligible (total residence : Amount) : Bool :=
  amountLe (consumerDebts total residence) (d 250000)

/-- s. 66.15(2)(b): 25 per cent in value of the proven claims. -/
def meetingThreshold (proven : Amount) : Amount :=
  evalExpr [("provenClaimsValue", proven)] (ruleFormula rule_BIA_66_15_2)

/-- s. 66.31(1)(a): the default that triggers a deemed annulment. -/
def annulmentDefault (payment : Amount) : Amount :=
  evalExpr [("paymentAmount", payment)] (ruleFormula rule_BIA_66_31_1_a)

/-- s. 66.32(2): the revived claim after an annulment. -/
def revivedClaim (claim dividends : Amount) : Amount :=
  evalExpr [("creditorClaim", claim), ("dividendsReceived", dividends)]
    (ruleFormula rule_BIA_66_32_2)
'''

# Worked fact patterns W1-W6 (notes: 02-golden.md), computed by hand
# before drafting, and their edge points.
GOLDEN = [
    ("golden_w1_lessor_claim_under_cap",
     "amountEq (lessorClaim (d 60000) (d 240000) (d 180000)) (d 96000) = true"),
    ("golden_w1_lessor_claim_capped",
     "amountEq (lessorClaim (d 60000) (d 840000) (d 180000)) (d 180000) = true"),
    ("golden_w2_consumer_debts",
     "amountEq (consumerDebts (d 400000) (d 180000)) (d 220000) = true"),
    ("golden_w2_consumer_eligible",
     "consumerEligible (d 400000) (d 180000) = true"),
    ("golden_w2_consumer_eligible_at_limit",
     "consumerEligible (d 430000) (d 180000) = true"),
    ("golden_w2_consumer_ineligible_above_limit",
     "consumerEligible (d 430001) (d 180000) = false"),
    ("golden_w3_secured_vote",
     "amountEq (securedVote (d 100000) (d 70000)) (d 70000) = true"),
    ("golden_w3_unsecured_vote",
     "amountEq (unsecuredVote (d 100000) (d 70000)) (d 30000) = true"),
    ("golden_w3_secured_vote_capped_by_claim",
     "amountEq (securedVote (d 100000) (d 120000)) (d 100000) = true"),
    ("golden_w4_annulment_default",
     "amountEq (annulmentDefault (d 400)) (d 1200) = true"),
    ("golden_w5_accept_threshold",
     "amountEq (acceptThreshold (d 900000)) (d 600000) = true"),
    ("golden_w5_meeting_threshold",
     "amountEq (meetingThreshold (d 80000)) (d 20000) = true"),
    ("golden_w6_security_floor",
     "amountEq (securityFloor (d 200000)) (d 100000) = true"),
    ("golden_employee_minimum",
     "amountEq (employeeMinimum (d 12000) (d 8000) (d 500)) (d 20500) = true"),
    ("golden_pension_minimum",
     "amountEq (pensionMinimum (d 3000) (d 2000) (d 10000) (d 0) (d 500) (d 0)) "
     "(d 15500) = true"),
    ("golden_reduced_lessor_claim",
     "amountEq (reducedLessorClaim (d 96000) (d 40000)) (d 56000) = true"),
    ("golden_revived_claim",
     "amountEq (revivedClaim (d 10000) (d 2500)) (d 7500) = true"),
]

INTERACTIONS = [
    # s. 50.1(2) and (3): the two voting amounts add back to the claim.
    ("combo_secured_and_unsecured_votes_sum_to_claim",
     "amountEq (amountAdd (securedVote (d 100000) (d 70000)) "
     "(unsecuredVote (d 100000) (d 70000))) (d 100000) = true"),
    # s. 54(2)(d) and s. 62(2)(b) use the same two-thirds threshold.
    ("combo_accept_and_bind_thresholds_agree",
     "amountEq (acceptThreshold (d 900000)) (bindThreshold (d 900000)) = true"),
    # s. 65.22 after s. 65.2(4)(b): compensation above the claim leaves nothing.
    ("combo_lessor_fully_compensated",
     "amountEq (reducedLessorClaim (lessorClaim (d 60000) (d 240000) (d 180000)) "
     "(d 100000)) (d 0) = true"),
    # s. 66.31(1)(a) then s. 66.32(2): dividends paid before the annulment
    # come off the revived claim.
    ("combo_annulment_then_revival",
     "amountEq (revivedClaim (d 20000) (amountMul (d 6) (d 400))) (d 17600) = true"),
]


# Consumer-proposal lift (claim #887). Each value is an InsolvencyCond
# over the vocabulary from the surplus-income and discharge slices,
# extended only by new fields and constructors. Prose on these rules
# stays in `conditions`. Every other conditional rule stays prose and
# is remaining debt: Division I proposals (ss. 50 to 66.13) and
# consumer-proposal filing, meeting and approval (ss. 66.11 to 66.3).
# Drafter: Grok Bot cloud coding agent
# Reader: Grok Bot cloud coding agent (same family as the drafter)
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


def neg(name):
    return {"not": fact(name)}


def payments_at_least(n):
    return {"paymentsInDefaultAtLeast": n}


def months_since_default_at_least(n):
    return {"monthsSinceAnyPaymentDefaultAtLeast": n}


def within_days_after_deemed(n):
    return {"withinDaysAfterDeemedAnnulment": n}


# Bool facts this slice names. Counts are constructors, not facts.
FACTS = {
    "consumerDebtorIsBankrupt",
    "consumerProposalMadeByBankrupt",
    "consumerProposalMade",
    "consumerProposalFiled",
    "consumerProposalApproved",
    "consumerProposalDeemedApproved",
    "consumerProposalWithdrawn",
    "consumerProposalRefusedByCreditors",
    "consumerProposalRefusedByCourt",
    "consumerProposalAnnulled",
    "consumerProposalDeemedAnnulled",
    "consumerProposalRevived",
    "consumerProposalFullyPerformed",
    "consumerProposalProvidesOtherwise",
    "amendmentPreviouslyFiled",
    "amendmentWithdrawn",
    "amendmentRefusedByCreditors",
    "amendmentRefusedByCourt",
    "administratorFilesAmendment",
    "paymentsMonthlyOrMoreFrequent",
    "courtPreviouslyOrderedOtherwise",
    "courtOrderedOtherwise",
    "administratorSentRevivalNotice",
    "noticeOfObjectionFiledInPeriod",
    "allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2",
    "byReasonOnlyOfInsolvencyOrFiling",
    "byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial",
    "agreementIsLease",
    "applicantIsPartyToAnAgreement",
    "applicantIsPublicUtility",
    "applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship",
    "contractIsEligibleFinancialContract",
    "eligibleFinancialContractEnteredIntoBeforeFiling",
    "eligibleFinancialContractTerminatedOnOrAfterFiling",
    "actionInAccordanceWithContract",
    "netTerminationValuesOwedByConsumerDebtor",
    "wageAssignmentMadeBeforeFiling",
    "wagesEarnedAfterFiling",
    "assignmentExceedsAmountDueUnderProposal",
    "consumerDebtorAgreesToAssignment",
    "assignmentMadeUnder66_35_2",
    "assignmentNoticeServedOnPersonOwing",
    "disciplineSoleGroundIsConsumerProposalFiling",
    "refusedOrNeglectedCounsellingUnder66_13_2_b",
    "thereAreInspectors",
    "inspectorsHaveApprovedConsumerProposal",
}

COUNT_NODES = {
    "paymentsInDefaultAtLeast",
    "monthsSinceAnyPaymentDefaultAtLeast",
    "withinDaysAfterDeemedAnnulment",
    "daysSinceDeemedAnnulmentAtLeast",
}

# s. 66.31(1) chapeau: the court has not previously ordered otherwise,
# and no amendment has previously been filed. Repeated on each
# paragraph because each rule's tree is evaluated on its own.
GATE_6631_1 = _and(
    neg("courtPreviouslyOrderedOtherwise"),
    neg("amendmentPreviouslyFiled"))

# s. 66.31(1)(a): that chapeau, payments monthly or more frequent,
# and the amount in default is at least three payments.
DEEMED_THREE_PAYMENTS = _and(
    GATE_6631_1,
    fact("paymentsMonthlyOrMoreFrequent"),
    payments_at_least(3))

# s. 66.31(1)(b): that chapeau, payments less frequent than monthly,
# and three months have passed after a default on any payment.
DEEMED_THREE_MONTHS = _and(
    GATE_6631_1,
    neg("paymentsMonthlyOrMoreFrequent"),
    months_since_default_at_least(3))

# s. 66.31(2): an amendment filed before the deemed annulment is
# withdrawn, or refused by the creditors, or refused by the court.
AMENDMENT_WITHDRAWN_OR_REFUSED = _and(
    fact("amendmentPreviouslyFiled"),
    _or(
        fact("amendmentWithdrawn"),
        fact("amendmentRefusedByCreditors"),
        fact("amendmentRefusedByCourt")))

DEEMED_ANNULLED = fact("consumerProposalDeemedAnnulled")
IS_BANKRUPT = fact("consumerDebtorIsBankrupt")
NOT_BANKRUPT = neg("consumerDebtorIsBankrupt")

# s. 66.31(4): the proposal was made by a bankrupt and is deemed annulled.
# "Made by a bankrupt" is not the current-status fact used in s. 66.31(9).
BANKRUPT_DEEMED = _and(
    fact("consumerProposalMadeByBankrupt"),
    DEEMED_ANNULLED)

def days_since_deemed_at_least(n):
    return {"daysSinceDeemedAnnulmentAtLeast": n}


# s. 66.31(6): a deemed annulment of a proposal made by a person other
# than a bankrupt, and the day is within 30 days after that day, or
# within the prescribed number when one is recorded. Sending the notice
# is the permission, not a condition of it.
REVIVAL_NOTICE = _and(
    neg("consumerProposalMadeByBankrupt"),
    DEEMED_ANNULLED,
    within_days_after_deemed(30))

# s. 66.31(7): the 66.31(6) notice was sent, no objection was filed in
# the revival period that subsection refers to, and that period has
# expired. The period is 60 days after the deemed annulment, or the
# prescribed number for revival, which is not the sending-window number.
NO_OBJECTION = _and(
    fact("administratorSentRevivalNotice"),
    neg("noticeOfObjectionFiledInPeriod"),
    days_since_deemed_at_least(60))

# s. 66.31(9): the debtor is not a bankrupt and the proposal was deemed annulled.
REVIVE_BY_COURT = _and(NOT_BANKRUPT, DEEMED_ANNULLED)

ANNULLED_OR_DEEMED = _or(
    fact("consumerProposalAnnulled"),
    fact("consumerProposalDeemedAnnulled"))

# s. 66.32(1): annulled or deemed annulled, the court has not ordered
# otherwise, and the proved and accepted claims are not all paid in
# full or extinguished under s. 178(2). One fact covers a mixed
# resolution, where some claims are paid and the rest are extinguished.
STILL_BARRED = _and(
    ANNULLED_OR_DEEMED,
    neg("courtOrderedOtherwise"),
    neg("allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2"))

# The s. 66.34 "until" clause, shared by subsections (1) and (3).
NOT_ENDED = _and(
    neg("consumerProposalWithdrawn"),
    neg("consumerProposalRefusedByCreditors"),
    neg("consumerProposalRefusedByCourt"),
    neg("consumerProposalAnnulled"),
    neg("consumerProposalDeemedAnnulled"))

# s. 66.34(1): a proposal has been filed, the only reasons are among
# insolvency and the filing (either or both, and no other reason),
# and the proposal has not ended. "By reason only that (a) or (b)"
# scopes "only" over the disjunction.
AGREEMENT_BAR = _and(
    fact("consumerProposalFiled"),
    fact("byReasonOnlyOfInsolvencyOrFiling"),
    NOT_ENDED)

# s. 66.34(3): the same shape, and the only reasons are among
# insolvency, the filing, and non-payment for services rendered or
# material provided before the filing.
UTILITY_BAR = _and(
    fact("consumerProposalFiled"),
    fact("byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial"),
    NOT_ENDED)

# s. 66.34(8): an eligible financial contract entered into before the
# filing, terminated on or after it, and the action follows the contract.
EFC_CONTRACT = _and(
    fact("contractIsEligibleFinancialContract"),
    fact("eligibleFinancialContractEnteredIntoBeforeFiling"),
    fact("eligibleFinancialContractTerminatedOnOrAfterFiling"))

EFC_PERMITTED = _and(EFC_CONTRACT, fact("actionInAccordanceWithContract"))

# s. 66.34(9): net termination values under the subsection (8) contract
# are owed by the consumer debtor. The "in accordance with the contract"
# limb is the permission in subsection (8), not this deeming.
EFC_OWED = _and(
    EFC_CONTRACT,
    fact("netTerminationValuesOwedByConsumerDebtor"))

# s. 66.35(1): a wage assignment made before the filing, as to wages
# earned after the filing.
WAGE_ASSIGNMENT_DEAD = _and(
    fact("consumerProposalFiled"),
    fact("wageAssignmentMadeBeforeFiling"),
    fact("wagesEarnedAfterFiling"))

# s. 66.35(2): after filing, and the assignment is not for more than is
# due under the proposal unless the debtor agrees.
ADMIN_ASSIGNMENT = _and(
    fact("consumerProposalFiled"),
    _or(
        neg("assignmentExceedsAmountDueUnderProposal"),
        fact("consumerDebtorAgreesToAssignment")))

# s. 66.35(4) and the ending events: refused by the creditors or the
# court, withdrawn, annulled, or deemed annulled.
PROPOSAL_ENDED = _or(
    fact("consumerProposalRefusedByCreditors"),
    fact("consumerProposalRefusedByCourt"),
    fact("consumerProposalWithdrawn"),
    fact("consumerProposalAnnulled"),
    fact("consumerProposalDeemedAnnulled"))

# s. 66.37: the administrator files an amendment in either statutory
# window. Before withdrawal, refusal, approval or deemed approval; or
# after approval or deemed approval and before full performance,
# annulment or deemed annulment.
AMENDMENT_WINDOW = _or(
    _and(
        fact("consumerProposalFiled"),
        fact("administratorFilesAmendment"),
        neg("consumerProposalWithdrawn"),
        neg("consumerProposalRefusedByCreditors"),
        neg("consumerProposalRefusedByCourt"),
        neg("consumerProposalApproved"),
        neg("consumerProposalDeemedApproved")),
    _and(
        fact("consumerProposalFiled"),
        fact("administratorFilesAmendment"),
        _or(
            fact("consumerProposalApproved"),
            fact("consumerProposalDeemedApproved")),
        neg("consumerProposalFullyPerformed"),
        neg("consumerProposalAnnulled"),
        neg("consumerProposalDeemedAnnulled")))

# s. 66.4(2) chapeau: a consumer proposal made by a consumer debtor
# who is a bankrupt. Repeated on each paragraph.
CHAPEAU_664 = _and(
    fact("consumerProposalMade"),
    fact("consumerDebtorIsBankrupt"))

# s. 66.4(2)(a): that chapeau, there are inspectors, and they have not
# yet approved, so further action is still barred.
INSPECTORS_FIRST = _and(
    CHAPEAU_664,
    fact("thereAreInspectors"),
    neg("inspectorsHaveApprovedConsumerProposal"))

# s. 66.4(2)(d): that chapeau, the proposal is approved or deemed
# approved, and it does not provide otherwise.
ANNULS_BANKRUPTCY = _and(
    CHAPEAU_664,
    _or(
        fact("consumerProposalApproved"),
        fact("consumerProposalDeemedApproved")),
    neg("consumerProposalProvidesOtherwise"))

CONDS = {
    "BIA-66.31-1-a": DEEMED_THREE_PAYMENTS,
    "BIA-66.31-1-b": DEEMED_THREE_MONTHS,
    "BIA-66.31-2": AMENDMENT_WITHDRAWN_OR_REFUSED,
    "BIA-66.31-3": DEEMED_ANNULLED,
    "BIA-66.31-4": BANKRUPT_DEEMED,
    "BIA-66.31-5": DEEMED_ANNULLED,
    "BIA-66.31-6": REVIVAL_NOTICE,
    "BIA-66.31-7": NO_OBJECTION,
    "BIA-66.31-8": fact("noticeOfObjectionFiledInPeriod"),
    "BIA-66.31-9": REVIVE_BY_COURT,
    "BIA-66.31-10": fact("consumerProposalRevived"),
    "BIA-66.31-11": fact("consumerProposalRevived"),
    "BIA-66.32-1": STILL_BARRED,
    "BIA-66.32-2": ANNULLED_OR_DEEMED,
    "BIA-66.34-1": AGREEMENT_BAR,
    "BIA-66.34-2": fact("agreementIsLease"),
    "BIA-66.34-3": UTILITY_BAR,
    "BIA-66.34-6": _and(
        _or(
            fact("applicantIsPartyToAnAgreement"),
            fact("applicantIsPublicUtility")),
        fact("applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship")),
    "BIA-66.34-8": EFC_PERMITTED,
    "BIA-66.34-9": EFC_OWED,
    "BIA-66.35-1": WAGE_ASSIGNMENT_DEAD,
    "BIA-66.35-2": ADMIN_ASSIGNMENT,
    "BIA-66.35-3": _and(
        fact("assignmentMadeUnder66_35_2"),
        neg("assignmentNoticeServedOnPersonOwing")),
    "BIA-66.35-4": PROPOSAL_ENDED,
    "BIA-66.36": fact("disciplineSoleGroundIsConsumerProposalFiling"),
    "BIA-66.37": AMENDMENT_WINDOW,
    "BIA-66.38-1": fact("consumerProposalFullyPerformed"),
    "BIA-66.38-2": fact("refusedOrNeglectedCounsellingUnder66_13_2_b"),
    "BIA-66.4-2-a": INSPECTORS_FIRST,
    "BIA-66.4-2-b": CHAPEAU_664,
    "BIA-66.4-2-c": CHAPEAU_664,
    "BIA-66.4-2-d": ANNULS_BANKRUPTCY,
}

LIFTED = list(CONDS)

CLAIMED_LIFTED = {
    "BIA-66.31-1-a", "BIA-66.31-1-b", "BIA-66.31-2", "BIA-66.31-3",
    "BIA-66.31-4", "BIA-66.31-5", "BIA-66.31-6", "BIA-66.31-7",
    "BIA-66.31-8", "BIA-66.31-9", "BIA-66.31-10", "BIA-66.31-11",
    "BIA-66.32-1", "BIA-66.32-2", "BIA-66.34-1", "BIA-66.34-2",
    "BIA-66.34-3", "BIA-66.34-6", "BIA-66.34-8", "BIA-66.34-9",
    "BIA-66.35-1", "BIA-66.35-2", "BIA-66.35-3", "BIA-66.35-4",
    "BIA-66.36", "BIA-66.37", "BIA-66.38-1", "BIA-66.38-2",
    "BIA-66.4-2-a", "BIA-66.4-2-b", "BIA-66.4-2-c", "BIA-66.4-2-d",
}


def check_icond(c, rid, failures):
    if not isinstance(c, dict) or len(c) != 1:
        failures.append(f"{rid}: malformed insolvency cond node {c!r}")
        return
    (k, v), = c.items()
    if k == "fact":
        if v not in FACTS:
            failures.append(f"{rid}: undeclared insolvency fact {v!r}")
    elif k in COUNT_NODES:
        if isinstance(v, bool) or not isinstance(v, int) or v <= 0:
            failures.append(f"{rid}: bad count bound {v!r}")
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
    if k in COUNT_NODES:
        return f"InsolvencyCond.{k} {v}"
    if k in ("and", "or"):
        return (f"InsolvencyCond.{k} ({render_icond(v[0])}) "
                f"({render_icond(v[1])})")
    if k == "not":
        return f"InsolvencyCond.not ({render_icond(v)})"
    raise ValueError(f"unknown insolvency cond node {k!r}")


def py_eval(c, kw):
    """The same comparisons as evalInsolvencyCond, for the case list."""
    (k, v), = c.items()
    if k == "fact":
        return bool(kw.get(v, False))
    if k == "not":
        return not py_eval(v, kw)
    if k == "and":
        return py_eval(v[0], kw) and py_eval(v[1], kw)
    if k == "or":
        return py_eval(v[0], kw) or py_eval(v[1], kw)
    if k == "paymentsInDefaultAtLeast":
        return kw.get("paymentsInDefault", 0) >= v
    if k == "monthsSinceAnyPaymentDefaultAtLeast":
        return kw.get("monthsSinceAnyPaymentDefault", 0) >= v
    if k == "withinDaysAfterDeemedAnnulment":
        prescribed = kw.get("prescribedDaysAfterDeemedAnnulment", 0)
        bound = v if prescribed == 0 else prescribed
        days = kw.get("daysSinceDeemedAnnulment", 0)
        return 0 < days <= bound
    if k == "daysSinceDeemedAnnulmentAtLeast":
        prescribed = kw.get("prescribedDaysForAutomaticRevival", 0)
        bound = v if prescribed == 0 else prescribed
        return kw.get("daysSinceDeemedAnnulment", 0) >= bound
    raise ValueError(f"unknown insolvency cond node {k!r}")


COND_EVALUATOR = r'''
/-- Whether a rule's lifted insolvency condition holds of a
    matter; false where the rule carries no lifted condition. -/
def insolvencyCondHolds (r : Rule) (m : InsolvencyMatter) : Bool :=
  match r.insolvencyCond with
  | some c => evalInsolvencyCond m c
  | none => false
'''

# Bool fields added by this slice, in structure order. Earlier
# bools stay false: these conditions do not read them. Day counts
# from the surplus-income slice stay 0. Discharge counts stay 0.
PROPOSAL_BOOLS = [
    "consumerDebtorIsBankrupt",
    "consumerProposalMadeByBankrupt",
    "consumerProposalMade",
    "consumerProposalFiled",
    "consumerProposalApproved",
    "consumerProposalDeemedApproved",
    "consumerProposalWithdrawn",
    "consumerProposalRefusedByCreditors",
    "consumerProposalRefusedByCourt",
    "consumerProposalAnnulled",
    "consumerProposalDeemedAnnulled",
    "consumerProposalRevived",
    "consumerProposalFullyPerformed",
    "consumerProposalProvidesOtherwise",
    "amendmentPreviouslyFiled",
    "amendmentWithdrawn",
    "amendmentRefusedByCreditors",
    "amendmentRefusedByCourt",
    "administratorFilesAmendment",
    "paymentsMonthlyOrMoreFrequent",
    "courtPreviouslyOrderedOtherwise",
    "courtOrderedOtherwise",
    "administratorSentRevivalNotice",
    "noticeOfObjectionFiledInPeriod",
    "allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2",
    "byReasonOnlyOfInsolvencyOrFiling",
    "byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial",
    "agreementIsLease",
    "applicantIsPartyToAnAgreement",
    "applicantIsPublicUtility",
    "applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship",
    "contractIsEligibleFinancialContract",
    "eligibleFinancialContractEnteredIntoBeforeFiling",
    "eligibleFinancialContractTerminatedOnOrAfterFiling",
    "actionInAccordanceWithContract",
    "netTerminationValuesOwedByConsumerDebtor",
    "wageAssignmentMadeBeforeFiling",
    "wagesEarnedAfterFiling",
    "assignmentExceedsAmountDueUnderProposal",
    "consumerDebtorAgreesToAssignment",
    "assignmentMadeUnder66_35_2",
    "assignmentNoticeServedOnPersonOwing",
    "disciplineSoleGroundIsConsumerProposalFiling",
    "refusedOrNeglectedCounsellingUnder66_13_2_b",
    "thereAreInspectors",
    "inspectorsHaveApprovedConsumerProposal",
]

PROPOSAL_NATS = [
    "paymentsInDefault",
    "monthsSinceAnyPaymentDefault",
    "daysSinceDeemedAnnulment",
    "prescribedDaysAfterDeemedAnnulment",
    "prescribedDaysForAutomaticRevival",
]


def M(name, **kw):
    unknown = set(kw) - set(PROPOSAL_BOOLS) - set(PROPOSAL_NATS)
    if unknown:
        raise ValueError(f"{name}: unknown matter fields {sorted(unknown)}")
    return (name, kw)


def render_matter(name, kw):
    def b(field):
        return "true" if kw.get(field) else "false"

    # Fields of InsolvencyMatter with no default. The discharge
    # fields have defaults and these conditions do not read them.
    earlier = [
        "bankruptcyOrderGranted", "assignmentFiled", "assignmentDeemed",
        "earnedOrReceivedBetweenBankruptcyAndDischarge",
        "revenueOfWhateverNature", "wrongfulDismissalDamages",
        "payEquitySettlement", "workersCompensationAmount",
        "giftLegacyInheritanceOrOtherWindfall",
        "trusteeFixedAnotherAmountUnder68_5_1",
        "trusteeAndBankruptNotInAgreement", "sentWithoutDelay",
        "inPrescribedForm", "trusteeInformedCreditorOfFixedAmount",
        "creditorRequestedMediation", "trusteeSentMediationRequest",
        "officialReceiverRequestedApplication",
        "trusteeHasNotImplementedRecommendationUnder68_5",
        "bankruptEntitledToReceiveMoneyFromPerson",
        "orderServedUnder68_13",
        "bankruptIndividualRequiredToPayEstate",
        "oppositionToAutomaticDischargeFiled",
        "onDayWouldHaveBeenAutomaticallyDischarged",
    ]
    head = ", ".join(f"{field} := false" for field in earlier)
    bools = ", ".join(f"{field} := {b(field)}" for field in PROPOSAL_BOOLS)
    nats = ", ".join(
        f"{field} := {kw.get(field, 0)}" for field in PROPOSAL_NATS)
    return (
        f"def {name} : InsolvencyMatter :=\n"
        f"  {{ daysAfterTrusteeInformedCreditor := 0, "
        f"daysAfterThirtyDayPeriodEnds := 0,\n"
        f"    {head},\n"
        f"    {bools},\n"
        f"    {nats} }}")


_PAY3 = dict(paymentsMonthlyOrMoreFrequent=True, paymentsInDefault=3)
_MONTH3 = dict(monthsSinceAnyPaymentDefault=3)
_NOTICE30 = dict(
    consumerProposalDeemedAnnulled=True,
    daysSinceDeemedAnnulment=30)
_EFC = dict(
    contractIsEligibleFinancialContract=True,
    eligibleFinancialContractEnteredIntoBeforeFiling=True,
    eligibleFinancialContractTerminatedOnOrAfterFiling=True)
_OPEN = dict(
    consumerProposalFiled=True,
    byReasonOnlyOfInsolvencyOrFiling=True)
_UTIL = dict(
    consumerProposalFiled=True,
    byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial=True)
_BANKRUPT_MADE = dict(
    consumerProposalMade=True,
    consumerDebtorIsBankrupt=True)

MATTERS = [
    M("m_none"),
    M("m_1a_three", **_PAY3),
    M("m_1a_two", paymentsMonthlyOrMoreFrequent=True, paymentsInDefault=2),
    M("m_1a_four", paymentsMonthlyOrMoreFrequent=True, paymentsInDefault=4),
    M("m_1a_less_often", paymentsInDefault=3),
    M("m_1a_court", courtPreviouslyOrderedOtherwise=True, **_PAY3),
    M("m_1a_amended", amendmentPreviouslyFiled=True, **_PAY3),
    M("m_1b_three", **_MONTH3),
    M("m_1b_two", monthsSinceAnyPaymentDefault=2),
    M("m_1b_four", monthsSinceAnyPaymentDefault=4),
    M("m_1b_monthly", paymentsMonthlyOrMoreFrequent=True, **_MONTH3),
    M("m_1b_court", courtPreviouslyOrderedOtherwise=True, **_MONTH3),
    M("m_1b_amended", amendmentPreviouslyFiled=True, **_MONTH3),
    M("m_2_withdrawn", amendmentPreviouslyFiled=True, amendmentWithdrawn=True),
    M("m_2_creditors", amendmentPreviouslyFiled=True,
      amendmentRefusedByCreditors=True),
    M("m_2_court", amendmentPreviouslyFiled=True,
      amendmentRefusedByCourt=True),
    M("m_2_pending", amendmentPreviouslyFiled=True),
    M("m_2_no_amendment", amendmentWithdrawn=True),
    M("m_deemed", consumerProposalDeemedAnnulled=True),
    M("m_4_yes", consumerProposalMadeByBankrupt=True,
      consumerProposalDeemedAnnulled=True),
    M("m_4_not_bankrupt", consumerProposalDeemedAnnulled=True),
    M("m_4_not_deemed", consumerProposalMadeByBankrupt=True),
    M("m_6_day30", **_NOTICE30),
    M("m_6_day31", consumerProposalDeemedAnnulled=True,
      daysSinceDeemedAnnulment=31),
    M("m_6_day0", consumerProposalDeemedAnnulled=True,
      daysSinceDeemedAnnulment=0),
    M("m_6_day1", consumerProposalDeemedAnnulled=True,
      daysSinceDeemedAnnulment=1),
    M("m_6_made_by_bankrupt", consumerProposalMadeByBankrupt=True,
      **_NOTICE30),
    M("m_6_not_deemed", daysSinceDeemedAnnulment=30),
    M("m_6_prescribed20", consumerProposalDeemedAnnulled=True,
      daysSinceDeemedAnnulment=20,
      prescribedDaysAfterDeemedAnnulment=20),
    M("m_6_prescribed21", consumerProposalDeemedAnnulled=True,
      daysSinceDeemedAnnulment=21,
      prescribedDaysAfterDeemedAnnulment=20),
    M("m_7_day60", administratorSentRevivalNotice=True,
      daysSinceDeemedAnnulment=60),
    M("m_7_day59", administratorSentRevivalNotice=True,
      daysSinceDeemedAnnulment=59),
    M("m_7_objection", administratorSentRevivalNotice=True,
      noticeOfObjectionFiledInPeriod=True, daysSinceDeemedAnnulment=60),
    M("m_7_not_sent", daysSinceDeemedAnnulment=60),
    M("m_7_prescribed45", administratorSentRevivalNotice=True,
      daysSinceDeemedAnnulment=45, prescribedDaysForAutomaticRevival=45),
    M("m_7_prescribed44", administratorSentRevivalNotice=True,
      daysSinceDeemedAnnulment=44, prescribedDaysForAutomaticRevival=45),
    M("m_8_yes", noticeOfObjectionFiledInPeriod=True),
    M("m_9_yes", consumerProposalDeemedAnnulled=True),
    M("m_9_bankrupt", consumerDebtorIsBankrupt=True,
      consumerProposalDeemedAnnulled=True),
    M("m_revived", consumerProposalRevived=True),
    M("m_32_annulled", consumerProposalAnnulled=True),
    M("m_32_deemed", consumerProposalDeemedAnnulled=True),
    M("m_32_court", consumerProposalAnnulled=True, courtOrderedOtherwise=True),
    M("m_32_paid", consumerProposalAnnulled=True,
      allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2=True),
    M("m_34_insolvent", **_OPEN),
    M("m_34_other_reason", consumerProposalFiled=True),
    M("m_34_withdrawn", consumerProposalWithdrawn=True, **_OPEN),
    M("m_34_refused_creditors", consumerProposalRefusedByCreditors=True,
      **_OPEN),
    M("m_34_refused_court", consumerProposalRefusedByCourt=True, **_OPEN),
    M("m_34_annulled", consumerProposalAnnulled=True, **_OPEN),
    M("m_34_deemed", consumerProposalDeemedAnnulled=True, **_OPEN),
    M("m_34_not_filed", byReasonOnlyOfInsolvencyOrFiling=True),
    M("m_lease", agreementIsLease=True),
    M("m_util_yes", **_UTIL),
    M("m_util_ended", consumerProposalDeemedAnnulled=True, **_UTIL),
    M("m_hardship_party", applicantIsPartyToAnAgreement=True,
      applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship=True),
    M("m_hardship_utility", applicantIsPublicUtility=True,
      applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship=True),
    M("m_hardship_no_standing",
      applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship=True),
    M("m_hardship_no_harm", applicantIsPartyToAnAgreement=True),
    M("m_efc_yes", actionInAccordanceWithContract=True, **_EFC),
    M("m_efc_not_efc", actionInAccordanceWithContract=True,
      eligibleFinancialContractEnteredIntoBeforeFiling=True,
      eligibleFinancialContractTerminatedOnOrAfterFiling=True),
    M("m_efc_not_before", actionInAccordanceWithContract=True,
      contractIsEligibleFinancialContract=True,
      eligibleFinancialContractTerminatedOnOrAfterFiling=True),
    M("m_efc_not_terminated", actionInAccordanceWithContract=True,
      contractIsEligibleFinancialContract=True,
      eligibleFinancialContractEnteredIntoBeforeFiling=True),
    M("m_efc_not_accordance", **_EFC),
    M("m_efc_owed", netTerminationValuesOwedByConsumerDebtor=True, **_EFC),
    M("m_efc_not_owed", **_EFC),
    M("m_efc_owed_open", netTerminationValuesOwedByConsumerDebtor=True,
      contractIsEligibleFinancialContract=True,
      eligibleFinancialContractEnteredIntoBeforeFiling=True),
    M("m_wage_yes", consumerProposalFiled=True,
      wageAssignmentMadeBeforeFiling=True, wagesEarnedAfterFiling=True),
    M("m_wage_not_before", consumerProposalFiled=True,
      wagesEarnedAfterFiling=True),
    M("m_wage_not_after", consumerProposalFiled=True,
      wageAssignmentMadeBeforeFiling=True),
    M("m_wage_not_filed", wageAssignmentMadeBeforeFiling=True,
      wagesEarnedAfterFiling=True),
    M("m_asg_within", consumerProposalFiled=True),
    M("m_asg_agreed", consumerProposalFiled=True,
      assignmentExceedsAmountDueUnderProposal=True,
      consumerDebtorAgreesToAssignment=True),
    M("m_asg_over", consumerProposalFiled=True,
      assignmentExceedsAmountDueUnderProposal=True),
    M("m_asg_not_filed", consumerDebtorAgreesToAssignment=True),
    M("m_asg2_unserved", assignmentMadeUnder66_35_2=True),
    M("m_notice_served", assignmentMadeUnder66_35_2=True,
      assignmentNoticeServedOnPersonOwing=True),
    M("m_ended_creditors", consumerProposalRefusedByCreditors=True),
    M("m_ended_court", consumerProposalRefusedByCourt=True),
    M("m_ended_withdrawn", consumerProposalWithdrawn=True),
    M("m_ended_annulled", consumerProposalAnnulled=True),
    M("m_ended_deemed", consumerProposalDeemedAnnulled=True),
    M("m_sole", disciplineSoleGroundIsConsumerProposalFiling=True),
    M("m_37_before", consumerProposalFiled=True,
      administratorFilesAmendment=True),
    M("m_37_after_approved", consumerProposalFiled=True,
      administratorFilesAmendment=True, consumerProposalApproved=True),
    M("m_37_after_deemed", consumerProposalFiled=True,
      administratorFilesAmendment=True,
      consumerProposalDeemedApproved=True),
    M("m_37_not_filed_amendment", consumerProposalFiled=True),
    M("m_37_refused", consumerProposalFiled=True,
      administratorFilesAmendment=True,
      consumerProposalRefusedByCreditors=True),
    M("m_37_performed", consumerProposalFiled=True,
      administratorFilesAmendment=True, consumerProposalApproved=True,
      consumerProposalFullyPerformed=True),
    M("m_37_annulled_after", consumerProposalFiled=True,
      administratorFilesAmendment=True, consumerProposalApproved=True,
      consumerProposalAnnulled=True),
    M("m_performed", consumerProposalFullyPerformed=True),
    M("m_counsel", refusedOrNeglectedCounsellingUnder66_13_2_b=True),
    M("m_4a_yes", thereAreInspectors=True, **_BANKRUPT_MADE),
    M("m_4a_approved", thereAreInspectors=True,
      inspectorsHaveApprovedConsumerProposal=True, **_BANKRUPT_MADE),
    M("m_4a_no_inspectors", **_BANKRUPT_MADE),
    M("m_4a_not_bankrupt", consumerProposalMade=True, thereAreInspectors=True),
    M("m_4a_not_made", consumerDebtorIsBankrupt=True, thereAreInspectors=True),
    M("m_4bc_yes", **_BANKRUPT_MADE),
    M("m_4bc_not_bankrupt", consumerProposalMade=True),
    M("m_4bc_not_made", consumerDebtorIsBankrupt=True),
    M("m_4d_approved", consumerProposalApproved=True, **_BANKRUPT_MADE),
    M("m_4d_deemed", consumerProposalDeemedApproved=True, **_BANKRUPT_MADE),
    M("m_4d_otherwise", consumerProposalApproved=True,
      consumerProposalProvidesOtherwise=True, **_BANKRUPT_MADE),
    M("m_4d_not_approved", **_BANKRUPT_MADE),
    M("m_4d_not_bankrupt", consumerProposalMade=True,
      consumerProposalApproved=True),
    M("m_leaf_pay2", paymentsInDefault=2),
    M("m_leaf_pay3", paymentsInDefault=3),
    M("m_leaf_pay4", paymentsInDefault=4),
    M("m_leaf_mo2", monthsSinceAnyPaymentDefault=2),
    M("m_leaf_mo3", monthsSinceAnyPaymentDefault=3),
    M("m_leaf_mo4", monthsSinceAnyPaymentDefault=4),
    M("m_leaf_d0", daysSinceDeemedAnnulment=0),
    M("m_leaf_d1", daysSinceDeemedAnnulment=1),
    M("m_leaf_d30", daysSinceDeemedAnnulment=30),
    M("m_leaf_d31", daysSinceDeemedAnnulment=31),
    M("m_leaf_d59", daysSinceDeemedAnnulment=59),
    M("m_leaf_d60", daysSinceDeemedAnnulment=60),
    M("m_leaf_r44", daysSinceDeemedAnnulment=44,
      prescribedDaysForAutomaticRevival=45),
    M("m_leaf_r45", daysSinceDeemedAnnulment=45,
      prescribedDaysForAutomaticRevival=45),
    M("m_leaf_p20", daysSinceDeemedAnnulment=20,
      prescribedDaysAfterDeemedAnnulment=20),
    M("m_leaf_p21", daysSinceDeemedAnnulment=21,
      prescribedDaysAfterDeemedAnnulment=20),
    M("m_leaf_p30", daysSinceDeemedAnnulment=30,
      prescribedDaysAfterDeemedAnnulment=20),
]

COND_CASES = [
    ("cond_1a_three", "m_1a_three", "BIA-66.31-1-a", True),
    ("cond_1a_two", "m_1a_two", "BIA-66.31-1-a", False),
    ("cond_1a_four", "m_1a_four", "BIA-66.31-1-a", True),
    ("cond_1a_less_often", "m_1a_less_often", "BIA-66.31-1-a", False),
    ("cond_1a_court", "m_1a_court", "BIA-66.31-1-a", False),
    ("cond_1a_amended", "m_1a_amended", "BIA-66.31-1-a", False),
    ("cond_1a_none", "m_none", "BIA-66.31-1-a", False),
    ("cond_1b_three", "m_1b_three", "BIA-66.31-1-b", True),
    ("cond_1b_two", "m_1b_two", "BIA-66.31-1-b", False),
    ("cond_1b_four", "m_1b_four", "BIA-66.31-1-b", True),
    ("cond_1b_monthly", "m_1b_monthly", "BIA-66.31-1-b", False),
    ("cond_1b_court", "m_1b_court", "BIA-66.31-1-b", False),
    ("cond_1b_amended", "m_1b_amended", "BIA-66.31-1-b", False),
    ("cond_1b_none", "m_none", "BIA-66.31-1-b", False),
    ("cond_2_withdrawn", "m_2_withdrawn", "BIA-66.31-2", True),
    ("cond_2_creditors", "m_2_creditors", "BIA-66.31-2", True),
    ("cond_2_court", "m_2_court", "BIA-66.31-2", True),
    ("cond_2_pending", "m_2_pending", "BIA-66.31-2", False),
    ("cond_2_no_amendment", "m_2_no_amendment", "BIA-66.31-2", False),
    ("cond_3_yes", "m_deemed", "BIA-66.31-3", True),
    ("cond_3_no", "m_none", "BIA-66.31-3", False),
    ("cond_4_yes", "m_4_yes", "BIA-66.31-4", True),
    ("cond_4_not_bankrupt", "m_4_not_bankrupt", "BIA-66.31-4", False),
    ("cond_4_not_deemed", "m_4_not_deemed", "BIA-66.31-4", False),
    ("cond_5_yes", "m_deemed", "BIA-66.31-5", True),
    ("cond_5_no", "m_none", "BIA-66.31-5", False),
    ("cond_6_day30", "m_6_day30", "BIA-66.31-6", True),
    ("cond_6_day31", "m_6_day31", "BIA-66.31-6", False),
    ("cond_6_day0", "m_6_day0", "BIA-66.31-6", False),
    ("cond_6_day1", "m_6_day1", "BIA-66.31-6", True),
    ("cond_6_made_by_bankrupt", "m_6_made_by_bankrupt", "BIA-66.31-6", False),
    ("cond_6_not_deemed", "m_6_not_deemed", "BIA-66.31-6", False),
    ("cond_6_prescribed20", "m_6_prescribed20", "BIA-66.31-6", True),
    ("cond_6_prescribed21", "m_6_prescribed21", "BIA-66.31-6", False),
    ("cond_7_day60", "m_7_day60", "BIA-66.31-7", True),
    ("cond_7_day59", "m_7_day59", "BIA-66.31-7", False),
    ("cond_7_objection", "m_7_objection", "BIA-66.31-7", False),
    ("cond_7_not_sent", "m_7_not_sent", "BIA-66.31-7", False),
    ("cond_7_prescribed45", "m_7_prescribed45", "BIA-66.31-7", True),
    ("cond_7_prescribed44", "m_7_prescribed44", "BIA-66.31-7", False),
    ("cond_8_yes", "m_8_yes", "BIA-66.31-8", True),
    ("cond_8_no", "m_none", "BIA-66.31-8", False),
    ("cond_9_yes", "m_9_yes", "BIA-66.31-9", True),
    ("cond_9_bankrupt", "m_9_bankrupt", "BIA-66.31-9", False),
    ("cond_9_not_deemed", "m_none", "BIA-66.31-9", False),
    ("cond_10_yes", "m_revived", "BIA-66.31-10", True),
    ("cond_10_no", "m_none", "BIA-66.31-10", False),
    ("cond_11_yes", "m_revived", "BIA-66.31-11", True),
    ("cond_11_no", "m_none", "BIA-66.31-11", False),
    ("cond_32_annulled", "m_32_annulled", "BIA-66.32-1", True),
    ("cond_32_deemed", "m_32_deemed", "BIA-66.32-1", True),
    ("cond_32_court", "m_32_court", "BIA-66.32-1", False),
    ("cond_32_paid", "m_32_paid", "BIA-66.32-1", False),
    ("cond_32_neither", "m_none", "BIA-66.32-1", False),
    ("cond_322_annulled", "m_32_annulled", "BIA-66.32-2", True),
    ("cond_322_deemed", "m_32_deemed", "BIA-66.32-2", True),
    ("cond_322_neither", "m_none", "BIA-66.32-2", False),
    ("cond_341_only_those_reasons", "m_34_insolvent", "BIA-66.34-1", True),
    ("cond_341_other_reason", "m_34_other_reason", "BIA-66.34-1", False),
    ("cond_341_withdrawn", "m_34_withdrawn", "BIA-66.34-1", False),
    ("cond_341_refused_creditors", "m_34_refused_creditors", "BIA-66.34-1", False),
    ("cond_341_refused_court", "m_34_refused_court", "BIA-66.34-1", False),
    ("cond_341_annulled", "m_34_annulled", "BIA-66.34-1", False),
    ("cond_341_deemed", "m_34_deemed", "BIA-66.34-1", False),
    ("cond_341_not_filed", "m_34_not_filed", "BIA-66.34-1", False),
    ("cond_342_yes", "m_lease", "BIA-66.34-2", True),
    ("cond_342_no", "m_none", "BIA-66.34-2", False),
    ("cond_343_yes", "m_util_yes", "BIA-66.34-3", True),
    ("cond_343_ended", "m_util_ended", "BIA-66.34-3", False),
    ("cond_343_no_reason", "m_34_other_reason", "BIA-66.34-3", False),
    ("cond_346_party", "m_hardship_party", "BIA-66.34-6", True),
    ("cond_346_utility", "m_hardship_utility", "BIA-66.34-6", True),
    ("cond_346_no_standing", "m_hardship_no_standing", "BIA-66.34-6", False),
    ("cond_346_no_harm", "m_hardship_no_harm", "BIA-66.34-6", False),
    ("cond_348_yes", "m_efc_yes", "BIA-66.34-8", True),
    ("cond_348_not_efc", "m_efc_not_efc", "BIA-66.34-8", False),
    ("cond_348_not_before", "m_efc_not_before", "BIA-66.34-8", False),
    ("cond_348_not_terminated", "m_efc_not_terminated", "BIA-66.34-8", False),
    ("cond_348_not_accordance", "m_efc_not_accordance", "BIA-66.34-8", False),
    ("cond_349_yes", "m_efc_owed", "BIA-66.34-9", True),
    ("cond_349_not_owed", "m_efc_not_owed", "BIA-66.34-9", False),
    ("cond_349_not_terminated", "m_efc_owed_open", "BIA-66.34-9", False),
    ("cond_351_yes", "m_wage_yes", "BIA-66.35-1", True),
    ("cond_351_not_before", "m_wage_not_before", "BIA-66.35-1", False),
    ("cond_351_not_after", "m_wage_not_after", "BIA-66.35-1", False),
    ("cond_351_not_filed", "m_wage_not_filed", "BIA-66.35-1", False),
    ("cond_352_within", "m_asg_within", "BIA-66.35-2", True),
    ("cond_352_agreed", "m_asg_agreed", "BIA-66.35-2", True),
    ("cond_352_over", "m_asg_over", "BIA-66.35-2", False),
    ("cond_352_not_filed", "m_asg_not_filed", "BIA-66.35-2", False),
    ("cond_353_not_served", "m_asg2_unserved", "BIA-66.35-3", True),
    ("cond_353_served", "m_notice_served", "BIA-66.35-3", False),
    ("cond_353_no_assignment", "m_none", "BIA-66.35-3", False),
    ("cond_354_creditors", "m_ended_creditors", "BIA-66.35-4", True),
    ("cond_354_court", "m_ended_court", "BIA-66.35-4", True),
    ("cond_354_withdrawn", "m_ended_withdrawn", "BIA-66.35-4", True),
    ("cond_354_annulled", "m_ended_annulled", "BIA-66.35-4", True),
    ("cond_354_deemed", "m_ended_deemed", "BIA-66.35-4", True),
    ("cond_354_none", "m_none", "BIA-66.35-4", False),
    ("cond_36_yes", "m_sole", "BIA-66.36", True),
    ("cond_36_no", "m_none", "BIA-66.36", False),
    ("cond_37_before", "m_37_before", "BIA-66.37", True),
    ("cond_37_after_approved", "m_37_after_approved", "BIA-66.37", True),
    ("cond_37_after_deemed", "m_37_after_deemed", "BIA-66.37", True),
    ("cond_37_no_amendment", "m_37_not_filed_amendment", "BIA-66.37", False),
    ("cond_37_refused", "m_37_refused", "BIA-66.37", False),
    ("cond_37_performed", "m_37_performed", "BIA-66.37", False),
    ("cond_37_annulled_after", "m_37_annulled_after", "BIA-66.37", False),
    ("cond_381_yes", "m_performed", "BIA-66.38-1", True),
    ("cond_381_no", "m_none", "BIA-66.38-1", False),
    ("cond_382_yes", "m_counsel", "BIA-66.38-2", True),
    ("cond_382_no", "m_none", "BIA-66.38-2", False),
    ("cond_42a_yes", "m_4a_yes", "BIA-66.4-2-a", True),
    ("cond_42a_approved", "m_4a_approved", "BIA-66.4-2-a", False),
    ("cond_42a_no_inspectors", "m_4a_no_inspectors", "BIA-66.4-2-a", False),
    ("cond_42a_not_bankrupt", "m_4a_not_bankrupt", "BIA-66.4-2-a", False),
    ("cond_42a_not_made", "m_4a_not_made", "BIA-66.4-2-a", False),
    ("cond_42b_yes", "m_4bc_yes", "BIA-66.4-2-b", True),
    ("cond_42b_not_bankrupt", "m_4bc_not_bankrupt", "BIA-66.4-2-b", False),
    ("cond_42b_not_made", "m_4bc_not_made", "BIA-66.4-2-b", False),
    ("cond_42c_yes", "m_4bc_yes", "BIA-66.4-2-c", True),
    ("cond_42c_not_bankrupt", "m_4bc_not_bankrupt", "BIA-66.4-2-c", False),
    ("cond_42c_not_made", "m_4bc_not_made", "BIA-66.4-2-c", False),
    ("cond_42d_approved", "m_4d_approved", "BIA-66.4-2-d", True),
    ("cond_42d_deemed", "m_4d_deemed", "BIA-66.4-2-d", True),
    ("cond_42d_otherwise", "m_4d_otherwise", "BIA-66.4-2-d", False),
    ("cond_42d_not_approved", "m_4d_not_approved", "BIA-66.4-2-d", False),
    ("cond_42d_not_bankrupt", "m_4d_not_bankrupt", "BIA-66.4-2-d", False),
]

LEAF_CASES = [
    ("cond_leaf_pay2", "m_leaf_pay2", "paymentsInDefaultAtLeast", 3, False),
    ("cond_leaf_pay3", "m_leaf_pay3", "paymentsInDefaultAtLeast", 3, True),
    ("cond_leaf_pay4", "m_leaf_pay4", "paymentsInDefaultAtLeast", 3, True),
    ("cond_leaf_mo2", "m_leaf_mo2", "monthsSinceAnyPaymentDefaultAtLeast", 3, False),
    ("cond_leaf_mo3", "m_leaf_mo3", "monthsSinceAnyPaymentDefaultAtLeast", 3, True),
    ("cond_leaf_mo4", "m_leaf_mo4", "monthsSinceAnyPaymentDefaultAtLeast", 3, True),
    ("cond_leaf_d0", "m_leaf_d0", "withinDaysAfterDeemedAnnulment", 30, False),
    ("cond_leaf_d1", "m_leaf_d1", "withinDaysAfterDeemedAnnulment", 30, True),
    ("cond_leaf_d30", "m_leaf_d30", "withinDaysAfterDeemedAnnulment", 30, True),
    ("cond_leaf_d31", "m_leaf_d31", "withinDaysAfterDeemedAnnulment", 30, False),
    ("cond_leaf_d59", "m_leaf_d59", "daysSinceDeemedAnnulmentAtLeast", 60, False),
    ("cond_leaf_d60", "m_leaf_d60", "daysSinceDeemedAnnulmentAtLeast", 60, True),
    ("cond_leaf_r44", "m_leaf_r44", "daysSinceDeemedAnnulmentAtLeast", 60, False),
    ("cond_leaf_r45", "m_leaf_r45", "daysSinceDeemedAnnulmentAtLeast", 60, True),
    ("cond_leaf_p20", "m_leaf_p20", "withinDaysAfterDeemedAnnulment", 30, True),
    ("cond_leaf_p21", "m_leaf_p21", "withinDaysAfterDeemedAnnulment", 30, False),
    ("cond_leaf_p30_replaced", "m_leaf_p30", "withinDaysAfterDeemedAnnulment", 30, False),
]


def debt_rule_ids(rules):
    """Conditional rules this lift does not type. Computed from the
    block so a new conditional rule cannot sit unaccounted."""
    return [r["id"] for r in rules
            if r["conditions"] and r["id"] not in CLAIMED_LIFTED]


def check_lift(rules, failures):
    """The slice lifts exactly the 32 claimed rules, each decided
    both ways, with the three-payment, three-month and 30-day
    boundaries. Every other conditional rule is remaining debt."""
    ids = {r["id"] for r in rules}
    by_id = {r["id"]: r for r in rules}
    if set(CONDS) != set(LIFTED) or set(LIFTED) != CLAIMED_LIFTED:
        failures.append("lifted set is not the claim's 32 rules")
    if len(CLAIMED_LIFTED) != 32:
        failures.append("claim list is not 32 rules")
    unknown = [rid for rid in CONDS if rid not in ids]
    if unknown:
        failures.append(f"lifted ids not in the block: {unknown}")
    prose_entries = sum(len(by_id[rid]["conditions"]) for rid in LIFTED
                        if rid in by_id)
    if prose_entries != 56:
        failures.append(
            f"lifted rules carry {prose_entries} prose entries, not 56")
    for rid in LIFTED:
        if not by_id[rid]["conditions"]:
            failures.append(f"{rid}: lifted rule has no prose conditions")
        check_icond(CONDS[rid], rid, failures)
    debt = debt_rule_ids(rules)
    if len(debt) != 182 or len(set(debt)) != 182:
        failures.append(f"remaining debt is {len(debt)} rules, not 182")
    overlap = set(debt) & set(LIFTED)
    if overlap:
        failures.append(f"debt overlaps the lift: {sorted(overlap)}")
    conditional = [r["id"] for r in rules if r["conditions"]]
    unaccounted = [rid for rid in conditional
                   if rid not in CLAIMED_LIFTED and rid not in set(debt)]
    if unaccounted:
        failures.append(f"conditional rules unaccounted: {unaccounted}")
    if len(conditional) != 214:
        failures.append(f"conditional rules are {len(conditional)}, not 214")
    matters = {name: kw for name, kw in MATTERS}
    if len(matters) != len(MATTERS):
        failures.append("duplicate matter names")
    seen = {}
    case_names = []
    for name, matter, rid, expected in COND_CASES:
        case_names.append(name)
        if rid not in CONDS:
            failures.append(f"{name}: rule {rid} is not lifted")
            continue
        if matter not in matters:
            failures.append(f"{name}: unknown matter {matter}")
            continue
        got = py_eval(CONDS[rid], matters[matter])
        if got != bool(expected):
            failures.append(
                f"{name}: python eval is {got}, case says {expected}")
        seen.setdefault(rid, set()).add(bool(expected))
    for rid in LIFTED:
        if seen.get(rid) != {True, False}:
            failures.append(f"{rid}: not decided both ways")
    if len(case_names) != len(set(case_names)):
        failures.append("duplicate condition theorem names")
    # The three boundaries the statute's numbers turn on.
    expect_case = {name: (matter, rid, expected)
                   for name, matter, rid, expected in COND_CASES}
    for name, matter, field, value, expected in [
            ("cond_1a_three", "m_1a_three", "paymentsInDefault", 3, True),
            ("cond_1a_two", "m_1a_two", "paymentsInDefault", 2, False),
            ("cond_1b_three", "m_1b_three",
             "monthsSinceAnyPaymentDefault", 3, True),
            ("cond_1b_two", "m_1b_two",
             "monthsSinceAnyPaymentDefault", 2, False),
            ("cond_6_day30", "m_6_day30", "daysSinceDeemedAnnulment", 30, True),
            ("cond_6_day31", "m_6_day31", "daysSinceDeemedAnnulment", 31, False),
            ("cond_6_day0", "m_6_day0", "daysSinceDeemedAnnulment", 0, False),
            ("cond_6_prescribed20", "m_6_prescribed20",
             "prescribedDaysAfterDeemedAnnulment", 20, True),
            ("cond_6_prescribed21", "m_6_prescribed21",
             "daysSinceDeemedAnnulment", 21, False),
            ]:
        got_matter, _, got_expected = expect_case[name]
        if got_matter != matter or bool(got_expected) != expected:
            failures.append(f"{name}: boundary case drifted")
        if matters[matter].get(field, 0) != value:
            failures.append(f"{name}: {field} is not {value}")
    leaf_names = []
    for name, matter, ctor, n, expected in LEAF_CASES:
        leaf_names.append(name)
        if matter not in matters:
            failures.append(f"{name}: unknown matter {matter}")
            continue
        got = py_eval({ctor: n}, matters[matter])
        if got != bool(expected):
            failures.append(f"{name}: leaf python eval is {got}, not {expected}")
    if len(leaf_names) != len(set(leaf_names)):
        failures.append("duplicate leaf theorem names")
    # 2 against 3 payments, 2 against 3 months, day 30 against day 31.
    for name, matter, ctor, n, expected, field, count in [
            ("cond_leaf_pay2", "m_leaf_pay2",
             "paymentsInDefaultAtLeast", 3, False, "paymentsInDefault", 2),
            ("cond_leaf_pay3", "m_leaf_pay3",
             "paymentsInDefaultAtLeast", 3, True, "paymentsInDefault", 3),
            ("cond_leaf_mo2", "m_leaf_mo2",
             "monthsSinceAnyPaymentDefaultAtLeast", 3, False,
             "monthsSinceAnyPaymentDefault", 2),
            ("cond_leaf_mo3", "m_leaf_mo3",
             "monthsSinceAnyPaymentDefaultAtLeast", 3, True,
             "monthsSinceAnyPaymentDefault", 3),
            ("cond_leaf_d30", "m_leaf_d30",
             "withinDaysAfterDeemedAnnulment", 30, True,
             "daysSinceDeemedAnnulment", 30),
            ("cond_leaf_d31", "m_leaf_d31",
             "withinDaysAfterDeemedAnnulment", 30, False,
             "daysSinceDeemedAnnulment", 31),
            ("cond_leaf_d0", "m_leaf_d0",
             "withinDaysAfterDeemedAnnulment", 30, False,
             "daysSinceDeemedAnnulment", 0),
            ]:
        if matters[matter].get(field, 0) != count:
            failures.append(f"{name}: {field} is not the boundary {count}")

def render(rules, labels, definition_ids, path):
    lines = []
    lines.append("-- Generated by tools/rules_bia-proposals.py from its "
                 "encoded rule data. Do not edit by hand.")
    lines.append("-- Bankruptcy and Insolvency Act (B-3): rules block "
                 "bia-proposals")
    lines.append("-- (Part III, ss. 50 to 66.4).")
    lines.append("-- Lift slice (claim #887): the 32 rules from ss. 66.31 to")
    lines.append("-- 66.4 listed in CONDS also carry an InsolvencyCond.")
    lines.append("-- The other 182 conditional rules stay prose only,")
    lines.append("-- recorded as marked debt: Division I proposals and the")
    lines.append("-- consumer-proposal filing, meeting and approval rules.")
    lines.append("import CaLaw.Rules")
    lines.append("")
    lines.append("set_option maxRecDepth 8192")
    lines.append("set_option maxHeartbeats 0")
    lines.append("")
    lines.append("namespace CaLaw.Rules.BiaProposals")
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
    if EVALUATOR:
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
        lines.append(
            f"theorem {name} : insolvencyCondHolds {rname} {matter} = "
            f"{'true' if expected else 'false'} := by decide")
    for name, matter, ctor, n, expected in LEAF_CASES:
        lines.append(
            f"theorem {name} : evalInsolvencyCond {matter} "
            f"(InsolvencyCond.{ctor} {n}) = "
            f"{'true' if expected else 'false'} := by decide")
    lines.append("")
    lines.append("end CaLaw.Rules.BiaProposals")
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
    lean_names = ["rule_" + i.replace("-", "_").replace(".", "_") for i in ids]
    if len(lean_names) != len(set(lean_names)):
        dup = sorted({n for n in lean_names if lean_names.count(n) > 1})
        failures.append(f"generated Lean names collide: {dup}")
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
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) \
                    or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    check_lift(rules, failures)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, SLICE)
    with open(JSON_OUT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
    print(f"{CHAPTER} bia-proposals: {len(rules)} rules, "
          f"{sum(len(r['overrides']) for r in rules)} override edges, "
          f"{sum(len(r['defLinks']) for r in rules)} definition links, "
          f"{len(LIFTED)} lifted conditions "
          f"({len(COND_CASES)} cond cases, {len(LEAF_CASES)} boundary cases), "
          f"rendered BiaProposals.lean")
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    print("all quote, override-words, section, defLink and formula "
          "checks pass")


if __name__ == "__main__":
    main()
