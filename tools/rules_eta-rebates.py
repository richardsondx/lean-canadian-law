#!/usr/bin/env python3
"""Private partial draft for eta-rebates, claim 69, stmt-7bbf5bb4."""
import html
import json
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "E-15"
BLOCK = "eta-rebates"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "EtaRebates.lean")
NAMESPACE = "CaLaw.Rules.EtaRebates"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

VARS = {"acquisitionTax","improvementTax","otherEntitlements","taxShare","unitValue","floorShare","hypotheticalEntitlement","extraEntitlement","landTaxBase","siteValue","samePersonTransitionRebates","entitledBefore","entitledAfter","additionApplies","totalTaxCharged","recoverablePortion","overlapBase","completionValue","shareAtSeven","shareAtSix","weightedFederalBase","weightedProvincialBase","possessionValue","buildingPrice","federalRate","federalBase","provincialRate","provincialBase","prescribedAmount","ordinaryEntitlement", "paidOrApplied", "entitlement", "taxPaid", "totalConsideration", "otherQualifyingTax", "foodTax", "amountCredited",
        "taxFraction", "deductibleAmount", "reimbursements", "annualRebate", "hypotheticalPartnershipCredit"}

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


assignment = [
    "The recipient assigns the s. 252(2) right to the supplier on the prescribed form with the prescribed information.",
    "The recipient would be entitled if it paid the tax on the supply and met s. 252.2.",
    "The supplier pays or credits the tax amount to the recipient.",
]
exhibitor = [
    "The non-resident is not registered under Subdivision D of Division V.",
    "It receives a lease, licence or similar supply of real property exclusively as a convention site to promote its business or property or services it supplies.",
    "The person applies within one year after the day the convention ends.",
]
housing = [
    "A builder makes a taxable sale of a single unit residential complex or residential condominium unit to the individual.",
    "When assuming liability under the purchase agreement the buyer intends the property as the primary residence of the buyer or a relation.",
    "Total consideration for the sale and other taxable supplies of interests to the buyer is below $450,000.",
    "All Division II tax on the sale and other supplies of interests to the buyer has been paid. The rebate measure counts only s. 165(1) tax.",
    "Ownership passes after substantial completion of construction or substantial renovation.",
    "Between substantial completion and contractual possession there was no residential or lodging occupancy, except that a condo may have been occupied throughout as a residence by a then-purchaser or their relation.",
    "The first residential occupant after substantial completion is the buyer or their relation for a single unit, or a then-purchaser or their relation for a condo. Alternatively, the buyer transfers ownership by an exempt sale before any residential or lodging occupancy.",
]
base_rebate = lesser(lit(6300), rate("36/100", var("taxPaid")))
housing_edge = edge("subjectTo", "254(3)", "subject to subsection (3)")
DATA = [
    rule("ETA-252-1", "252(1)", "252", "duty", "the Minister",
         "Pay the non-resident recipient a rebate equal to the tax it paid on the supply.",
         conditions=["The recipient acquires tangible personal property for use primarily outside Canada and is not its consumer.",
                     "Exclude excisable goods and gasoline, diesel or other motive fuel. Fuel qualifies for the fuel exception only when transported in a vehicle designed for bulk fuel transport and intended for use otherwise than in the vehicle in or with which it is transported.",
                     "The recipient exports the property within sixty days after delivery."],
         overrides=[edge("subjectTo", "252.2", "subject to section 252.2")],
         quote="the person exports the property within sixty days after it is delivered to the person", formula=var("taxPaid")),
    rule("ETA-252-2", "252(2)", "252", "duty", "the Minister",
         "Rebate the acquisition tax paid by the non-resident producer.",
         conditions=["The non-resident is neither a registrant nor a consumer of the property or service.",
                     "The property or service, excluding storage or shipping services, is acquired exclusively to consume or use in producing an original copyright-protected literary, musical, artistic, motion picture or other work and its copies, if any.",
                     "The person produces the work and all copies for export by that person."],
         overrides=[edge("subjectTo","252(3)","subject to subsection (3) and section 252.2"),
                    edge("subjectTo","252.2","subject to subsection (3) and section 252.2")],
         quote="pay a rebate to the non-resident person equal to the tax paid by the non-resident person", formula=var("taxPaid")),
    rule("ETA-252-3-A", "252(3)(a)", "252", "permission", "the supplier",
         "Deduct the amount paid or credited under s. 234(2).", conditions=assignment,
         quote="the supplier may claim a deduction under subsection 234(2)",formula=var("taxPaid")),
    rule("ETA-252-3-B", "252(3)(b)", "252", "prohibition", "the recipient",
         "The assignment and supplier payment or credit bar the recipient from a rebate, refund or remission of tax on this supply.",conditions=assignment,
         overrides=[edge("exception","252(2)","the recipient is not entitled to any rebate, refund or remission of tax")],
         quote="the recipient is not entitled to any rebate, refund or remission of tax"),
    rule("ETA-252.2-GATE","252.2","252.2","prohibition","the Minister",
         "Withhold the s. 252 rebate unless all applicable filing, residence and consideration requirements are satisfied.",
         conditions=["Apply within one year after export for s. 252(1), or within one year after the tax became payable for s. 252(2).",
                     "The applicant is non-resident when applying.",
                     "For s. 252(1) a receipt must substantiate at least $50 in consideration for otherwise eligible taxable supplies excluding zero-rated supplies.",
                     "Consideration for taxable supplies excluding zero-rated supplies in the application totals at least $200."],
         quote="A rebate shall not be paid under section 252 to a person unless"),
    rule("ETA-252.3-SITE","252.3(a)","252.3","duty","the Minister",
         "Rebate the exhibitor's tax paid on the site supply.",conditions=exhibitor,formula=var("taxPaid"),
         quote="a rebate equal to the tax paid by the person in respect of that supply"),
    rule("ETA-252.3-SUPPLIES","252.3(b)","252.3","duty","the Minister",
         "Rebate the exhibitor's tax paid on related convention supplies it receives for that convention.",conditions=exhibitor,formula=var("taxPaid"),
         quote="a rebate equal to the tax paid by the person in respect of a supply to the person of related convention supplies"),
    rule("ETA-253-3","253(3)","253","prohibition","the Minister",
         "Withhold the calendar-year rebate under (1) unless the individual files the prescribed application and information with the Minister together with the individual's Part I Income Tax Act return within four years after year-end or by a later day the Minister allows.",
         quote="within four years after the end of the year or on or before such later day as the Minister may allow"),
    rule("ETA-253-4","253(4)","253","prohibition","the individual",
         "The individual may make only one application under this section per calendar year.",
         quote="An individual shall not make more than one application under this section for a calendar year."),
    rule("ETA-253-6","253(6)","253","power","the Minister",
         "Reassess or additionally assess the rebate amount at any time on the person's application.",
         conditions=["The Minister previously assessed the person's rebate payable under (1)."],
         overrides=[edge("notwithstanding","298(2)","Despite subsection 298(2)")],quote="the Minister may at any time reassess or make an additional assessment"),
    rule("ETA-254-2-H","254(2)(h)","254","duty","the Minister",
         "Pay the lesser of $6,300 and 36% of total federal tax paid when total consideration does not exceed $350,000.",
         conditions=housing,overrides=[housing_edge],formula=base_rebate,
         quote="the lesser of $6,300 and 36% of the total tax paid by the particular individual"),
    rule("ETA-254-2-I","254(2)(i)","254","duty","the Minister",
         "Above $350,000 and below $450,000 multiply the capped federal tax rebate by the remaining fraction of the $100,000 band.",
         conditions=housing,overrides=[housing_edge],
         formula=mul(base_rebate,rate("1/100000",sub(lit(450000),var("totalConsideration")))),
         quote="where the total consideration is more than $350,000 but less than $450,000"),
    rule("ETA-254-3","254(3)","254","prohibition","the Minister",
         "Withhold a rebate under this section on the complex or unit unless the individual applies within two years after ownership transfers to the individual.",
         quote="within two years after the day ownership of the complex or unit is transferred to the individual"),
    rule("ETA-259-2","259(2)","259","definition","the Act",
         "For this section the person qualifies at a time in its fiscal year if it is then a non-profit organization and its government-funding percentage for the year is at least 40%.",
         quote="the percentage of government funding of the person for the year is at least 40%"),
    rule("ETA-263.2","263.2","263.2","definition","the Act",
         "For sections 252, 260 and 261.1 attribute service tax to the corresponding beverage, used empty container or compacted material supply.",
         conditions=["The person receives a beverage in a filled and sealed returnable container or receives a used empty returnable container or the material from its compaction.",
                     "Paragraph 226(2)(b) or (4)(b) deems the supplier to have made a taxable service supply to the recipient in respect of the container."],
         overrides=[edge("deeming","tax treated as paid on the underlying supply","is deemed to have been paid")],
         quote="tax paid in respect of the supply of the service is deemed to have been paid"),
    rule("ETA-263.3-1","263.3(1)","263.3","definition","the Act",
         "For this section either filing with the Minister or submitting to a builder constitutes making an application by an individual.",
         quote="an individual makes an application if they file an application with the Minister or submit an application to a builder"),
]
# Section 252.4. Fractions are applied to tax on the statutory allocation.
convention_tax = add(var("otherQualifyingTax"), rate("1/2", var("foodTax")))
sponsor = [
    "The sponsor pays tax on a foreign convention supply by its registrant organizer; or on facility or related convention supplies from another registrant for the statutory convention use; or on property imported or brought into a participating province or a s. 217 imported taxable supply acquired for consumption, use or supply as related convention supplies.",
    "The sponsor applies within one year after the day the convention ends.",
]
organizer_credit = [
    "The registrant organizer pays or credits its foreign convention sponsor against the (1) rebate on the organizer's supply.",
    "The sponsor would qualify if it had paid the tax and applied under (1).",
]
supplier_credit = [
    "The recipient is the unregistered organizer or the sponsor of a foreign convention.",
    "The taxable supply is the facility or related convention supplies from its non-organizer operator, or short-term or camping accommodation from a registrant other than the organizer acquired exclusively for onward supply in connection with the convention.",
    "The operator or accommodation supplier pays or credits an amount against the (1) or (3) rebate on the relevant supply for which the recipient would qualify upon paying the tax and applying.",
]
installation = [
    "A non-resident supplier not registered under Division V Subdivision D supplies tangible personal property installed to a person registered under that subdivision.",
    "The supplier or another such unregistered non-resident receives a taxable supply in Canada of installing the property in Canadian real property so the registered person can use it.",
]
application_to_supplier = [
    "The non-resident submits the rebate application to the supplier of the supply.",
    "It would qualify under (1) if it paid the tax and applied under that subsection.",
]
improper_credit = [
    "A registrant pays or credits a rebate amount under 252 or 252.4.",
    "Either the recipient would not qualify even upon paying the tax and meeting 252.2 (or timely filing for 252.4(1)), or the credit exceeds the rebate it would receive under that hypothesis.",
]
DATA += [
    rule("ETA-252.4-CAMP","252.4(0.1)","252.4","definition","the Act",
         "Camping accommodation is a recreational trailer park or campground site leased, licensed or similarly supplied for individual residence or lodging with continuous occupancy under one month. Include utilities, waste disposal or rights to use them supplied with and accessed at a site outlet or hookup.",
         conditions=["Exclude campsites within s. 123(1) short-term accommodation and those in the non-taxable portion of a tour package under s. 163(3)."],
         quote="the period throughout which the individual is given continuous occupancy of the campsite is less than one month"),
    rule("ETA-252.4-TOUR","252.4(0.1)","252.4","definition","the Act",
         "Use the s. 163(3) meaning of tour package, excluding packages including a convention facility or related convention supplies.",
         quote="but does not include a tour package that includes a convention facility or related convention supplies"),
    rule("ETA-252.4-1-D","252.4(1)(d)","252.4","duty","the Minister",
         "For the organizer's supply rebate all tax on consideration reasonably allocated to the facility or non-food, non-catering related supplies, plus half the tax allocated to related food, beverages or catering.",
         conditions=sponsor,formula=convention_tax,overrides=[edge("subjectTo","252.4(2)","subject to subsection (2)")],
         quote="in the case of a supply made by the organizer, the total of"),
    rule("ETA-252.4-1-E","252.4(1)(e)","252.4","duty","the Minister",
         "In the other cases rebate half the sponsor's tax on food, beverages or catering and all tax on other qualifying supplies, importations or property brought into a participating province.",
         conditions=sponsor,formula=convention_tax,overrides=[edge("subjectTo","252.4(2)","subject to subsection (2)")],
         quote="if the property or service is food or beverages or is supplied under a contract for catering"),
    rule("ETA-252.4-2","252.4(2)","252.4","permission","the registrant organizer",
         "Claim a s. 234(2) deduction for the amount paid or credited.",conditions=organizer_credit,formula=var("amountCredited"),
         quote="the registrant may claim a deduction under subsection 234(2)"),
    rule("ETA-252.4-2-BAR","252.4(2)","252.4","prohibition","the sponsor",
         "A sponsor receiving the organizer payment or credit cannot recover the related tax by rebate, refund or remission.",conditions=organizer_credit,
         overrides=[edge("exception","252.4(1)","the sponsor is not entitled to any rebate, refund or remission")],
         quote="the sponsor is not entitled to any rebate, refund or remission"),
    rule("ETA-252.4-3","252.4(3)","252.4","duty","the Minister",
         "Rebate all tax reasonably allocable to the facility or non-food, non-catering related supplies and half that allocable to related food, beverages or catering, by consideration or property value as applicable.",
         conditions=["The foreign convention organizer is not registered under Subdivision D of Division V.",
                     "It pays tax on a supply of the facility or a supply, importation or bringing into a participating province of related convention supplies and applies within a year after the convention ends."],
         quote="pay a rebate to the organizer equal to the total of",formula=convention_tax),
    rule("ETA-252.4-4","252.4(4)","252.4","permission","the facility operator or accommodation supplier",
         "Deduct the amount paid or credited under s. 234(2).",conditions=supplier_credit,formula=var("amountCredited"),
         def_links=["ETA-252.4-CAMP"],quote="may claim a deduction under subsection 234(2) in respect of the amount paid or credited"),
    rule("ETA-252.4-4-BAR","252.4(4)","252.4","prohibition","the recipient",
         "The recipient cannot obtain a rebate, refund or remission of the tax covered by the payment or credit.",conditions=supplier_credit,
         overrides=[edge("exception","252.4(1)","the person is not entitled to any rebate, refund or remission"),
                    edge("exception","252.4(3)","the person is not entitled to any rebate, refund or remission")],
         quote="the person is not entitled to any rebate, refund or remission"),
    rule("ETA-252.4-5","252.4(5)","252.4","duty","the registrant",
         "File prescribed information about the payment or credit with the Minister in prescribed form and manner by the Division V return deadline for the period of deduction.",
         conditions=["The registrant pays or credits a rebate under (2) or (4) and claims a s. 234(2) deduction for it in net tax for a reporting period."],
         quote="the registrant shall file with the Minister prescribed information"),
    rule("ETA-252.41-1-A","252.41(1)(a)","252.41","duty","the Minister",
         "Rebate the non-resident recipient's tax paid on the installation service upon application within one year after completion.",conditions=installation,formula=var("taxPaid"),
         quote="filed within one year after the completion of the service"),
    rule("ETA-252.41-1-B","252.41(1)(b)","252.41","definition","the Act",
         "Treat the registered customer as receiving from the property supplier a separate, non-incidental taxable installation service for the reasonably installation-attributable share of the total consideration paid or payable.",conditions=installation,
         overrides=[edge("deeming","separate taxable installation service","the particular person is deemed")],quote="separate from and not incidental to the supply of the property"),
    rule("ETA-252.41-2-PAY","252.41(2)","252.41","permission","the supplier",
         "Pay or credit the rebate amount to the non-resident applicant.",conditions=application_to_supplier,
         quote="the supplier may pay to, or credit in favour of, the non-resident person the amount of the rebate"),
    rule("ETA-252.41-2-FILE","252.41(2)","252.41","duty","the supplier",
         "On paying or crediting the rebate, transmit the application to the Minister with the Division V return for the period of payment or credit.",conditions=application_to_supplier,
         quote="the supplier shall transmit the application to the Minister"),
    rule("ETA-252.41-2-INT","252.41(2)","252.41","prohibition","the Minister",
         "When the supplier pays or credits under (2), interest under 297(4) is not payable on that rebate.",conditions=application_to_supplier,
         overrides=[edge("exception","297(4)","interest under subsection 297(4) is not payable")],quote="interest under subsection 297(4) is not payable"),
    rule("ETA-252.41-3","252.41(3)","252.41","duty","the supplier and recipient",
         "They owe the Receiver General under s. 264 jointly and severally, or solidarily, the whole credit when ineligible or the excess when overpaid.",
         conditions=["The supplier pays or credits under (2) and knows or ought to know of the ineligibility or excess."],
         quote="jointly and severally, or solidarily, liable to pay to the Receiver General"),
    rule("ETA-252.5-C","252.5(c)","252.5","duty","the registrant and recipient",
         "Both owe the Receiver General under 264 jointly and severally, or solidarily, the full payment for ineligibility or the excess for overpayment, treated as a Division VI rebate paid then to both.",
         conditions=improper_credit+["At that time the registrant knew or ought to have known of the ineligibility or excess."],
         overrides=[edge("deeming","payment to registrant and recipient at that time","as if it had been paid at the particular time as a rebate under this Division")],
         quote="the registrant and the person are jointly and severally, or solidarily, liable"),
    rule("ETA-252.5-D","252.5(d)","252.5","duty","the recipient",
         "In other cases the recipient owes the Receiver General under 264 the full payment for ineligibility or the excess for overpayment, treated as a Division VI rebate paid then to the recipient.",
         conditions=improper_credit+["The registrant did not know and ought not to have known of the ineligibility or excess at payment."],
         overrides=[edge("deeming","payment to recipient at that time","as if it had been paid at the particular time to the person")],
         quote="in any other case, the person is liable to pay to the Receiver General"),
]

# Variable-denominator tax fractions remain explicit prose inputs under rule-shape.md.
tax_fraction = (
    "Use r/(100% + r). For tax exclusively under 165(1), 212 or 218, r is the 165(1) rate. "
    "For tax outside all three, r is the percentage determined in prescribed manner. "
    "For mixed tax, r is the sum of those rates. Division by a variable remains in prose."
)
DATA += [
    rule("ETA-253-1","253(1)","253","duty","the Minister",
         "Pay the annual rebate on the property or service equal to the applicable tax fraction times deductible B less reimbursements C, with the subtraction inside the product.",
         conditions=["The individual acquires, imports or brings into a participating province the property or service, or would be regarded as doing so but for 272.1(1). The individual is a member of a registrant partnership or an employee of a registrant other than a listed financial institution.",
                     "A partner did not acquire or import on the partnership's account. The individual paid the applicable tax. For a musical instrument the individual cannot claim an input tax credit.",
                     tax_fraction,
                     "B is the Income Tax Act deduction for the year from office, employment or partnership income: capital cost allowance for the instrument, vehicle or aircraft; acquisition and importation cost for other imported property capped at s. 215 value plus tax on that value; or the amount for leasing or licensing the instrument, vehicle or aircraft, the service, or the Canadian supply of other property.",
                     "Exclude an amount for which the individual received an allowance, unless the payer certifies in prescribed form with prescribed information that, when paying it, the payer did not regard it as reasonable under ITA 6(1)(b)(v), (vi), (vii) or (vii.1), applying hypothetical employee status for a member of the paying partnership.",
                     "C includes all reimbursements of the deducted amount received or receivable from the employer or partnership. No statutory zero floor is stated."],
         overrides=[edge("subjectTo","253(2)","subject to subsections (2) and (3)"),
                    edge("subjectTo","253(3)","subject to subsections (2) and (3)"),
                    edge("exception","272.1(1)","but for subsection 272.1(1)")],
         formula=mul(var("taxFraction"),sub(var("deductibleAmount"),var("reimbursements"))),
         quote="pay a rebate in respect of the property or service to the individual for each calendar year"),
    rule("ETA-253-2","253(2)","253","applicationGate","the Minister",
         "Limit a partner's annual rebate to the hypothetical partnership input tax credit for its last reporting period of its last fiscal year ending in the calendar year. Apply the relevant counterfactual below.",
         conditions=["For the member's capital musical instrument assume a lease exclusively for partnership activities with the same commercial-use proportion as the member's partnership use that calendar year, and period tax equal to the tax fraction times the member's deductible instrument capital cost allowance from partnership income for that calendar year.",
                     "For the member's capital motor vehicle or aircraft assume period acquisition in s. 202(4) circumstances, fiscal-year commercial use at the member's partnership commercial-use proportion in the calendar year, and partnership fiscal-year capital cost allowance equal to the member's deductible allowance from partnership income for that calendar year.",
                     "Otherwise assume acquisition exclusively for partnership activities at that same commercial-use proportion and period tax equal to the tax fraction times the deductible amount from partnership income. For imports cap the deductible acquisition and importation amount at s. 215 value plus tax on it; otherwise use the deductible acquisition amount.",tax_fraction],
         formula=lesser(var("annualRebate"),var("hypotheticalPartnershipCredit")),
         quote="shall not exceed the amount that would be an input tax credit of the partnership"),
    rule("ETA-253-5-A","253(5)(a)","253","applicationGate","the Act",
         "On an individual's application calculate interest on the rebate or its overpayment under adapted ITA 160.1(1) and 164(3), (3.1) and (4), treating it as a Part I tax refund or overpayment of such refund. Disapply ETA 280(1) for this calculation.",
         overrides=[edge("deeming","Part I refund or overpayment of refund","as if the rebate or the overpayment were a refund"),
                    edge("exception","280(1)","subsection 280(1) does not apply to the rebate")],
         quote="for the purposes of calculating interest on the rebate or any overpayment of the rebate"),
    rule("ETA-253-5-B","253(5)(b)","253","applicationGate","the Act",
         "On the individual's application apply adapted ITA ss. 165–167 and Part I Division J to objections and appeals from the rebate assessment as if it assessed Part I tax. ETA ss. 301–311 do not apply.",
         overrides=[edge("deeming","assessment of Part I income tax","as if it were an assessment of tax payable"),
                    edge("exception","301 to 311","sections 301 to 311 do not apply to the assessment")],
         quote="to objections to and appeals from an assessment of the amount of the rebate"),
    rule("ETA-253-7","253(7)","253","applicationGate","the Act",
         "When the Minister pays or applies a rebate amount following a reassessment or additional assessment under (6), calculate interest under adapted ITA 164(3.2) as for an overpayment determined on a 152(4.2) assessment.",
         overrides=[edge("deeming","overpayment determined on an ITA 152(4.2) assessment","as if it were an overpayment determined as a result of an assessment")],
         quote="subsection 164(3.2) of the Income Tax Act applies"),
]

DATA += [
    rule("ETA-254-REL","254(1)","254","definition","the Act",
         "For section 254 a relation is another individual related to the particular individual or their former spouse or common-law partner.",
         quote="another individual who is related to the particular individual or who is a former spouse or common-law partner"),
    rule("ETA-254-SINGLE","254(1)","254","definition","the Act",
         "Section 254 includes multiple unit complexes with at most two residential units. Also include any other multiple unit complex within 123(1) residential complex paragraph (c) containing at least one unit for supply as a hotel, motel, inn, boarding house, lodging house or similar room that would be excluded if the complex fell outside (c).",
         quote="a multiple unit residential complex that does not contain more than two residential units"),
    rule("ETA-259-NPO","259(1)","259","definition","the Act",
         "For this section extend non-profit organization to a prescribed government organization.",
         quote="includes a prescribed government organization"),
    rule("ETA-259-FUNDING","259(1)","259","definition","the Act",
         "For this section determine the person's government-funding percentage for its fiscal year in the prescribed manner. The calculation under SOR/91-37 s. 3 is external to this slice.",
         quote="percentage determined in prescribed manner"),
    rule("ETA-123-CONSUMER","123(1)","123","definition","the Act",
         "An individual is a consumer when acquiring or importing for personal consumption, use or enjoyment by that individual or another individual at the acquirer's expense. Exclude acquisition or import for consumption, use or supply in commercial activities or other activities involving exempt supplies.",
         quote="personal consumption, use or enjoyment of any other individual at the particular individual’s expense"),
    rule("ETA-123-EXCISABLE","123(1)","123","definition","the Act",
         "Use Excise Act s. 4 for beer or malt liquor and Excise Act, 2001 s. 2 for spirits, wine, tobacco products, cannabis products and vaping products. Those external definitions remain gaps.",
         quote="spirits, wine, tobacco products, cannabis products and vaping products"),
]
first_buyer_rebates = ["254(2.1)", "254.1(2.1)", "255(2.1)", "256(2.1)"]
first_buyer_time = (
    "Use the time in 254(2.1)(e)(iii), 254.1(2.1)(e)(iii), "
    "255(2.1)(e)(iii) or 256(2.1)(c)(iv), as applicable."
)
DATA += [
    rule("ETA-263.3-2", "263.3(2)", "263.3", "prohibition", "the Minister",
         "Withhold the individual's claimed first-time buyer rebate if the applicant or their spouse or common-law partner at the specified time applied for another listed rebate and the person who applied is entitled to that other rebate.",
         conditions=["The other application was after March 19, 2025 and before the specified time.", first_buyer_time],
         overrides=[edge("exception", target, "shall not be paid if") for target in first_buyer_rebates],
         def_links=["ETA-263.3-1"], quote="is entitled to the other rebate"),
    rule("ETA-263.3-3", "263.3(3)", "263.3", "definition", "the Act",
         "For subsection (2), treat the other group member as filing at the specified time and as entitled to the rebate.",
         conditions=["After March 19, 2025 an individual applies for and is entitled to a rebate under one of " + ", ".join(first_buyer_rebates) + ".",
                     "The rebate is payable to a group and the other member is the applicant's spouse or common-law partner at the specified time.", first_buyer_time],
         overrides=[edge("deeming", "application by other member at statutory time", "to file at the particular time an application for the rebate"),
                    edge("deeming", "other member entitled to rebate", "and to be entitled to the rebate")],
         def_links=["ETA-263.3-1"], quote="the other individual is deemed, for the purposes of subsection (2)"),
]

group_supply = [
    "Two or more individuals receive a supply of a residential complex or a share of the capital stock of a cooperative housing corporation, or two or more individuals construct or substantially renovate a residential complex or engage another person to do so.",
]
group_links = ["ETA-123-INDIVIDUAL", "ETA-123-RES-COMPLEX"]
DATA += [
    rule("ETA-262-1", "262(1)", "262", "duty", "the rebate applicant",
         "File the Division VI application with the Minister in the prescribed manner, using the prescribed form and information.",
         overrides=[edge("exception", "253", "other than section 253")],
         def_links=["ETA-123-PRESCRIBED", "ETA-123-MINISTER"],
         quote="shall be filed with the Minister in prescribed manner"),
    rule("ETA-262-2", "262(2)", "262", "prohibition", "the applicant",
         "Under Division VI only one rebate application may be made for a given matter.",
         quote="Only one application may be made under this Division for a rebate with respect to any matter."),
    rule("ETA-262-3-A", "262(3)(a)", "262", "definition", "the Act",
         "Throughout sections 254 to 256, read the particular individual as all the individuals together, subject to the three specific reading rules.",
         conditions=group_supply, def_links=group_links,
         overrides=[edge("subjectTo", target, "subject to paragraphs (b) to (c.1)") for target in ["262(3)(b)", "262(3)(c)", "262(3)(c.1)"]],
         quote="all of those individuals as a group"),
    rule("ETA-262-3-B", "262(3)(b)", "262", "definition", "the Act",
         "For the primary residence references in 254(2)(b), 254.1(2)(b), 255(2)(c), 256(2)(a) and 256(2.2)(b), use the primary residence of any group member or a relation of any member.",
         conditions=group_supply, def_links=group_links, quote="the primary place of residence of any of those individuals"),
    rule("ETA-262-3-C", "262(3)(c)", "262", "definition", "the Act",
         "Read the named individual or relation as any group member or a relation of any member in 254(2)(g)(i)(A), 254.1(2)(g)(i), 255(2)(f)(i), 256(2)(d)(i) and 256(2.2)(c). The French text also expressly lists 254(2)(f)(ii) and 254(2)(g)(i)(B); the English list omits those two references.",
         conditions=group_supply, def_links=group_links, quote="any of those individuals or a relation of any of those individuals"),
    rule("ETA-262-3-C1", "262(3)(c.1)", "262", "definition", "the Act",
         "Use any group member for the particular individual in 254(2.1)(e), 254.1(2.1)(e), 255(2.1)(e), 256(2.1)(c), in element B of 254(2.1)(f), 254.1(2.1)(f) and 255(2.1)(f), and in element C of 256(2.1).",
         conditions=group_supply, def_links=group_links, quote="to the particular individual are to be read as references to any of those individuals"),
    rule("ETA-262-3-D", "262(3)(d)", "262", "prohibition", "the group members",
         "Only one member may apply for the ordinary rebate under 254(2), 254.1(2), 255(2) or 256(2) on the complex or share.",
         conditions=group_supply, def_links=group_links, quote="only one of those individuals may apply for the rebate under subsection 254(2)"),
    rule("ETA-262-3-E", "262(3)(e)", "262", "applicationGate", "the group members",
         "Only one member may apply for the first-time buyer rebate on the complex or share under 254(2.1), 254.1(2.1), 255(2.1) or 256(2.1). That applicant must personally meet the corresponding paragraph (e) criteria or, for 256(2.1), paragraph (c).",
         conditions=group_supply, def_links=group_links, quote="the individual that applies for that rebate must meet the criteria"),
]

agreement_scope = "Apply this date rule for the other two date rules in 263.4(3)–(5) and the agreement-date requirements in 254(2.1)(b), 254.1(2.1)(b) and 255(2.1)(b)."
DATA += [
    rule("ETA-263.4-1", "263.4(1)", "263.4", "definition", "the Act",
         "For this section an agreement of sale covers a builder's sale of the complex or a building or part containing a residential unit in the complex. It also covers a sale by a cooperative housing corporation owning the complex of a share that entitles its holder to possession of a unit in the complex.",
         quote="the holder of which is entitled to possession of a residential unit located in the residential complex",
         def_links=["ETA-123-SALE","ETA-123-RES-UNIT","ETA-123-RES-COMPLEX"]),
    rule("ETA-263.4-2-A", "263.4(2)(a)", "263.4", "definition", "the Act",
         "For this section a group and an individual deal at non-arm's length when the individual belongs to the group or deals at non-arm's length with at least one member.",
         quote="the particular individual is a member of the group",def_links=["ETA-123-INDIVIDUAL"]),
    rule("ETA-263.4-2-B", "263.4(2)(b)", "263.4", "definition", "the Act",
         "For this section two groups deal at non-arm's length when they share a member or at least one member of one deals at non-arm's length with at least one member of the other.",
         quote="one or more individuals are members of both groups",def_links=["ETA-123-INDIVIDUAL"]),
    rule("ETA-263.4-3", "263.4(3)", "263.4", "definition", "the Act",
         "Treat an agreement of sale made before March 20, 2025 as made before that date if variation, alteration or assignment would otherwise cause it to be considered made after March 19, 2025.",
         conditions=[agreement_scope],def_links=["ETA-263.4-1"],
         overrides=[edge("deeming","agreement made before March 20, 2025","the agreement of sale is deemed to have been entered into before March 20, 2025")],
         quote="the agreement of sale is later varied, altered or assigned"),
]
for subsection, original, replacement, parties in [
    ("4", "an individual", "the original individual, another individual or a group dealing at non-arm's length with the original individual (the relationship test applies to either replacement)", ["ETA-263.4-2-A"]),
    ("5", "a group of individuals", "the original group, an individual or another group dealing at non-arm's length with the original group (the relationship test applies to either replacement)", ["ETA-263.4-2-A","ETA-263.4-2-B"]),
]:
    DATA.append(rule(
        "ETA-263.4-" + subsection, "263.4(" + subsection + ")", "263.4", "definition", "the Act",
        "Deem the replacement agreement of sale to have been made before March 20, 2025.",
        conditions=[agreement_scope,
                    "Before March 20, 2025 a builder or cooperative housing corporation and " + original + " entered an agreement of sale on a residential complex.",
                    "After March 19, 2025 the original parties directly or indirectly terminate the first agreement and " + replacement + " enters another for the same or a different complex.",
                    "The seller under the replacement is the original seller, a builder or cooperative housing corporation dealing at non-arm's length with it, or, when the original seller is a builder, another builder of the original complex.",
                    "From the perspective of the replacement buyer the arrangement cannot reasonably be considered primarily for genuine purposes other than obtaining a rebate under 254(2.1), 254.1(2.1) or 255(2.1)."],
        def_links=["ETA-263.4-1"] + parties,
        overrides=[edge("deeming","replacement agreement made before March 20, 2025","the other agreement of sale is deemed to have been entered into before March 20, 2025")],
        quote="the other agreement of sale is deemed to have been entered into before March 20, 2025"))

DATA += [
    rule("ETA-263", "263", "263", "prohibition", "the paying authority",
         "Withhold payment or relief to the extent reasonably attributable to any of the four duplication grounds.",
         conditions=["Applies to rebates under 215.1(1) or (2), 216(6), or 252 through 261.31, and Customs Act 69, 73, 74 or 76 refunds or abatements available through 215.1(3) or 216(7).",
                     "Any one suffices: prior rebate, refund or remission to that person under a federal Act; input tax credit claimed or claimable; rebate, refund or remission obtained or obtainable under another ETA section or other federal Act; or the person received a 232(3) credit note or issued a 232(3) debit note for an adjustment, refund or credit including the amount."],
         quote="to the extent that it can reasonably be regarded that",def_links=["ETA-123-PERSON","ETA-123-AMOUNT"]),
    rule("ETA-263.01-1","263.01(1)","263.01","prohibition","the paying authority",
         "Restrict rebates under the Act and Customs Act relief under 69, 73, 74 or 76 through 215.1(3) or 216(7) to exclude the portion reasonably attributable to the specified provincial tax.",
         conditions=["The 165(2) or 212.1 tax became payable while the person was a selected listed financial institution, or it paid at that time before the tax became payable.",
                     "The institution acquired or imported the property or service for consumption, use or supply in its business or adventure or concern in the nature of trade."],
         overrides=[edge("exception", target,"other than sections 252.4 and 252.41") for target in ["252.4","252.41"]],
         quote="at a time when the person was a selected listed financial institution",def_links=["ETA-123-BUSINESS","ETA-123-TAX"]),
    rule("ETA-263.01-2","263.01(2)","263.01","exemption","the insurer",
         "Exclude from (1) tax payable, or paid before payable, on property or services acquired or imported exclusively and directly for consumption, use or supply in investigating, settling or defending a policy claim outside accident and sickness or life insurance.",
         overrides=[edge("exception","263.01(1)","Subsection (1) does not apply")],
         quote="investigating, settling or defending a claim",def_links=["ETA-123-EXCLUSIVE","ETA-123-TAX"]),
    rule("ETA-263.01-3","263.01(3)","263.01","exemption","the surety within 184.1(2)",
         "Exclude from (1) tax payable, or paid before payable, on property or services acquired or imported exclusively and directly for consumption, use or supply in constructing Canadian real property, directly or through another person engaged to construct it, to discharge some or all performance-bond obligations.",
         conditions=["Exclude the surety's use as capital property and improvement of its capital property from this exception."],
         overrides=[edge("exception","263.01(1)","Subsection (1) does not apply")],
         quote="the surety’s obligations under a performance bond",def_links=["ETA-123-CAPITAL-PROPERTY","ETA-123-REAL-PROPERTY"]),
    rule("ETA-263.01-4","263.01(4)","263.01","permission","the paying authority",
         "A 261.31 rebate for a prescribed tax amount may be paid to a person prescribed for 261.31(2).",
         overrides=[edge("notwithstanding","263.01(1)","Despite subsection (1)")],
         quote="a rebate under section 261.31 in respect of a prescribed amount of tax may be paid",def_links=["ETA-123-PRESCRIBED"]),
    rule("ETA-263.02","263.02","263.02","prohibition","the Minister",
         "Withhold a Part IX rebate until every return known to the Minister and due from that person by the time of payment has been filed with the Minister under the ETA, Income Tax Act, Air Travellers Security Charge Act, Excise Act, 2001, Underused Housing Tax Act, Select Luxury Items Tax Act and Global Minimum Tax Act.",
         quote="unless all returns of which the Minister has knowledge",def_links=["ETA-123-MINISTER","ETA-123-PERSON"]),
    rule("ETA-263.1","263.1","263.1","prohibition","the paying authority",
         "After a trustee's appointment under the Bankruptcy and Insolvency Act to administer the bankrupt estate, withhold any Part IX rebate claimable by the bankrupt before appointment until both return and payment obligations below are met.",
         conditions=["All required Part IX returns for reporting periods ending before appointment, or concerning real property acquisitions during them, have been filed.",
                     "The bankrupt has remitted the required Part IX amounts and paid penalties, interest, instalments and repayments respecting those periods."],
         quote="a rebate under this Part that the bankrupt was entitled to claim before the appointment",def_links=["ETA-123-REAL-PROPERTY","ETA-123-REPORTING-PERIOD"]),
    rule("ETA-264-1","264(1)","264","duty","the rebate or interest recipient",
         "On the day of payment or application to a liability, pay the Receiver General the whole payment if entitlement is absent, or the excess over entitlement.",
         conditions=["The amount is a rebate under 215.1, 216(6) or Division VI other than 253, or interest under 297. The entitlement input is zero when the recipient has no entitlement."],
         overrides=[edge("exception","253","other than section 253")],
         formula=excess(var("paidOrApplied"),var("entitlement")),
         quote="on the day the amount is paid to, or applied to a liability of, the person",def_links=["ETA-123-PERSON","ETA-123-AMOUNT"]),
    rule("ETA-264-2","264(2)","264","definition","the Act",
         "For (1) treat excess rebate as repaid to the Receiver General to the extent that s. 263 reduced another rebate the person would have been entitled to absent that overpayment.",
         overrides=[edge("deeming","payment of excess to the Receiver General","shall be deemed to have paid the amount of the excess to the Receiver General")],
         quote="by reason of section 263, reduced the amount of any other rebate",def_links=["ETA-123-AMOUNT"]),
]

first_purchase = [
    "The individual qualifies for the ordinary 254(2) rebate for the single unit complex or condominium unit, or would qualify with $1,500,000 substituted only for $450,000 in (2)(c) and (i).",
    "The purchase agreement is made after March 19, 2025 and before 2031. Construction or substantial renovation starts before 2031, substantial completion and ownership transfer both occur before 2036.",
    "When assuming liability the individual acquires the property for their own primary residence. They are the first individual to occupy it as a residence after substantial completion and a first-time home buyer at ownership transfer.",
]
capped_tax = lesser(lit(50000), var("taxPaid"))
builder_filing = ["The individual submitted the application for the single unit complex or condominium unit to its builder under (4)."]
builder_priority = [edge("notwithstanding", t, "Notwithstanding subsections (2) to (3)") for t in ["254(2)", "254(2.1)", "254(3)"]]
DATA += [
    rule("ETA-254-2.1-F","254(2.1)(f)","254","duty","the Minister",
         "At total consideration no greater than $1,000,000 pay the supplemental rebate equal to the lesser of $50,000 and federal tax paid, minus the ordinary rebate the individual is entitled to claim.",
         conditions=first_purchase, overrides=[housing_edge], def_links=["ETA-254-SINGLE","ETA-123-RES-CONDO-UNIT"],
         formula=excess(capped_tax,var("ordinaryEntitlement")), quote="in addition to the rebate, if any, payable under subsection (2)"),
    rule("ETA-254-2.1-G","254(2.1)(g)","254","duty","the Minister",
         "Above $1 million and strictly below $1.5 million pay the additional rebate equal to capped federal tax times the fraction of the $500,000 band remaining.",
         conditions=first_purchase, overrides=[housing_edge], def_links=["ETA-254-SINGLE","ETA-123-RES-CONDO-UNIT"],
         formula=mul(capped_tax,rate("1/500000",sub(lit(1500000),var("totalConsideration")))),
         quote="more than $1,000,000 but less than $1,500,000"),
    rule("ETA-254-4","254(4)","254","permission","the builder",
         "Pay or credit the eligible rebate to or for the buyer.",
         conditions=["The builder makes the taxable sale of a single unit complex or condominium unit to the individual and transfers ownership under the agreement.",
                     "Division II tax has been paid or is payable; (e) specifically requires that the tax payable on the supply remains unpaid when the application is submitted.",
                     "Within two years after ownership transfer the individual submits the prescribed application and information in the prescribed manner for a rebate under (2) or (2.1) for which they would qualify on timely application.",
                     "The builder agrees to pay or credit the payable rebate. Payment of the tax and application by the individual would have made the rebate payable."],
         def_links=["ETA-254-SINGLE","ETA-123-PRESCRIBED"],quote="the builder may pay or credit the amount of the rebate"),
    rule("ETA-254-5-A","254(5)(a)","254","duty","the builder",
         "Transmit the application to the Minister with the Division V return for the reporting period in which the rebate was paid or credited.",
         conditions=builder_filing,overrides=builder_priority,def_links=["ETA-123-REPORTING-PERIOD"],quote="the builder shall transmit the application to the Minister"),
    rule("ETA-254-5-B","254(5)(b)","254","prohibition","the Minister",
         "Interest under 297(4) is not payable on the rebate.",conditions=builder_filing,
         overrides=builder_priority+[edge("exception","297(4)","interest under subsection 297(4) is not payable")],
         quote="interest under subsection 297(4) is not payable in respect of the rebate"),
    rule("ETA-254-6","254(6)","254","duty","the builder and individual",
         "Both owe the Receiver General under s. 264 jointly and severally, or solidarily, the whole rebate for ineligibility or the excess for overpayment.",
         conditions=["The builder paid or credited the rebate under (4) and knew or ought to have known of the ineligibility or excess."],
         quote="the builder and the individual are jointly and severally, or solidarily, liable"),
]

land_sale = [
    "The builder and individual agree to exempt supplies of the attributable land under a long-term lease or an assignment of that lease, and an exempt sale of the building or part containing the unit in the single unit complex or condominium unit.",
    "At assumption of contractual liability the individual intends the complex as their or their relation's primary residence. Value is fair market value at possession and must be below $472,500.",
    "Giving possession triggers a deemed supply by the builder under 191(1) or (3). Possession follows substantial completion of construction or substantial renovation; no one occupied the complex for residence or lodging between completion and possession.",
    "The first residential occupant after substantial completion is the individual or their relation, or the individual makes an exempt sale or assignment of their whole interest and transfers possession before any residential or lodging occupancy.",
]
land_extra = [
    "The individual qualifies under (2), or would qualify if $1,575,000 replaced $472,500 in (2)(c) and (i).",
    "Contract after March 19, 2025 and before 2031; construction or substantial renovation begins before 2031, is substantially completed before 2036, and possession transfers before 2036.",
    "At assumption of liability the individual intends their own primary residence, is the first residential occupant after substantial completion, and is a first-time buyer at transfer of possession.",
]
land_links = ["ETA-254.1-LEASE","ETA-254.1-REL","ETA-254.1-SINGLE","ETA-254.1-CONS"]
land_filing = [edge("subjectTo","254.1(3)","subject to subsection (3)")]
land_base = rate("171/10000",var("buildingPrice"))
land_extra_base = lesser(lit(50000),rate("477/10000",var("buildingPrice")))
DATA += [
    rule("ETA-254.1-LEASE","254.1(1)","254.1","definition","the Act",
         "A land lease, licence or similar arrangement qualifies if it provides continuous possession for at least twenty years or includes an option to purchase the land.",
         quote="a period of at least twenty years"),
    rule("ETA-254.1-REL","254.1(1)","254.1","definition","the Act",
         "For this section a relation is a related individual or the individual's former spouse or common-law partner.",quote="who is related to the particular individual"),
    rule("ETA-254.1-SINGLE","254.1(1)","254.1","definition","the Act",
         "Include a multiple unit complex of at most two units, and any other multiple unit complex within paragraph (c) of the 123(1) residential complex definition having at least one unit supplied as a hotel, motel, inn, boarding house, lodging house or similar room that would be excluded without paragraph (c).",
         def_links=["ETA-123-RES-COMPLEX"],quote="a multiple unit residential complex that does not contain more than two residential units"),
    rule("ETA-254.1-CONS","254.1(2)(h)","254.1","definition","the Act",
         "Aggregate the buyer's consideration payable to the builder for the sale of the building, part or other structure forming part of the complex. Exclude amounts reasonably attributable to land rent and to a purchase option for that land.",
         quote="as consideration for the supply of an option to purchase that land",def_links=["ETA-123-CONSIDERATION"]),
    rule("ETA-254.1-2-H","254.1(2)(h)","254.1","duty","the Minister",
         "At fair market value up to $367,500, pay 1.71% of qualifying building consideration.",conditions=land_sale,
         overrides=land_filing,def_links=land_links,formula=land_base,quote="an amount equal to 1.71% of the total"),
    rule("ETA-254.1-2-I","254.1(2)(i)","254.1","duty","the Minister",
         "Above $367,500 and below $472,500 multiply the lesser of $6,300 and 1.71% of building consideration by the remaining fraction of the $105,000 band.",
         conditions=land_sale,overrides=land_filing,def_links=land_links,formula=mul(lesser(lit(6300),land_base),rate("1/105000",sub(lit(472500),var("possessionValue")))),
         quote="the lesser of $6,300 and 1.71% of the total consideration"),
    rule("ETA-254.1-2.1-F","254.1(2.1)(f)","254.1","duty","the Minister",
         "At value up to $1,050,000 pay the lesser of $50,000 and 4.77% of qualifying building consideration less the ordinary rebate entitlement.",
         conditions=land_extra,overrides=land_filing,def_links=land_links,formula=excess(land_extra_base,var("ordinaryEntitlement")),quote="the lesser of $50,000 and 4.77% of the total consideration"),
    rule("ETA-254.1-2.1-G","254.1(2.1)(g)","254.1","duty","the Minister",
         "Above $1,050,000 and below $1,575,000 multiply the capped 4.77% amount by the remaining fraction of the $525,000 band.",
         conditions=land_extra,overrides=land_filing,def_links=land_links,formula=mul(land_extra_base,rate("1/525000",sub(lit(1575000),var("possessionValue")))),
         quote="more than $1,050,000 but less than $1,575,000"),
    rule("ETA-254.1-2.2","254.1(2.2)","254.1","prohibition","the Minister",
         "Withhold the section's rebate if another federal Act or other law relieves the builder of paying or remitting the tax deemed paid and collected on the deemed supply under 191(1).",
         quote="the tax that the builder is deemed to have paid and collected under subsection 191(1)"),
    rule("ETA-254.1-3","254.1(3)","254.1","prohibition","the Minister",
         "Withhold payment unless the individual applies within two years after transfer of possession.",quote="within two years after the day possession of the complex is transferred"),
    rule("ETA-254.1-4","254.1(4)","254.1","permission","the builder",
         "Pay or credit the individual's section rebate when the builder supplies the single unit complex or condominium unit under the (2)(a) agreement and transfers possession, the individual submits the prescribed form and information in the prescribed manner within two years after transfer for a rebate otherwise claimable under (2) or (2.1) on timely application, and the builder agrees to pay or credit it.",
         def_links=["ETA-123-PRESCRIBED","ETA-254.1-SINGLE"],quote="the builder may pay to, or credit in favour of, the individual"),
    rule("ETA-254.1-5-A","254.1(5)(a)","254.1","duty","the builder",
         "For an application submitted under (4), transmit it to the Minister with the Division V return for the reporting period in which the rebate was paid or credited.",
         overrides=[edge("notwithstanding",t,"Notwithstanding subsections (2) and (3)") for t in ["254.1(2)","254.1(3)"]],quote="the builder shall transmit the application to the Minister"),
    rule("ETA-254.1-5-B","254.1(5)(b)","254.1","prohibition","the Minister",
         "For an application submitted to the builder under (4), no 297(4) interest is payable.",
         overrides=[edge("notwithstanding",t,"Notwithstanding subsections (2) and (3)") for t in ["254.1(2)","254.1(3)"]]+[edge("exception","297(4)","interest under subsection 297(4) is not payable")],quote="interest under subsection 297(4) is not payable"),
    rule("ETA-254.1-6","254.1(6)","254.1","duty","the builder and individual",
         "If the builder paid or credited under (4) knowing or having reason to know of ineligibility or excess, both owe the Receiver General the full rebate or excess under s. 264 jointly and severally, or solidarily.",
         quote="the builder knows or ought to know that the individual is not entitled to the rebate"),
]
psb_conditions = [
    "On the last day of the claim period or the fiscal year containing it the person is a selected public service body, charity or qualifying non-profit organization.",
    "Exclude listed financial institutions, registrants prescribed for 188(5) and persons designated municipalities for this section. Exclude prescribed property or services.",
    "Use the claim-period non-creditable tax bases as adjusted under the applicable subsections.",
]
psb_edges = [edge("subjectTo","259"+n,"subject to subsections (4.1) to (4.21) and (5)") for n in ["(4.1)","(4.2)","(4.21)","(5)"]]
federal_component = mul(var("federalRate"),var("federalBase"))
DATA += [
    rule("ETA-259-3-GENERAL","259(3)","259","duty","the Minister",
         "Unless the prescribed-class resident branch applies, pay the sum of the federal specified percentage times the applicable non-creditable tax and the specified provincial percentage times the corresponding provincial base.",
         conditions=psb_conditions+["The person is outside the prescribed-class participating-province resident branch."],def_links=["ETA-259-2"],overrides=psb_edges,
         formula=add(federal_component,mul(var("provincialRate"),var("provincialBase"))),quote="the amount equal to the specified provincial percentage"),
    rule("ETA-259-3-PRESCRIBED","259(3)","259","duty","the Minister",
         "For a person of a prescribed class resident in a participating province add the amount determined in the prescribed manner for the new harmonized value-added tax system to the federal component.",
         conditions=psb_conditions+["The person belongs to the prescribed class and resides in a participating province."],def_links=["ETA-259-2","ETA-123-PRESCRIBED"],overrides=psb_edges,
         formula=add(federal_component,var("prescribedAmount")),quote="in the case of a person of a prescribed class resident in a participating province"),
]

coop = [
    "The cooperative paid tax on a taxable supply to it of the complex, supplies a capital share to the individual and transfers ownership to that individual.",
    "At contractual liability the buyer acquires the share so the unit is the buyer's or a relation's primary residence. Total consideration for the share or interest in the corporation, complex or unit is below $472,500.",
    "Between substantial completion and possession incident to share ownership nobody occupied the unit for residence or lodging.",
    "First residential occupation after possession is by the buyer or a relation; alternatively the buyer sells the share and transfers ownership before residential or lodging occupation.",
]
coop_extra = [
    "The share entitles the buyer to possession of a unit. The buyer qualifies under (2) or would qualify with $1,575,000 replacing $472,500 in (2)(d) and (h).",
    "The share contract was made after March 19, 2025 and before 2031; construction or substantial renovation starts before 2031, substantial completion and share ownership transfer occur before 2036.",
    "At contractual liability the buyer intends personal primary residence; the buyer first occupies as a residence after possession transfer and is a first-time buyer when share ownership transfers.",
]
coop_filing = [edge("subjectTo","255(3)","subject to subsection (3)")]
coop_base = rate("171/10000",var("totalConsideration"))
coop_additional = lesser(lit(50000),rate("477/10000",var("totalConsideration")))
DATA += [
    rule("ETA-255-REL","255(1)","255","definition","the Act",
         "For this section include a related individual or the individual's former spouse or common-law partner.",quote="another individual who is related to the particular individual"),
    rule("ETA-255-2-G","255(2)(g)","255","duty","the Minister",
         "At total consideration up to $367,500 pay 1.71% of total consideration.",conditions=coop,overrides=coop_filing,formula=coop_base,
         def_links=["ETA-255-REL","ETA-123-CONSIDERATION"],quote="an amount equal to 1.71% of the total consideration"),
    rule("ETA-255-2-H","255(2)(h)","255","duty","the Minister",
         "Above $367,500 and strictly below $472,500 multiply the lesser of $6,300 and 1.71% of consideration by the remaining fraction of the $105,000 band.",
         conditions=coop,overrides=coop_filing,formula=mul(lesser(lit(6300),coop_base),rate("1/105000",sub(lit(472500),var("totalConsideration")))),
         def_links=["ETA-255-REL","ETA-123-CONSIDERATION"],quote="the lesser of $6,300 and 1.71% of the total consideration"),
    rule("ETA-255-2.1-F","255(2.1)(f)","255","duty","the Minister",
         "At total consideration at most $1,050,000 pay an additional rebate of the lesser of $50,000 and 4.77% of total consideration minus ordinary entitlement.",
         conditions=coop_extra,overrides=coop_filing,formula=excess(coop_additional,var("ordinaryEntitlement")),quote="the lesser of $50,000 and 4.77% of the total consideration"),
    rule("ETA-255-2.1-G","255(2.1)(g)","255","duty","the Minister",
         "Above $1,050,000 and below $1,575,000 multiply the capped 4.77% amount by the remaining fraction of the $525,000 band.",
         conditions=coop_extra,overrides=coop_filing,formula=mul(coop_additional,rate("1/525000",sub(lit(1575000),var("totalConsideration")))),
         quote="more than $1,050,000 but less than $1,575,000"),
    rule("ETA-255-3","255(3)","255","prohibition","the Minister",
         "Withhold the rebate unless the individual files within two years after share ownership transfers.",quote="within two years after the day ownership of the share is transferred"),
    rule("ETA-259-CLAIM","259(1)","259","definition","the Act",
         "At a given time a registrant uses its reporting period containing that time. Others use the first two or last two fiscal quarters of their fiscal year, whichever pair contains that time.",
         def_links=["ETA-123-REGISTRANT","ETA-123-REPORTING-PERIOD"],quote="the reporting period of the person that includes that time"),
    rule("ETA-259-CHARITY","259(1)","259","definition","the Act",
         "In this section charity includes a non-profit organization operating otherwise than for profit a health care facility within paragraph (c) of the definition in Schedule V Part II s. 1.",
         def_links=["ETA-259-NPO"],quote="a non-profit organization that operates, otherwise than for profit"),
    rule("ETA-259-SELECTED","259(1)","259","definition","the Act",
         "Hospital authorities, municipalities, facility operators and external suppliers qualify. A school authority, university or public college qualifies when established and operated otherwise than for profit.",
         quote="a school authority that is established and operated otherwise than for profit"),
    rule("ETA-259-FEDRATE","259(1)","259","definition","the Act",
         "Use 50% for a charity or qualifying non-profit outside the selected public service bodies; 83% for hospital authorities, facility operators and external suppliers; 68% for school authorities; 67% for universities and public colleges; 100% for municipalities.",
         def_links=["ETA-259-SELECTED","ETA-259-CHARITY","ETA-259-2"],quote="in the case of a hospital authority, a facility operator or an external supplier, 83%"),
    rule("ETA-259-PROVRATE","259(1)","259","definition","the Act",
         "For a participating-province resident charity or qualifying non-profit outside selected bodies use 50%. In Nova Scotia use 83% for hospital authorities, 68% for school authorities and 67% for universities or public colleges. Municipalities in Nova Scotia or New Brunswick use 57.14%. Otherwise use 0%, subject to the prescribed-class override.",
         conditions=["When a participating province has a qualifying harmonization agreement allowing these rebates and is prescribed for paragraph (f), its prescribed resident class uses the prescribed percentage for that class and province."],
         overrides=[edge("notwithstanding","259(1) specified provincial percentage (a) to (e)","despite any of paragraphs (a) to (e)")],
         def_links=["ETA-259-SELECTED","ETA-259-CHARITY","ETA-259-2","ETA-123-PRESCRIBED"],quote="the prescribed percentage for that class in respect of the participating province"),
]
for item in DATA:
    if item["id"] in {"ETA-259-3-GENERAL", "ETA-259-3-PRESCRIBED"}:
        item["defLinks"].extend(["ETA-259-CLAIM","ETA-259-CHARITY","ETA-259-SELECTED","ETA-259-FEDRATE"])
    if item["id"] == "ETA-259-3-GENERAL":
        item["defLinks"].append("ETA-259-PROVRATE")

owner_conditions = [
    "The individual constructs or substantially renovates a single unit residential complex or residential condominium unit, personally or through an engaged person, for the individual's or a relation's primary residence.",
    "Fair market value at substantial completion is below $450,000. Tax was paid on sale of the land or an interest in it, on supply or importation of an improvement, or on supply or importation of the complex in the case of a mobile or floating home.",
    "The individual or a relation first occupies after work begins, or the individual transfers ownership by exempt sale before any individual occupies for residence or lodging.",
    "Include only federal tax under 165(1), 212 and 218 paid before the application is filed, subject to the late-improvement exclusion in (2.11).",
]
owner_links = ["ETA-256-REL","ETA-256-SINGLE","ETA-123-RES-CONDO-UNIT"]
owner_filing = [edge("subjectTo","256(3)","subject to subsection (3)")]
value_at_completion = var("completionValue")
owner_fraction = rate("1/100000",sub(lit(450000),greater(lit(350000),value_at_completion)))
mixed_cap = lesser(lit(8750),add(lit(6300),add(mul(lit(2520),var("shareAtSeven")),mul(lit(1260),var("shareAtSix")))))
DATA += [
    rule("ETA-256-REL","256(1)","256","definition","the Act",
         "For this section a relation is a related individual or the individual's former spouse or common-law partner.",quote="another individual who is related to the particular individual"),
    rule("ETA-256-SINGLE","256(1)","256","definition","the Act",
         "Include multiple unit complexes having no more than two units, and other multiple unit complexes within paragraph (c) of the 123(1) residential complex definition with one or more units for supply as hotel, motel, inn, boarding house, lodging house or similar rooms that would be excluded without paragraph (c).",
         def_links=["ETA-123-RES-COMPLEX"],quote="a multiple unit residential complex that does not contain more than two residential units"),
]
for suffix, condition, cap, quote in [
    ("FIVE","All or substantially all of that tax was paid at 5%.",lit(6300),"if all or substantially all of that tax was paid at the rate of 5%"),
    ("SIX","All or substantially all of that tax was paid at 6%.",lit(7560),"if all or substantially all of that tax was paid at the rate of 6%"),
    ("MIXED","Otherwise, use the lesser of $8,750 and $6,300 plus $2,520 times the fraction of tax paid at 7% plus $1,260 times the fraction paid at 6%.",mixed_cap,"the lesser of $8,750 and the amount determined by the formula"),
]:
    DATA.append(rule("ETA-256-2-"+suffix,"256(2)","256","duty","the Minister",
         "Pay the lesser of 36% of qualifying tax and the applicable cap, multiplied by ($450,000 minus the greater of $350,000 and fair market value at substantial completion) divided by $100,000.",
         conditions=owner_conditions+[condition],overrides=owner_filing,def_links=owner_links,
         formula=mul(lesser(rate("36/100",var("taxPaid")),cap),owner_fraction),quote=quote))
DATA += [
    rule("ETA-256-2.1","256(2.1)","256","duty","the Minister",
         "Add the lesser of $50,000 and qualifying tax times the remaining fraction of the $1 million to $1.5 million band, minus ordinary entitlement (deduct after multiplication).",
         conditions=["Entitled under (2) or would be if $1,500,000 replaced its references to $450,000.",
                     "Construction or substantial renovation begins after March 19, 2025 and before 2031 and is substantially completed before 2036.",
                     "The home is constructed or renovated for this individual's own primary residence; they are the first residential occupant after work begins, occupy before 2036, and qualify as a first-time buyer at the earlier of their first residential occupation and substantial completion.",
                     "Count qualifying tax paid before the ordinary rebate application if value is below $450,000, otherwise before the additional rebate application."],
         overrides=owner_filing,formula=excess(mul(lesser(lit(50000),var("taxPaid")),rate("1/500000",sub(lit(1500000),greater(lit(1000000),value_at_completion)))),var("ordinaryEntitlement")),
         quote="the earlier of the time at which the residential complex is first occupied"),
    rule("ETA-256-2.11","256(2.11)","256","prohibition","the individual",
         "Exclude tax on an acquired improvement to the complex being constructed or substantially renovated if the tax becomes payable more than two years after first occupation under (2)(d)(i) or (2.1)(c)(ii).",
         overrides=[edge("exception","256(2)(c)","that tax shall not be included")],quote="that tax shall not be included",def_links=["ETA-123-IMPROVEMENT"]),
    rule("ETA-256-2.2","256(2.2)","256","definition","the Act",
         "Treat the individual as having constructed the mobile or floating home, with substantial completion immediately before the earlier of the first occupation or exempt-sale ownership transfer in (c). Disregard foreign use or occupancy of an imported home.",
         conditions=["The individual purchases or imports a home never used or occupied for residence or lodging, without filing with the Minister or submitting to the supplier a claim under 254(2), 254(2.1), 254.1(2) or 254.1(2.1).",
                     "The intended primary residence is for the individual or a relation. The first occupant is the individual or such a relation, or ownership transfers under an agreement for an exempt sale."],
         overrides=[edge("deeming","individual constructed home","is deemed to have constructed"),edge("deeming","completion time","to have substantially completed the construction immediately before"),edge("deeming","disregard use abroad","is deemed not to be use or occupation of the home")],
         def_links=["ETA-256-REL","ETA-123-MOBILE-HOME","ETA-123-FLOATING-HOME"],quote="any use or occupation of the home outside Canada"),
    rule("ETA-256-3","256(3)","256","prohibition","the Minister",
         "The filing deadline is two years after the earliest applicable event: the date two years after first occupation under (2)(d)(i), ownership transfer under (2)(d)(ii), or substantial completion. Filing on the deadline or a later day the Minister allows qualifies.",
         quote="any day after the due date that the Minister may allow"),
]
municipal_base = [
    "On the last day of its claim period or of its fiscal year containing that period the person is designated a municipality for this section in respect of the specified activities. Exclude prescribed property and services.",
    "Use amounts in total tax charged for the claim period: supply to the person, import or bringing property into a participating province, deemed payment or collection, a 129(7) small supplier division adjustment, or a 171(4)(b) cessation-of-registration adjustment.",
    "Weight each eligible amount by intended extent of consumption, use or supply in designated activities at the time of that amount. Aggregate separately for each leg under the statutory base adjustments.",
]
municipal_edges = [edge("subjectTo","259(4.01) to (5)","subject to subsections (4.01) to (5)")]
DATA += [
    rule("ETA-259-4-A","259(4)(a)","259","duty","the Minister",
         "Include the sum of the specified percentage times each eligible tax amount times its designated-activity use fraction. The formula input is the sum of the individually use-weighted amounts.",
         conditions=municipal_base,overrides=municipal_edges,def_links=["ETA-259-CLAIM","ETA-259-FEDRATE"],
         formula=mul(var("federalRate"),var("weightedFederalBase")),quote="the extent (expressed as a percentage) to which the person intended"),
    rule("ETA-259-4-B","259(4)(b)","259","duty","the Minister",
         "For persons outside the prescribed-class participating-province resident branch add the sum of specified provincial percentage times each eligible provincial amount times its designated-activity use fraction.",
         conditions=municipal_base+["The person is outside the prescribed-class resident branch."],overrides=municipal_edges,def_links=["ETA-259-CLAIM","ETA-259-PROVRATE"],
         formula=mul(var("provincialRate"),var("weightedProvincialBase")),quote="D is the specified provincial percentage"),
    rule("ETA-259-4-B-PRESC","259(4)(b)","259","duty","the Minister",
         "For a prescribed-class resident of a participating province add the amount determined in the prescribed manner for the new harmonized value-added tax system to the federal component.",
         conditions=municipal_base+["The person belongs to the prescribed class and resides in a participating province."],overrides=municipal_edges,
         formula=var("prescribedAmount"),quote="the amount determined in prescribed manner for the purpose of the new harmonized value-added tax system"),
    rule("ETA-259-4.01","259(4.01)","259","prohibition","the designated municipality",
         "Exclude from B or E in (4) to the extent used in an input tax credit; reasonably regarded as already or potentially recoverable by rebate, refund or remission under another ETA section or federal Act; or included in an adjustment, refund or credit for which the person received a 232(3) credit note or issued a debit note.",
         quote="An amount shall not be included in determining the value of B or E"),
    rule("ETA-259-5","259(5)","259","prohibition","the Minister",
         "Withhold the rebate unless the application is after the first day in the fiscal year the person has selected public service body, charity or qualifying non-profit status, and within four years after the registrant's Division V return deadline for the period or, for a non-registrant, after the period's last day.",
         def_links=["ETA-259-CLAIM","ETA-259-SELECTED","ETA-259-CHARITY","ETA-259-2"],quote="after the first day in that year that the person is a selected public service body"),
]

tax_ledger = [
    "Count tax payable in the claim period or paid then before becoming payable on a supply, import or bringing into a participating province; exclude deemed-paid tax and tax for which s. 226 alone prevents an input tax credit under this first limb.",
    "Add amounts deemed collected during the period by 129(6), 129.1(4), 171(3), 183(4) or 191; add 183(5) or (6) deemed collections unless the person is a charity within 225.1(2).",
    "Add allowance tax deemed paid under 174, other deemed payments under 175 or 180, and additions to net tax under 129(7) or 171(4)(b).",
]
psb_adjustments = ["For a property/service in the claim period use the (a)(i)–(iv) amounts, the (a)(v) amounts added under 129(7), and the (a)(v) input credits added under 171(4)(b) in the definition of non-creditable tax charged."]
overlap_body = "The person is both a selected public service body and a charity, public institution or qualifying non-profit organization and has a rebate, if any, under (3) or (4) on property or services for the claim period."
overlap_edges = [edge("subjectTo",t,"Subject to subsections (4.2) and (4.21)") for t in ["259(4.2)","259(4.21)"]]
DATA += [
    rule("ETA-259-TAX-CHARGED","259(1)","259","definition","the Act",
         "Total tax charged is the aggregate of the specified actual, deemed and net-tax adjustment amounts for that property or service and period.",conditions=tax_ledger,def_links=["ETA-259-CLAIM","ETA-259-CHARITY"],
         quote="the total tax charged in respect of the property or service"),
    rule("ETA-259-NCT","259(1)","259","definition","the Act",
         "Non-creditable tax charged is the positive excess of total tax charged over the aggregate of amounts within that total satisfying any of the recovery tests. Count each such amount once.",
         conditions=["Include amounts used in determining an input tax credit for the period on the property/service, amounts reasonably considered recovered or recoverable under another ETA section or a federal Act by rebate, refund or remission, and amounts included in adjustments, refunds or credits where the person received a 232(3) credit note or issued a debit note."],
         def_links=["ETA-259-TAX-CHARGED"],formula=excess(var("totalTaxCharged"),var("recoverablePortion")),
         quote="means the amount, if any, by which"),
    rule("ETA-259-4.2","259(4.2)","259","prohibition","the rebate claimant",
         "When computing (3)(a) or (4)(a), remove the 165(2), 212.1, 218.1 and Division IV.1 tax payable or deemed paid or collected from the specified amounts. Apply the same exclusion to (4.1)(a) only if the specified provincial percentage is zero and the claimant is a selected body in (a)–(e), or in (f) or (g) while resident in Newfoundland and Labrador.",
         conditions=psb_adjustments,def_links=["ETA-259-NCT","ETA-259-PROVRATE","ETA-259-SELECTED"],
         quote="no tax under any of subsection 165(2), sections 212.1 and 218.1 and Division IV.1"),
    rule("ETA-259-4.21","259(4.21)","259","prohibition","the rebate claimant",
         "When computing (3)(b) and (4)(b), remove the 165(1), 212 and 218 tax payable or deemed paid or collected from the specified amounts.",
         conditions=psb_adjustments,def_links=["ETA-259-NCT"],quote="no tax under any of subsection 165(1) and sections 212 and 218"),
    rule("ETA-259-4.1-PRESC","259(4.1)","259","definition","the Act",
         "For a prescribed-class resident in a participating province, the overlap rebate equals the prescribed harmonized-system amount.",conditions=[overlap_body,"The person belongs to the prescribed class and resides in a participating province."],
         overrides=overlap_edges,def_links=["ETA-259-SELECTED","ETA-259-2","ETA-259-CHARITY"],formula=var("prescribedAmount"),quote="the amount determined in prescribed manner for the purpose of the new harmonized value-added tax system"),
    rule("ETA-259-4.1-OTHER","259(4.1)","259","definition","the Act",
         "Outside the prescribed resident class, add 50% of non-creditable tax charged to the (4)(a)/(b) amounts computed as if (4) applied. For selected categories (a)–(g) subtract 50 percentage points from the applicable federal rate. The provincial increment uses the applicable (a)–(e) selected-body rate less 50 points with a zero floor.",
         conditions=[overlap_body,"Use the statutory (4)(a) and (b) tax items, individually weighted by intended use and summed separately. Apply (4.2) to the 50% base when its conditions hold.",
                     "For a non-designated person, C covers the 123(1)(b) municipality's local authority responsibilities; for hospital authorities the public hospital, qualifying facility making facility supplies or making facility, ancillary or home medical supplies; for facility operators the same except the public hospital; for external suppliers the three supply types; otherwise the specified education operations.",
                     "For a non-designated person's F, use the 123(1)(b) municipality's local authority responsibilities, otherwise public hospital or specified education operations. Education comprises recognized degree-granting institutions, affiliated colleges or their research bodies, elementary/secondary schools, post-secondary colleges or technical institutes."],
         overrides=overlap_edges,def_links=["ETA-259-NCT","ETA-259-SELECTED","ETA-259-FEDRATE","ETA-259-PROVRATE"],
         formula=add(rate("1/2",var("overlapBase")),add(mul(sub(var("federalRate"),rate("1/2",lit(1))),var("weightedFederalBase")),mul(excess(var("provincialRate"),rate("1/2",lit(1))),var("weightedProvincialBase")))),
         quote="50% of the non-creditable tax charged"),
]
for item in DATA:
    if item["id"] in {"ETA-259-3-GENERAL","ETA-259-3-PRESCRIBED"}:
        item["defLinks"].append("ETA-259-NCT")

# Residential rental rebates. Variable-denominator floor areas and site counts
# are explicit input ratios; aggregation is over the statute's qualifying units.
rental_limits = [edge("subjectTo","256.2(7)","subject to subsections (7) and (8)"),
                 edge("subjectTo","256.2(8)","subject to subsections (7) and (8)")]
VARS.add("federalTax165_1")
# The same adjustment applies to the gross federal base before allocation,
# percentage, cap and deductions. Eligibility and payee identity are input facts.
transition_scope = ("Use gross federalTax165_1, never a previously reduced base. For 256.2(6.1) set entitledBefore and entitledAfter to 1 for entitlement to this particular rebate, otherwise 0, respectively immediately after the last amendment assented to before February 26, 2008 and immediately after assent to the Budget Implementation Act, 2008. "
                    "Supply samePersonTransitionRebates as the sum under ss. 256.3–256.77 payable to this same person on this same complex, interest or addition only. Exclude other payees and other property. Reduce the tax once, before the unit calculation, only on a 0 to 1 change.")
transition_offset = mul(mul(sub(lit(1),var("entitledBefore")),var("entitledAfter")),
                        var("samePersonTransitionRebates"))
adjusted_federal_tax = sub(var("federalTax165_1"),transition_offset)
# Each of (3), (4) and (5) expressly calls A1 × A2 an amount determined
# by a formula. Apply s. 125 there before the cap, and again at completion.
unit_product = greater(lit(0),mul(rate("36/100",adjusted_federal_tax),var("taxShare")))
unit_amount = mul(lesser(lit(6300),unit_product),
                  rate("1/100000",sub(lit(450000),greater(lit(350000),var("unitValue")))))
unit_allocation = "For single-unit complexes and condos taxShare is one and unitValue is unit FMV at the statutory time. Otherwise taxShare is unit floor share and unitValue is that share times complex/addition FMV."
DATA += [
    rule("ETA-256.1-1","256.1(1)","256.1","duty","the Minister",
         "Pay each owner or lessee other than the particular lessee the acquisition and improvement tax less all other rebates and input credits the landlord was entitled to claim on those amounts.",
         conditions=["The lessee receives a Schedule V Part I s. 6.1 or 6.11 exempt land supply for onward supply including the land or an arrangement over property including it.",
                     "The onward exempt supply is not exempt only under 6(b). It gives residential possession/use by lease, licence or similar arrangement for residence or lodging, or falls within s. 7 other than a 7(a) supply to a 7(a)(ii) person. It produces a deemed supply by the lessee under 190(3)–(5) or 191.",
                     "Count tax payable before the deemed supply on the landlord's last acquisition, including tax that would be payable but for s. 167, and tax payable on subsequent improvements acquired, imported or brought into a participating province and used before that time to improve the property."],
         overrides=[edge("subjectTo","256.1(2)","subject to subsection (2)")],
         formula=excess(add(var("acquisitionTax"),var("improvementTax")),var("otherEntitlements")),
         quote="each person (in this subsection referred to as the “landlord”)"),
    rule("ETA-256.1-2","256.1(2)","256.1","prohibition","the Minister",
         "Withhold the landlord rebate unless the owner or lessee applies by the day two years after the lessee's deemed supply.",quote="on or before the day that is two years after the particular day"),
    rule("ETA-256.2-FIRST","256.2(1)","256.2","definition","the Act",
         "First use starts after substantial completion of construction or last substantial renovation of the unit or, for a multiple unit complex, of the complex or addition containing it.",quote="the first use of the unit after the construction or last substantial renovation"),
    rule("ETA-256.2-AREA","256.2(1)","256.2","definition","the Act",
         "Use the unit's square metres divided by the square metres occupied by all residential units in the same complex or addition. This variable-denominator fraction is supplied as an input.",quote="the total square metres of floor space occupied by all of the residential units"),
    rule("ETA-256.2-CONTENT","256.2(1)","256.2","definition","the Act",
         "Compute basic tax content at the relevant time ignoring s. 123(1) element A(v) and excluding tax under 165(2), 212.1(2), 218.1(1) and Division IV.1.",quote="without reference to subparagraph (v) of the description of A"),
    rule("ETA-256.2-REL","256.2(1)","256.2","definition","the Act","Use relation as defined in 256(1).",def_links=["ETA-256-REL"],quote="has the meaning assigned by subsection 256(1)"),
    rule("ETA-256.2-SELF","256.2(1)","256.2","definition","the Act",
         "A residential unit qualifies if a suite or room in a hotel, motel, inn, boarding or lodging house or a residence for students, seniors, disabled or other individuals; alternatively it has private kitchen, bath and living area.",quote="private kitchen facilities, a private bath and a private living area"),
    rule("ETA-256.2-UNIT","256.2(1)","256.2","definition","the Act",
         "A prescribed unit qualifies outright. Otherwise apply the following tenure, holding purpose, first-use and subsequent-use conditions.",
         conditions=["At or immediately before the time the person owns, co-owns, leases, subleases or possesses the unit as purchaser, or leases or subleases the containing complex. At the time the unit is self-contained.",
                     "Hold for exempt supplies under Schedule V Part I 5.1, 6.1, 6.11 or 7, or exempt supplies including leased residential occupation, or as the person's primary residence in a complex with another qualifying unit independently of that own-use branch.",
                     "First use actually or reasonably expected: the person's or their relation's or the lessor's or their relation's primary residence for at least a year, or less if followed by qualifying leased occupancy. Alternatively each tenant occupies continuously under one or more leases as primary residence for at least a year, or less if ending in sale for the buyer's or relation's primary residence or takeover for the person's, lessor's or their relation's primary residence.",
                     "Except on that last takeover, planned later own occupancy or leasing for residence/lodging to a relation, shareholder, member, partner or non-arm's-length individual must reasonably be expected to be the occupier's primary residence."],
         def_links=["ETA-256.2-SELF","ETA-256.2-FIRST","ETA-256.2-REL"],quote="a prescribed residential unit of the person"),
    rule("ETA-256.2-LEASE","256.2(2)","256.2","definition","the Act","Read lease throughout this section as including licence or similar arrangement.",quote="lease, licence or similar arrangement"),
    rule("ETA-256.2-2.01","256.2(2.01)","256.2","applicationGate","the Act",
         "For taxable supplies of a complex or addition satisfying (3.1)(a) or (b), also accept first use as a residence for students attending the non-profit university, public college or school of the non-profit school authority holding the unit. Each institution must be established and operated otherwise than for profit. Apply for this section and the Real Property Regulations except prescribed provisions.",
         def_links=["ETA-256.2-UNIT"],quote="as a place of residence for students attending the university"),
    rule("ETA-256.2-2.1","256.2(2.1)","256.2","definition","the Act",
         "For (3), (5) and 255 treat the cooperative as outside the cooperative category on a taxable supply to it of (3.1) prescribed property satisfying (3.1)(a) or (b) and prescribed conditions.",
         overrides=[edge("deeming","non-cooperative status for this supply","is deemed not to be a cooperative housing corporation")],quote="is deemed not to be a cooperative housing corporation"),
    rule("ETA-256.2-3","256.2(3)","256.2","duty","the Minister",
         "Sum the statutory per-unit amounts for the units qualifying at first tax payable or deemed paid. Under s. 125 count a negative unit result as zero before summing.",
         conditions=["A non-cooperative non-builder buys the complex or interest by taxable sale from another person, or a builder leases residential possession or use of a unit causing a s. 191 deemed sale and purchase of the complex/addition. The complex/addition is or includes a qualifying unit. There is no input tax credit entitlement on the actual or deemed purchase.",unit_allocation,"federalTax165_1 is federal 165(1) tax on the actual or deemed purchase."],
         overrides=[edge("subjectTo",t,"subject to subsections (3.1) to (3.4), (7) and (8)") for t in ["256.2(3.1)","256.2(3.2)","256.2(3.3)","256.2(3.4)","256.2(7)","256.2(8)"]],
         def_links=["ETA-256.2-UNIT","ETA-256.2-AREA"],formula=greater(lit(0),unit_amount),quote="36% of the total tax under subsection 165(1)"),
    rule("ETA-256.2-3.1","256.2(3.1)","256.2","applicationGate","the Act",
         "Use (3.2) for prescribed purpose-built property and conditions. Sale to a non-builder of a complex or interest, or of a complex/addition to a builder otherwise than under 190(1), requires construction or last substantial renovation begun after September 13, 2023 and before 2031, substantially completed before 2036. Alternatively the 190(1) conversion builder receives a deemed sale and necessary conversion work meets those dates.",
         quote="begins after September 13, 2023 but before 2031"),
    rule("ETA-256.2-3.2","256.2(3.2)","256.2","definition","the Act",
         "Where (3.1) applies replace the (3) per-unit calculation with full 165(1) tax payable on purchase or deemed paid times that unit's floor share.",formula=mul(var("taxPaid"),var("floorShare")),def_links=["ETA-256.2-AREA"],quote="the unit’s percentage of total floor space"),
    rule("ETA-256.2-3.3","256.2(3.3)","256.2","applicationGate","the Act",
         "Apply (3.4) when the university, public college or school authority builder constructs or substantially renovates primarily to house its students, would self-supply under 191 absent 191(6), and the hypothetical purchase at that time meets the prescribed-property, prescribed conditions and (3.1)(a) or (b) tests.",quote="primarily for the purpose of providing a place of residence for students"),
    rule("ETA-256.2-3.4","256.2(3.4)","256.2","definition","the Act",
         "Under (3.3) deem the (3)(a)(ii) and (b)–(d) tests met, substitute the hypothetical 191 purchase and its time under (3.3)(c), and replace the per-unit amount with the hypothetical 193 or 257 entitlement absent 191(6), using qualifying basic tax content, times unit floor share.",
         overrides=[edge("deeming","eligibility conditions satisfied","are deemed to be met"),edge("deeming","hypothetical taxable purchase","is deemed to be the taxable supply"),edge("deeming","hypothetical purchase time","is deemed to be the particular time"),edge("notwithstanding","256.2(3.1)","despite subsections (3.1) and (3.2)"),edge("notwithstanding","256.2(3.2)","despite subsections (3.1) and (3.2)")],
         formula=mul(var("hypotheticalEntitlement"),var("floorShare")),def_links=["ETA-256.2-AREA","ETA-256.2-CONTENT"],quote="the amount that, in the absence of subsection 191(6)"),
    rule("ETA-256.2-4","256.2(4)","256.2","duty","the Minister",
         "Use only subsection 165(1) tax deemed paid at the particular time for federalTax165_1. Sum the per-unit ordinary calculation less the buyer's entitlements under both 254.1(2) and (2.1). Under s. 125 count each negative result after both deductions as zero before summing.",
         conditions=["A non-cooperative builder makes an exempt building sale under Schedule V Part I 5.1 and an exempt lease or assignment of land under s. 7 with continuous use/possession for at least twenty years or a purchase option. Section 191 produces a deemed taxable sale/purchase and tax paid. No input credit entitlement. For a multiple unit complex/addition at least one qualifying unit exists at that time; sum only qualifying units. For an exempt single-unit or condo sale the buyer qualifies under 254.1(2).",unit_allocation],
         formula=excess(unit_amount,add(var("ordinaryEntitlement"),var("extraEntitlement"))),overrides=rental_limits,def_links=["ETA-256.2-UNIT","ETA-256.2-AREA"],quote="the recipient of that supply is entitled to claim a rebate under subsection 254.1(2)"),
    rule("ETA-256.2-5","256.2(5)","256.2","duty","the Minister",
         "For federalTax165_1 use only subsection 165(1) tax payable on the purchase or deemed paid on the deemed purchase. For the qualifying unit pay the per-unit amount less the recipient's 255(2) and (2.1) entitlements. Under s. 125 count a negative result after both deductions as zero.",
         conditions=["The cooperative buys a complex or interest by taxable sale as non-builder, or leases as builder under Schedule V Part I s. 6 causing a 191 deemed sale/purchase and tax payment. No input credit entitlement. The cooperative first gives post-construction/last substantial renovation occupancy under a s. 6 exempt supply when the unit qualifies.",
                     "For taxShare use one for a single unit complex only; otherwise use the floor share. For unitValue use own FMV for single units and condos, otherwise floor share times complex FMV, at first tax payable or deemed payment."],
         formula=excess(unit_amount,add(var("ordinaryEntitlement"),var("extraEntitlement"))),overrides=rental_limits,def_links=["ETA-256.2-UNIT","ETA-256.2-AREA"],quote="the cooperative first gives occupancy of the unit"),
    rule("ETA-256.2-6","256.2(6)","256.2","duty","the Minister",
         "Apply 36% to the deemed 165(1) tax if taxed at land FMV, otherwise to qualifying basic tax content where deemed tax equals basic tax content. Multiply by the remaining fraction of the $87,500–112,500 band. Under s. 125 count a negative result as zero.",
         conditions=["Schedule V Part I 7(a) supply to a 7(a)(i) person with a unit affixed or to be affixed for individuals' primary residence, or 7(b) trailer park site. Sections 190(3)–(5), 200(2), 206(4) or 207(1) produce a deemed taxable sale/purchase and tax payment; no input credit entitlement.",
                     "Use land FMV for 7(a), otherwise park/addition FMV divided by its total sites at that time (variable denominator supplied as a per-site input)."],
         formula=greater(lit(0),mul(rate("36/100",var("landTaxBase")),rate("1/25000",sub(lit(112500),greater(lit(87500),var("siteValue")))))),overrides=rental_limits,def_links=["ETA-256.2-CONTENT"],quote="36% of the qualifying portion of the basic tax content of the land"),
    rule("ETA-256.2-6.1","256.2(6.1)","256.2","definition","the Act",
         "Subtract all 256.3–256.77 rebates payable to that same person on the complex, interest or addition from the 165(1) tax base for (3)–(5) where the person lacked entitlement under the last pre-February 26, 2008 assented amendment but qualified immediately after assent to the Budget Implementation Act, 2008.",
         conditions=[transition_scope],formula=adjusted_federal_tax,quote="shall be reduced by the total of all rebates payable"),
    rule("ETA-256.2-7","256.2(7)","256.2","prohibition","the Minister",
         "Withhold unless the application arrives within two years after the applicable month-end and the tax-payment/reporting conditions are met.",
         conditions=["For (5) use month of the exempt supply expressly referenced in (7)(a)(i); for (6) deemed payment; for (3.4) student residence use the (3.3)(c) hypothetical time; otherwise first unit/complex/addition or interest tax payable or deemed paid.",
                     "Pay all tax on taxable supplies received from another person. For deemed collections report the tax on the Division V return for that period and remit all reported net tax remittable."],quote="files an application for the rebate within two years after"),
    rule("ETA-256.2-8-A","256.2(8)(a)","256.2","definition","the Act",
         "For a multiple unit complex of ten or more units, where substantially all satisfy the qualifying unit first-use condition in (1)(a)(iii), treat all units as satisfying that condition then.",overrides=[edge("deeming","all units satisfy first-use condition","all of the residential units in the complex are deemed")],quote="ten or more residential units"),
    rule("ETA-256.2-8-B","256.2(8)(b)","256.2","definition","the Act",
         "Except for self-contained residence definition (a) units, combine both units in a two-unit complex into one and treat the complex as single rather than multiple. A unit with direct internal access, even by key, to another unit's living area is part of that unit and loses separate status.",
         overrides=[edge("deeming","combined unit","deemed to together form a single residential unit"),edge("deeming","single-unit complex","the complex is deemed to be a single unit residential complex"),edge("deeming","internally connected unit loses separate status","the specified unit is deemed to be part of the particular residential unit")],quote="direct internal access",def_links=["ETA-256.2-SELF"]),
    rule("ETA-256.2-9","256.2(9)","256.2","prohibition","the Minister",
         "Withhold the rental rebate if any tax would otherwise enter the person's 254, 256, 256.1 or 259 rebate. Exclude from computation tax the person need not pay or remit, or may recover by rebate, refund or remission, under another federal Act or other law.",quote="all or part of the tax included in determining the rebate"),
    rule("ETA-256.2-9.1","256.2(9.1)","256.2","applicationGate","the Act",
         "Where a public service body has a 259 entitlement on the same 165(1) purchase or deemed purchase, (3.1) applies and it files under (7) for (3), omit 259 from (9)'s overlap list. Exclude all tax used for (3) from its 259 calculation.",quote="no amount of the tax included in determining the rebate under subsection (3)"),
    rule("ETA-256.2-10","256.2(10)","256.2","duty","the claimant",
         "Repay the (3) rebate plus interest on it at the prescribed rate less two percentage points annually, from payment or application through repayment to the Receiver General.",
         conditions=["A qualifying unit outside a multiple unit complex is sold within one year after first post-completion residential occupancy. The buyer does not acquire it as their or their relation's primary residence. Exclude sales deemed under 183 or 184."],quote="interest at the prescribed rate less 2% per year",def_links=["ETA-256.2-REL"]),
]

funding_exclusions = "Include forgivable loans; exclude other loans and statutory tax, duty or fee refunds, remissions, rebates or credits."
funding_sources = "Payer is government or a charity, public institution or qualifying non-profit with an organizing/coordinating public health-care delivery purpose whose relevant public health-care delivery activities in the fiscal year of supply are reasonably expected to be funded primarily by government."
DATA += [
    rule("ETA-259-ANCILLARY","259(1)","259","definition","the Act",
         "Include an exempt organizing or coordination service for facility or home medical supplies with non-nominal medical funding. Alternatively include the portion of an exempt supply (excluding facility, home medical, prescribed and financial services as applicable) actually or reasonably expected to be used or consumed to make a facility supply, with non-nominal medical funding on that portion.",
         def_links=["ETA-259-MEDFUND","ETA-259-FACSUP","ETA-259-HOME"],quote="an exempt supply of a service of organizing or coordinating"),
    rule("ETA-259-EXTERNAL","259(1)","259","definition","the Act",
         "A charity, public institution or qualifying non-profit other than a hospital authority or facility operator that makes ancillary, facility or home medical supplies.",
         def_links=["ETA-259-CHARITY","ETA-259-2","ETA-259-OP","ETA-259-ANCILLARY","ETA-259-FACSUP","ETA-259-HOME"],quote="that makes ancillary supplies, facility supplies or home medical supplies"),
    rule("ETA-259-OP","259(1)","259","definition","the Act",
         "A charity, public institution or qualifying non-profit other than a hospital authority that operates a qualifying facility.",def_links=["ETA-259-CHARITY","ETA-259-2","ETA-259-2.1"],quote="that operates a qualifying facility"),
    rule("ETA-259-FACSUP","259(1)","259","definition","the Act",
         "An exempt non-prescribed supply of property made available, or service rendered, to an individual in a public hospital or qualifying facility in a medically necessary care process carried out there in whole or part, for health maintenance, prevention, diagnosis, treatment or palliation.",
         conditions=["Active direction, supervision or involvement is reasonably expected from a practising physician, midwife, nurse practitioner or prescribed person acting in prescribed circumstances.",
                     "For chronic care requiring overnight stay, the process requires or is reasonably expected to require an RN on site and a physician or nurse practitioner on site or on call whenever the individual is there; medical management and a range of therapeutic services including registered nursing throughout; and the day or part-day must not be all or substantially all time without those services.",
                     "A supplier other than the operator must receive or be owed non-nominal medical funding."],def_links=["ETA-259-MEDFUND","ETA-259-MIDWIFE","ETA-259-PHYS","ETA-259-2.1"],quote="as part of a medically necessary process of health care"),
    rule("ETA-259-HOME","259(1)","259","definition","the Act",
         "An exempt non-prescribed supply outside facility supplies in a medically necessary process of health maintenance, prevention, diagnosis, treatment or palliation for an individual.",
         conditions=["After a practising physician, nurse practitioner or prescribed person in prescribed circumstances identifies or confirms that care at the individual's residence or lodging outside a hospital or qualifying facility is appropriate, the property is made available or the service rendered there.",
                     "The responsible coordinator authorizes it and can reasonably be expected to consult such a practitioner or refer on an ongoing basis to their instructions. All or substantially all of the supply excludes meals, accommodation, ordinary domestic services, daily living assistance and social, recreational or related psychosocial services. Non-nominal medical funding is paid or payable to the supplier."],
         def_links=["ETA-259-FACSUP","ETA-259-MEDFUND","ETA-259-PHYS"],quote="on the authorization of a person who is responsible for coordinating the process"),
    rule("ETA-259-MEDFUND","259(1)","259","definition","the Act",
         "Money paid or payable to the supplier for health care services to financially assist the particular supply or as consideration for it.",conditions=[funding_exclusions,funding_sources],quote="for the purpose of financially assisting the supplier in making the supply"),
    rule("ETA-259-MIDWIFE","259(1)","259","definition","the Act","A person entitled by provincial law to practise midwifery.",quote="to practise the profession of midwifery"),
    rule("ETA-259-MUNI","259(1)","259","definition","the Act","Extend municipality to a ministerially designated person only for designated activities involving supplies of municipal services other than taxable supplies.",quote="supplies (other than taxable supplies) by the person of municipal services"),
    rule("ETA-259-PHYS","259(1)","259","definition","the Act","A person entitled by provincial law to practise medicine.",quote="to practise the profession of medicine"),
    rule("ETA-259-QUALFUND","259(1)","259","definition","the Act",
         "Readily ascertainable money payable or paid to the operator for public health-care delivery, supporting operation in its fiscal year or part, as consideration for exempt provision of the facility for making facility supplies there, or for facility supplies of property or services provided there in that period.",
         conditions=[funding_sources,funding_exclusions],def_links=["ETA-259-FACSUP"],quote="a readily ascertainable amount of money"),
    rule("ETA-259-ACTIVITIES","259(1)","259","definition","the Act","Use activities in (4.1)(b)(iii)(B) through (D) except operating a public hospital.",quote="other than the operation of a public hospital"),
    rule("ETA-259-SPECSUP","259(1)","259","definition","the Act",
         "Either a taxable supply to the person after December 31, 2004 of property owned on that date by the person or someone related at the supply time, or a taxable supply deemed made by the person under 211(4) after December 30, 2004 of property owned on that day by the person or its last vendor to the person who was related on the sale date.",quote="a taxable supply that the person is deemed under subsection 211(4) to have made after December 30, 2004"),
    rule("ETA-259-2.1","259(2.1)","259","definition","the Act",
         "For the operator's fiscal year or part a facility or part outside a public hospital qualifies if ordinary public services there would be facility supplies on substituting this facility/part for the statutory hospital/facility references, non-nominal qualifying funding is paid or payable for that period, and recognized or legally provided federal or provincial health-care facility accreditation, licence or authorization applies in the period.",
         def_links=["ETA-259-FACSUP","ETA-259-QUALFUND"],quote="an accreditation, licence or other authorization"),
]
for item in DATA:
    if item["id"] == "ETA-259-SELECTED":
        item["defLinks"].extend(["ETA-259-OP","ETA-259-EXTERNAL","ETA-259-MUNI"])
    if item["id"] == "ETA-259-4.1-OTHER":
        item["defLinks"].extend(["ETA-259-ANCILLARY","ETA-259-FACSUP","ETA-259-HOME"])

DATA += [
    rule("ETA-256.21-1","256.21(1)","256.21","duty","the Minister",
         "If a participating province's harmonization agreement allows residential property rebates relating to its new harmonized value-added tax system, pay the prescribed person or class for prescribed property in prescribed circumstances according to the prescribed computation.",
         formula=var("prescribedAmount"),def_links=["ETA-123-PRESCRIBED"],quote="equal to an amount determined in prescribed manner"),
    rule("ETA-256.21-2","256.21(2)","256.21","prohibition","the Minister","Withhold a rebate under (1) unless the person applies within the prescribed time.",quote="within the prescribed time"),
    rule("ETA-256.21-3","256.21(3)","256.21","permission","the prescribed person or class member",
         "In prescribed circumstances pay or credit a prescribed-class individual who submits the application in prescribed manner, in prescribed form with prescribed information. Exclude a rebate prescribed for (6).",
         overrides=[edge("exception","256.21(6)","other than a rebate prescribed under subsection (6)")],quote="may pay or credit the amount of a rebate"),
    rule("ETA-256.21-4-A","256.21(4)(a)","256.21","duty","the person receiving the application under (3)",
         "Transmit the application in prescribed manner by the Division V return deadline for the reporting period of payment or credit.",quote="the person shall transmit the application to the Minister in prescribed manner"),
    rule("ETA-256.21-4-B","256.21(4)(b)","256.21","prohibition","the Minister","For a rebate application submitted under (3), no 297(4) interest is payable.",overrides=[edge("exception","297(4)","interest under subsection 297(4) is not payable")],quote="interest under subsection 297(4) is not payable"),
    rule("ETA-256.21-5","256.21(5)","256.21","duty","the payer and recipient",
         "If the payer under (3) knew or ought to have known the recipient was ineligible or overpaid, both owe the full rebate or excess under 264 to the Receiver General jointly and severally or solidarily.",quote="the amount paid or credited exceeds the rebate"),
    rule("ETA-256.21-6","256.21(6)","256.21","permission","the person prescribed for (1)",
         "Assign a prescribed transition rebate payable under (1) in prescribed circumstances to the prescribed assignee or class.",
         overrides=[edge("notwithstanding","Financial Administration Act 67","despite section 67 of the Financial Administration Act"),edge("notwithstanding","other Canadian or provincial law","any other provision of a law of Canada or a province")],quote="assign the rebate in prescribed circumstances"),
    rule("ETA-256.21-7","256.21(7)","256.21","duty","the party filing the assignment",
         "Use the prescribed form and information and file in prescribed manner with the Minister on or before the day four years after the province's harmonization date.",quote="four years after the harmonization date"),
    rule("ETA-256.21-8","256.21(8)","256.21","saving","the Crown in right of Canada",
         "The (6) assignment does not bind the Crown. The Minister need not pay the assignee, the Crown incurs no liability to the assignee, and the assignee's rights remain subject to all Crown rights of equitable or statutory set-off.",quote="not binding on Her Majesty in right of Canada",
         overrides=[edge("subjectTo","all equitable and statutory rights of set-off in favour of Her Majesty in right of Canada",
                         "the rights of the assignee are subject to all equitable and statutory rights of set-off in favour of Her Majesty in right of Canada",
                         "256.21(8)(c) preserves Crown set-off against the assignee. The text names the rights without specifying a provision.")]),
    rule("ETA-256.21-9","256.21(9)","256.21","duty","the assignee and assignor",
         "If the assignee under (6) knows or ought to know that the assignor is ineligible or the assignment exceeds the rebate, both owe the full rebate or excess under 264 jointly and severally or solidarily.",quote="the amount assigned exceeds the rebate"),
    rule("ETA-256.21-10","256.21(10)","256.21","power","the Minister",
         "At any time assess the assignee on a (9) amount. Apply sections 296–311 with the necessary modifications.",quote="The Minister may at any time assess an assignee"),
]

transition_gate = [
    "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
    "Ownership and possession under the agreement both transfer on or after July 1, 2006; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
]
transition_base = rate("1/100",var("totalConsideration"))
def adjusted_transition(rebate):
    # A × [0.01 - ((B/A)/7)] on the statutory domain where A is nonzero.
    return sub(transition_base,rate("1/7",rebate))

psb_offset = "Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere."
coop_gate = "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259."
for suffix, provision, condition, amount, quote in [
    ("1","1","A recipient other than a cooperative housing corporation has no input tax credit or other rebate entitlement on this tax.",transition_base,"equal to 1% of the value of the consideration"),
    ("2","2","A recipient other than a cooperative housing corporation is entitled under 256.2(3) for a unit in the complex. Deduct one seventh of its 256.2(3) entitlement for the complex.",adjusted_transition(var("entitlement")),"in respect of any residential unit situated in the complex"),
    ("3","3","A recipient other than a cooperative housing corporation qualifies under section 259 on the tax and has no input credit or further rebate entitlement except this subsection. "+psb_offset,adjusted_transition(var("entitlement")),"is entitled to claim a rebate under section 259"),
    ("4-I","4",coop_gate+" It qualifies under section 259. "+psb_offset,adjusted_transition(var("entitlement")),"if the corporation is entitled to claim a rebate under section 259"),
    ("4-II","4",coop_gate+" It has no section 259 entitlement. It is or reasonably expects to be entitled under 256.2 for a unit, or a share is or will be sold (or can reasonably be expected to be sold) to an individual as their or their 255(1) relation's primary residence with actual or reasonably expected 255 entitlement. Use 36% of the corporation's 165(1) tax as B.",adjusted_transition(rate("36/100",var("taxPaid"))),"36% of the tax paid under subsection 165(1)"),
    ("4-III","4",coop_gate+" Neither (i) nor (ii) applies; use zero for B.",transition_base,"in any other case, zero"),
    ("5","5","The individual qualifies under 254(2). Total consideration includes the complex and any other taxable interest in it on which the individual paid 165(1) tax at 7%. Deduct one seventh of the 254(2) entitlement on the complex.",adjusted_transition(var("entitlement")),"the total of all amounts, each of which is the consideration payable"),
]:
    DATA.append(rule("ETA-256.3-"+suffix,"256.3("+provision+")","256.3","duty","the Minister",
                     "Pay the transitional rebate on the applicable consideration.",
                     conditions=transition_gate+[condition],formula=amount,quote=quote,
                     def_links=["ETA-255-REL","ETA-123-INDIVIDUAL"] if suffix=="4-II" else [],
                     overrides=[edge("subjectTo","256.3(7)","subject to subsection (7)")]))
DATA += [
    rule("ETA-256.3-6","256.3(6)","256.3","applicationGate","the joint recipients",
         "For a supply to two or more individuals apply (5) to all as a group; only the individual who applied under section 254 may apply under (5).",quote="as references to all of those individuals as a group"),
    rule("ETA-256.3-7","256.3(7)","256.3","prohibition","the Minister",
         "Withhold the rebate unless the person files within two years after the day ownership of the complex transfers to that person.",quote="within two years after the day on which ownership of the complex is transferred"),
]

assessed_tax = ["Supply tax became payable in the original claim period. The supplier did not charge it before the end of the last claim period ending within four years after the original period ended.",
                "The supplier gives written notice of the Minister's assessment against the supplier. The recipient pays after the last such period and before including the tax in a claimed section 259 rebate."]
for suffix,kind,actor,action,quote,edges in [
    ("E","applicationGate","the claimant","Treat the tax as becoming payable in the payment period instead of the original period.","in the person’s claim period in which the person pays that tax",[edge("deeming","tax timing shifted from original to payment period","that tax is deemed to have become payable")]),
    ("F-I","permission","the claimant","Claim the incremental rebate attributable to (5.1) in a separate application for the payment period.","be claimed in an application separate",[edge("notwithstanding","259(6)","despite subsection (6)")]),
    ("F-II","prohibition","the Minister","Withhold that incremental portion unless claimed after the fiscal year begins and after the first day in that year with selected public service body, charity or qualifying non-profit status. A registrant must file by the Division V return deadline for the payment period; a nonregistrant must file within one month after that period ends.","within one month after the end of that claim period",[]),
    ("G","applicationGate","the claimant","Apply (5) to the balance of the rebate as if it concerned separate property or a separate service.","as if that remaining portion were in respect of a separate property or service",[]),
]:
    DATA.append(rule("ETA-259-5.1-"+suffix,"259(5.1)","259",kind,actor,action,conditions=assessed_tax,overrides=edges,quote=quote,def_links=["ETA-259-CLAIM"]))
DATA += [
    rule("ETA-259-6","259(6)","259","prohibition","the claimant","File at most one application per claim period, subject to the branch exceptions.",overrides=[edge("exception",t,"Except where subsection (10) or (11) applies") for t in ["259(10)","259(11)"]],quote="shall not make more than one application",def_links=["ETA-259-CLAIM"]),
    rule("ETA-259-6.1","259(6.1)","259","permission","the claimant","Claim an omitted property or service rebate in a subsequent period.",conditions=["No application for any period has claimed it. File within two years after the original Division V return deadline for a registrant or after the day three months after the last day of the original period for a nonregistrant.","From the first day of the original period through the last day of the later period, the claimant neither gains nor loses charity, public institution, qualifying non-profit, designated municipality or any selected public service body (a)–(g) status. Every applicable statutory or regulatory percentage must stay constant if the tax had become payable and been paid each day."],quote="the rebate has not been claimed in any application",def_links=["ETA-259-CLAIM","ETA-259-CHARITY","ETA-259-2","ETA-259-SELECTED","ETA-259-FEDRATE","ETA-259-PROVRATE"]),
    rule("ETA-259-10","259(10)","259","duty","the claimant","A person entitled under (3) or (4), active in separate branches or divisions and authorized under 239(2) to file separate Division V returns for a branch or division must file separately for it and may file at most once per claim period for it.",quote="shall file separate applications under this section",def_links=["ETA-259-CLAIM"]),
    rule("ETA-259-11","259(11)","259","applicationGate","the claimant","For a person entitled under (3) or (4) with activities in separate branches or divisions and no application under 239, apply 239 with activities for commercial activities, section 259 applications for returns, and person for registrant. Once authorized by this route, file at most one application per branch or division per period and file separate Division V returns for the branch or division if Division V returns are required.",quote="section 239 applies to the person as if",def_links=["ETA-259-CLAIM"]),
    rule("ETA-259-12","259(12)","259","permission","the prescribed person","Determine the section 259 rebate according to the prescribed rules.",quote="in accordance with prescribed rules"),
    rule("ETA-259-13","259(13)","259","power","the Minister","If the specified percentage instead of 57.14% increases an approved (3) or (4) municipal rebate for a period, release the increase and identifying information for publication by the Government of Canada. On publication the information loses confidentiality under 295.",quote="release for publication by the Government of Canada",overrides=[edge("notwithstanding","295","despite section 295")],def_links=["ETA-259-MUNI","ETA-259-FEDRATE"]),
]

leased_transition = [
    "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
    "Possession under the agreement passes on or after July 1, 2006. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
    "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
]
for region,divisor in [("PART",115),("OTHER",107)]:
    price_base=rate(f"100/{divisor}",var("buildingPrice"))
    margin=sub(var("possessionValue"),price_base)
    for subsection,paragraph,beneficiary,calc,gate in [
        ("1","E","recipient",sub(rate("1/100",price_base),rate("1/7",var("ordinaryEntitlement"))),"Deduct one seventh of the recipient's 254.1(2) entitlement."),
        ("1","F","builder",sub(rate("1/100",margin),rate("1/7",var("entitlement"))),"The builder has no ITC or rebate on the deemed tax except under this subsection or 256.2(4). Deduct one seventh of any builder's 256.2(4) entitlement."),
        ("2","E","recipient",rate(f"1/{divisor}",var("buildingPrice")),"Use the eligible building price."),
        ("2","F","builder",rate("1/100",margin),"The builder has no ITC or other rebate on the deemed tax except this subsection."),
    ]:
        conditions=leased_transition+[
            "The complex is in a participating province." if region=="PART" else "The complex is outside participating provinces.",
            "The recipient qualifies under 254.1(2)." if subsection=="1" else "The recipient does not qualify under 254.1(2).",
            gate]
        if beneficiary=="builder":
            conditions.append("Value the complex at fair market value at the time of the deemed supply.")
        DATA.append(rule(f"ETA-256.4-{subsection}-{paragraph}-{region}",f"256.4({subsection})({paragraph.lower()})","256.4","duty","the Minister",
                         f"Pay the transitional rebate to the {beneficiary}.",conditions=conditions,formula=calc,def_links=["ETA-123-CONSIDERATION"],
                         overrides=[edge("subjectTo","256.4(4)","subject to subsection (4)")],
                         quote=f"pay a rebate to the {'particular person' if beneficiary=='recipient' else 'builder'} equal to the amount determined by the formula"))
DATA += [
    rule("ETA-256.4-3","256.4(3)","256.4","applicationGate","the joint recipients","Apply (1) or (2) to all individual recipients as a group; under (1)(e) only the individual who applied under 254.1 may apply under (1).",quote="only the individual that applied for the rebate under section 254.1"),
    rule("ETA-256.4-4","256.4(4)","256.4","prohibition","the Minister","Withhold payment unless the application is within two years after the transfer of possession for a nonbuilder, or after the end of the month of the builder's deemed tax payment under (1)(c) or (2)(c) for the builder.",quote="the end of the month in which the tax"),
]
multi_supply = "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit."
multi_transfer = "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%."
agreement_cutoff = "The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006."
for region,divisor in [("PART",115),("OTHER",107)]:
    location="The complex is in a participating province." if region=="PART" else "The complex is outside participating provinces."
    ordinary=rate(f"1/{divisor}",var("buildingPrice"))
    for paragraph in ["F","G"]:
        applies=paragraph=="F"
        DATA.append(rule("ETA-256.5-1-"+paragraph+"-"+region,"256.5(1)("+paragraph.lower()+")","256.5","duty","the Minister",
                         "Pay the purchaser the transitional rebate.",conditions=[multi_supply,"Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after July 1, 2006.",multi_transfer,"If the deemed tax payment is on or after July 1, 2006, the following agreement test applies: "+agreement_cutoff,
                         "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",location,
                         "A 254.1(2) entitlement exists. Deduct one seventh of the section 254.1 entitlement on the complex." if applies else "There is no 254.1(2) entitlement."],
                         formula=sub(ordinary,rate("1/7",var("ordinaryEntitlement"))) if applies else ordinary,def_links=["ETA-123-CONSIDERATION"],
                         overrides=[edge("subjectTo","256.5(3)","subject to subsection (3)")],quote="pay a rebate to the particular person equal to the amount determined by the formula"))
    DATA.append(rule("ETA-256.6-1-"+region,"256.6(1)","256.6","duty","the Minister","Pay the builder one percent of the valuation margin less one seventh of any 256.2(4) entitlement on the same complex or addition.",conditions=[multi_supply,"The land supply is an exempt lease or a supply of that lease by assignment.",multi_transfer,"The deemed supply occurs on or after July 1, 2006.",agreement_cutoff,location,"No ITC or rebate on the deemed tax except this subsection or 256.2(4). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition."],
                     formula=sub(rate("1/100",sub(var("possessionValue"),rate(f"100/{divisor}",var("buildingPrice")))),rate("1/7",var("entitlement"))),
                     overrides=[edge("subjectTo","256.6(2)","subject to subsection (2)")],quote="pay a rebate to the builder equal to the amount determined by the formula"))
DATA += [
    rule("ETA-256.5-2","256.5(2)","256.5","applicationGate","the joint recipients","Apply (1) to all individual recipients as a group. Under (1)(f) only the section 254.1 applicant may claim.",quote="as references to all of those individuals as a group"),
    rule("ETA-256.5-3","256.5(3)","256.5","prohibition","the Minister","Withhold the rebate unless the person files within two years after the day possession of the (1)(b) unit passes to the person.",quote="within two years after the day on which possession of the unit"),
    rule("ETA-256.6-2","256.6(2)","256.6","prohibition","the Minister","Withhold the rebate unless the builder files within two years after the end of the month of the subsection (1) deemed tax payment.",quote="within two years after the end of the month"),
]

psb_priority=[edge("notwithstanding",t,"Despite subsections (3), (4) and (4.1)") for t in ["259(3)","259(4)","259(4.1)"]]
DATA += [
    rule("ETA-259-4.11","259(4.11)","259","prohibition","the Minister","Include amounts only to the extent of intended consumption, use or supply at the relevant time in operating those facilities or conducting activities specified in a section 259 municipal designation.",
         conditions=["The person's sole basis for charity status here is nonprofit operation by a non-profit organization of facilities within Schedule V Part II section 1 health care facility paragraph (c). The person is neither a qualifying nonprofit nor a selected public service body under (1)(a)–(d) of that definition."],
         overrides=psb_priority,def_links=["ETA-259-CHARITY","ETA-259-NPO","ETA-259-2","ETA-259-SELECTED","ETA-259-MUNI"],quote="except to the extent to which the person intended, at the relevant time"),
    rule("ETA-259-4.12","259(4.12)","259","definition","the Act","For (4.11), measure intention at the supply, import or bringing into a participating province for actual supply or import tax; at deemed payment or collection for deemed amounts; at the branch becoming a small supplier division for a 129(7) net-tax addition; and at cessation of registration for a 171(4)(b) addition.",quote="the relevant time is"),
    rule("ETA-259-4.3","259(4.3)","259","duty","the Minister","Retain the ordinary (4.1) amount alone when SOR/91-37 s. 5.4(2.1) excludes (4.3). Otherwise add to the ordinary (4.1) rebate all hypothetical (4)(a) and (b) amounts using federal 0%, provincial 50% and other activities for designated activities in F. Inputs are the ordinary rebate and the sum after these three substitutions.",
         conditions=["For the new harmonized value-added tax system set additionApplies to 0 for a municipality resident in Newfoundland and Labrador. Subsection (4.3) does not apply there. Test municipality status under 123(1) and the activity-limited extension in 259(1), not designation alone. Set additionApplies to 1 only on the applicable (4.3) branch. Supply ordinaryEntitlement under (4.1) and hypotheticalEntitlement as the substituted subtotal under (e).",
                     "A rebate is payable to a Newfoundland-resident selected public service body that is a charity, public institution or qualifying non-profit organization and has other activities.","For a designated municipality other activities are nondesignated activities. For others they are outside local authority duties; operating a public hospital, elementary or secondary school, post-secondary college or technical institute, recognized degree-granting institution or affiliated college or research body; and making ancillary, facility or home medical supplies or operating a qualifying facility for facility supplies."],
         overrides=[edge("notwithstanding","259(4.1)","Despite subsection (4.1)")],def_links=["ETA-259-MUNI","ETA-259-CLAIM","ETA-259-SELECTED","ETA-259-CHARITY","ETA-259-2","ETA-259-ANCILLARY","ETA-259-FACSUP","ETA-259-HOME","ETA-259-2.1"],
         formula=add(var("ordinaryEntitlement"),mul(var("additionApplies"),var("hypotheticalEntitlement"))),quote="the amount of the rebate as otherwise determined under subsection (4.1)"),
    rule("ETA-259-7","259(7)","259","applicationGate","the selected public service body","When property or a service is acquired or imported primarily for consumption, use or supply in another selected body's activities, deem the acquiring body engaged in those activities in calculating its rebate on the non-creditable tax charged for any claim period.",def_links=["ETA-259-SELECTED","ETA-259-NCT","ETA-259-CLAIM"],overrides=[edge("deeming","engagement in the other body’s activities","the body is deemed to be engaged in those activities")],quote="the body is deemed to be engaged in those activities"),
    rule("ETA-259-8","259(8)","259","applicationGate","the claimant","If property or a service is acquired or imported primarily for consumption, use or supply in activities conducted in one selected-body capacity within (1)(a)–(g) of that definition, compute the rebate on the non-creditable tax for a claim period as if the claimant had no other such capacity.",def_links=["ETA-259-SELECTED","ETA-259-NCT","ETA-259-CLAIM"],quote="as if the person were not a selected public service body described in any other"),
    rule("ETA-259-14","259(14)","259","applicationGate","the claimant","If all or substantially all tax included in the non-creditable tax charged on the property or service for the period is incurred in the capacity of a hospital authority, facility operator or external supplier, deem all included tax incurred in fulfilling responsibilities in that capacity.",def_links=["ETA-259-NCT","ETA-259-CLAIM","ETA-259-OP","ETA-259-EXTERNAL"],overrides=[edge("deeming","all included tax incurred in the relevant health-care capacity","the person is deemed to have incurred all of the tax")],quote="the person is deemed to have incurred all of the tax"),
    rule("ETA-259-15","259(15)","259","duty","the claimant","For (4.1) in computing a (3) or (4) rebate, replace the otherwise determined particular amount A by A times (supply-time FMV minus January 1, 2005 FMV) divided by supply-time FMV. This computation stays in prose because the denominator is a variable.",
         conditions=["The claimant is a hospital authority, facility operator or external supplier. Under (4.1)(b) it must calculate a hypothetical (4)(a) formula amount for its specified property supply, and C measures intended consumption, use or supply at that time in specified activities."],overrides=psb_priority,def_links=["ETA-259-OP","ETA-259-EXTERNAL","ETA-259-SPECSUP","ETA-259-ACTIVITIES"],quote="the fair market value of the property on January 1, 2005"),
]

# Keep the source quotient visible where cancellation would extend its domain.
for record in DATA:
    rid = record["id"]
    has_quotient = (rid.startswith("ETA-256.3-") and rid.split("-")[-1] in {"2","3","I","II","III","5"}
                    or rid.startswith("ETA-256.4-1-") or rid.startswith("ETA-256.5-1-F-")
                    or rid.startswith("ETA-256.6-1-"))
    if has_quotient:
        record["statement"] += " The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For the builder in 256.4(1)(f) read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there."

transition_definitions = {
    "ETA-256.3-1": ['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
    "ETA-256.3-2": ['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
    "ETA-256.3-3": ['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
    "ETA-256.3-4-I": ['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
    "ETA-256.3-4-II": ['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
    "ETA-256.3-4-III": ['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
    "ETA-256.3-5": ['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
    "ETA-256.4-1-E-PART": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.4-2-E-PART": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.4-2-F-PART": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.4-1-E-OTHER": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.4-2-E-OTHER": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.4-2-F-OTHER": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.5-1-F-PART": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.5-1-G-PART": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.6-1-PART": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.5-1-F-OTHER": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.5-1-G-OTHER": ['ETA-123-PARTICIPATING-PROV'],
    "ETA-256.6-1-OTHER": ['ETA-123-PARTICIPATING-PROV'],
}
for record in DATA:
    record["defLinks"].extend(transition_definitions.get(record["id"], []))

# Transitional rebates following the January 2008 rate reduction.
DATA += [
    rule("ETA-256.7-1", "256.7(1)", "256.7", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.3(1). Pay the transitional rebate on the applicable consideration.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
             "A recipient other than a cooperative housing corporation has no input tax credit or other rebate entitlement on this tax apart from this rebate and 256.3(1).",
         ],
         overrides=[edge("subjectTo","256.7(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=rate("1/100",var("totalConsideration")),
         quote="equal to 1% of the value of the consideration"),
    rule("ETA-256.7-2", "256.7(2)", "256.7", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.3(2). Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
             "A recipient other than a cooperative housing corporation is entitled under 256.2(3) for a unit in the complex. Deduct one seventh of its 256.2(3) entitlement for the complex.",
         ],
         overrides=[edge("subjectTo","256.7(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/7",var("entitlement"))),
         quote="in respect of any residential unit situated in the complex"),
    rule("ETA-256.7-3", "256.7(3)", "256.7", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.3(3). Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
             "A recipient other than a cooperative housing corporation qualifies under section 259 on the tax and has no input credit or further rebate entitlement except this subsection and 256.3(3). Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere.",
         ],
         overrides=[edge("subjectTo","256.7(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/7",var("entitlement"))),
         quote="is entitled to claim a rebate under section 259"),
    rule("ETA-256.7-4-I", "256.7(4)", "256.7", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.3(4). Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
             "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, 256.3(4), section 256.2 or section 259. It qualifies under section 259. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere.",
         ],
         overrides=[edge("subjectTo","256.7(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/7",var("entitlement"))),
         quote="if the corporation is entitled to claim a rebate under section 259"),
    rule("ETA-256.7-4-II", "256.7(4)", "256.7", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.3(4). Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
             "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, 256.3(4), section 256.2 or section 259. It has no section 259 entitlement. It is or reasonably expects to be entitled under 256.2 for a unit, or a share is or will be sold (or can reasonably be expected to be sold) to an individual as their or their 255(1) relation's primary residence with actual or reasonably expected 255 entitlement. Use 36% of the corporation's 165(1) tax as B.",
         ],
         overrides=[edge("subjectTo","256.7(7)","subject to subsection (7)")],
         def_links=['ETA-255-REL', 'ETA-123-INDIVIDUAL', 'ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/7",rate("36/100",var("taxPaid")))),
         quote="36% of the tax paid under subsection 165(1)"),
    rule("ETA-256.7-4-III", "256.7(4)", "256.7", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.3(4). Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
             "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, 256.3(4), section 256.2 or section 259. Neither (i) nor (ii) applies; use zero for B.",
         ],
         overrides=[edge("subjectTo","256.7(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=rate("1/100",var("totalConsideration")),
         quote="in any other case, zero"),
    rule("ETA-256.7-5", "256.7(5)", "256.7", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.3(5). Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into on or before May 2, 2006.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 7% on that supply has been paid.",
             "The individual qualifies under 254(2). Total consideration includes the complex and any other taxable interest in it on which the individual paid 165(1) tax at 7%. Deduct one seventh of the 254(2) entitlement on the complex.",
         ],
         overrides=[edge("subjectTo","256.7(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/7",var("entitlement"))),
         quote="the total of all amounts, each of which is the consideration payable"),
    rule("ETA-256.7-6", "256.7(6)", "256.7", "applicationGate", "the joint recipients",
         "For a supply to two or more individuals apply (5) to all as a group; only the individual who applied under section 254 may apply under (5).",
         quote="as references to all of those individuals as a group"),
    rule("ETA-256.7-7", "256.7(7)", "256.7", "prohibition", "the Minister",
         "Withhold the rebate unless the person files within two years after the day ownership of the complex transfers to that person.",
         quote="within two years after the day on which ownership of the complex is transferred"),
    rule("ETA-256.71-1-E-PART", "256.71(1)(e)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the recipient. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient qualifies under 254.1(2).",
             "Deduct one seventh of the recipient's 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",rate("100/115",var("buildingPrice"))),rate("1/7",var("ordinaryEntitlement"))),
         quote="in addition to the rebate payable under subsection 256.4(1)"),
    rule("ETA-256.71-1-F-PART", "256.71(1)(f)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the builder. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For this builder computation read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient qualifies under 254.1(2).",
             "The builder has no ITC or rebate on the deemed tax except under this subsection, 256.2(4) or 256.4(1). Deduct one seventh of any builder's 256.2(4) entitlement.",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/115",var("buildingPrice")))),rate("1/7",var("entitlement"))),
         quote="in addition to the rebate payable under subsection 256.4(1)"),
    rule("ETA-256.71-2-E-PART", "256.71(2)(e)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the recipient.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient does not qualify under 254.1(2).",
             "Use the eligible building price.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/115",var("buildingPrice")),
         quote="in addition to the rebate payable under subsection 256.4(2)"),
    rule("ETA-256.71-2-F-PART", "256.71(2)(f)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the builder.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient does not qualify under 254.1(2).",
             "The builder has no ITC or other rebate on the deemed tax except this subsection and 256.4(2).",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/100",sub(var("possessionValue"),rate("100/115",var("buildingPrice")))),
         quote="in addition to the rebate payable under subsection 256.4(2)"),
    rule("ETA-256.71-1-E-OTHER", "256.71(1)(e)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the recipient. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient qualifies under 254.1(2).",
             "Deduct one seventh of the recipient's 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",rate("100/107",var("buildingPrice"))),rate("1/7",var("ordinaryEntitlement"))),
         quote="in addition to the rebate payable under subsection 256.4(1)"),
    rule("ETA-256.71-1-F-OTHER", "256.71(1)(f)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(1). Pay the transitional rebate to the builder. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. For this builder computation read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient qualifies under 254.1(2).",
             "The builder has no ITC or rebate on the deemed tax except under this subsection, 256.2(4) or 256.4(1). Deduct one seventh of any builder's 256.2(4) entitlement.",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/107",var("buildingPrice")))),rate("1/7",var("entitlement"))),
         quote="in addition to the rebate payable under subsection 256.4(1)"),
    rule("ETA-256.71-2-E-OTHER", "256.71(2)(e)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the recipient.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient does not qualify under 254.1(2).",
             "Use the eligible building price.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/107",var("buildingPrice")),
         quote="in addition to the rebate payable under subsection 256.4(2)"),
    rule("ETA-256.71-2-F-OTHER", "256.71(2)(f)", "256.71", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.4(2). Pay the transitional rebate to the builder.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into by May 2, 2006, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 7%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient does not qualify under 254.1(2).",
             "The builder has no ITC or other rebate on the deemed tax except this subsection and 256.4(2).",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.71(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/100",sub(var("possessionValue"),rate("100/107",var("buildingPrice")))),
         quote="in addition to the rebate payable under subsection 256.4(2)"),
    rule("ETA-256.71-3", "256.71(3)", "256.71", "applicationGate", "the joint recipients",
         "Apply (1) or (2) to all individual recipients as a group; under (1)(e) only the individual who applied under 254.1 may apply under (1).",
         quote="only the individual that applied for the rebate under section 254.1"),
    rule("ETA-256.71-4", "256.71(4)", "256.71", "prohibition", "the Minister",
         "Withhold payment unless the application is within two years after the transfer of possession for a nonbuilder, or after the end of the month of the builder's deemed tax payment under (1)(c) or (2)(c) for the builder.",
         quote="the end of the month in which the tax"),
    rule("ETA-256.72-1-F-PART", "256.72(1)(f)", "256.72", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is in a participating province.",
             "A 254.1(2) entitlement exists. Deduct one seventh of the section 254.1 entitlement on the complex.",
         ],
         overrides=[edge("subjectTo","256.72(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/115",var("buildingPrice")),rate("1/7",var("ordinaryEntitlement"))),
         quote="in addition to the rebate payable under subsection 256.5(1)"),
    rule("ETA-256.72-1-G-PART", "256.72(1)(g)", "256.72", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is in a participating province.",
             "There is no 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.72(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/115",var("buildingPrice")),
         quote="in addition to the rebate payable under subsection 256.5(1)"),
    rule("ETA-256.72-1-F-OTHER", "256.72(1)(f)", "256.72", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is outside participating provinces.",
             "A 254.1(2) entitlement exists. Deduct one seventh of the section 254.1 entitlement on the complex.",
         ],
         overrides=[edge("subjectTo","256.72(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/107",var("buildingPrice")),rate("1/7",var("ordinaryEntitlement"))),
         quote="in addition to the rebate payable under subsection 256.5(1)"),
    rule("ETA-256.72-1-G-OTHER", "256.72(1)(g)", "256.72", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.5(1). Pay the purchaser the transitional rebate.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is outside participating provinces.",
             "There is no 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.72(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/107",var("buildingPrice")),
         quote="in addition to the rebate payable under subsection 256.5(1)"),
    rule("ETA-256.72-2", "256.72(2)", "256.72", "applicationGate", "the joint recipients",
         "Apply (1) to all individual recipients as a group. Under (1)(f) only the section 254.1 applicant may claim.",
         quote="as references to all of those individuals as a group"),
    rule("ETA-256.72-3", "256.72(3)", "256.72", "prohibition", "the Minister",
         "Withhold the rebate unless the person files within two years after the day possession of the (1)(b) unit passes to the person.",
         quote="within two years after the day on which possession of the unit"),
    rule("ETA-256.73-1-PART", "256.73(1)", "256.73", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.6(1). Pay the builder one percent of the valuation margin less one seventh of any 256.2(4) entitlement on the same complex or addition. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "The land supply is an exempt lease or a supply of that lease by assignment.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%.",
             "The deemed supply occurs on or after January 1, 2008.",
             "The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006.",
             "The complex is in a participating province.",
             "No ITC or rebate on the deemed tax except this subsection, 256.2(4) or 256.6(1). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition.",
         ],
         overrides=[edge("subjectTo","256.73(2)","subject to subsection (2)")],
         def_links=['ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/115",var("buildingPrice")))),rate("1/7",var("entitlement"))),
         quote="in addition to the rebate payable under subsection 256.6(1)"),
    rule("ETA-256.73-1-OTHER", "256.73(1)", "256.73", "duty", "the Minister",
         "This amount is in addition to the rebate payable under 256.6(1). Pay the builder one percent of the valuation margin less one seventh of any 256.2(4) entitlement on the same complex or addition. The typed computation simplifies A × [0.01 − ((B/A)/7)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "The land supply is an exempt lease or a supply of that lease by assignment.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 7%.",
             "The deemed supply occurs on or after January 1, 2008.",
             "The builder contracted with the recipient by May 2, 2006, or contracted by that date with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before July 1, 2006.",
             "The complex is outside participating provinces.",
             "No ITC or rebate on the deemed tax except this subsection, 256.2(4) or 256.6(1). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition.",
         ],
         overrides=[edge("subjectTo","256.73(2)","subject to subsection (2)")],
         def_links=['ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/107",var("buildingPrice")))),rate("1/7",var("entitlement"))),
         quote="in addition to the rebate payable under subsection 256.6(1)"),
    rule("ETA-256.73-2", "256.73(2)", "256.73", "prohibition", "the Minister",
         "Withhold the rebate unless the builder files within two years after the end of the month of the subsection (1) deemed tax payment.",
         quote="within two years after the end of the month"),
    rule("ETA-256.74-1", "256.74(1)", "256.74", "duty", "the Minister",
         "Pay the transitional rebate on the applicable consideration.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid.",
             "A recipient other than a cooperative housing corporation has no input tax credit or other rebate entitlement on this tax.",
         ],
         overrides=[edge("subjectTo","256.74(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=rate("1/100",var("totalConsideration")),
         quote="equal to 1% of the value of the consideration"),
    rule("ETA-256.74-2", "256.74(2)", "256.74", "duty", "the Minister",
         "Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid.",
             "A recipient other than a cooperative housing corporation is entitled under 256.2(3) for a unit in the complex. Deduct one sixth of its 256.2(3) entitlement for the complex.",
         ],
         overrides=[edge("subjectTo","256.74(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/6",var("entitlement"))),
         quote="in respect of any residential unit situated in the complex"),
    rule("ETA-256.74-3", "256.74(3)", "256.74", "duty", "the Minister",
         "Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid.",
             "A recipient other than a cooperative housing corporation qualifies under section 259 on the tax and has no input credit or further rebate entitlement except this subsection. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere.",
         ],
         overrides=[edge("subjectTo","256.74(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/6",var("entitlement"))),
         quote="is entitled to claim a rebate under section 259"),
    rule("ETA-256.74-4-I", "256.74(4)", "256.74", "duty", "the Minister",
         "Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid.",
             "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. It qualifies under section 259. Use the section 259 entitlement absent any 165(2) tax payable or paid in a participating province, and actual section 259 entitlement elsewhere.",
         ],
         overrides=[edge("subjectTo","256.74(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/6",var("entitlement"))),
         quote="if the corporation is entitled to claim a rebate under section 259"),
    rule("ETA-256.74-4-II", "256.74(4)", "256.74", "duty", "the Minister",
         "Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid.",
             "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. It has no section 259 entitlement. It is or reasonably expects to be entitled under 256.2 for a unit, or a share is or will be sold (or can reasonably be expected to be sold) to an individual as their or their 255(1) relation's primary residence with actual or reasonably expected 255 entitlement. Use 36% of the corporation's 165(1) tax as B.",
         ],
         overrides=[edge("subjectTo","256.74(7)","subject to subsection (7)")],
         def_links=['ETA-255-REL', 'ETA-123-INDIVIDUAL', 'ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/6",rate("36/100",var("taxPaid")))),
         quote="36% of the tax paid under subsection 165(1)"),
    rule("ETA-256.74-4-III", "256.74(4)", "256.74", "duty", "the Minister",
         "Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid.",
             "The cooperative housing corporation has no input tax credit or rebate entitlement on this tax except under this subsection, section 256.2 or section 259. Neither (i) nor (ii) applies; use zero for B.",
         ],
         overrides=[edge("subjectTo","256.74(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=rate("1/100",var("totalConsideration")),
         quote="in any other case, zero"),
    rule("ETA-256.74-5", "256.74(5)", "256.74", "duty", "the Minister",
         "Pay the transitional rebate on the applicable consideration. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "The recipient buys a residential complex from another person by taxable sale under a purchase and sale agreement evidenced in writing, entered into after May 2, 2006 and on or before October 30, 2007.",
             "Ownership and possession under the agreement both transfer on or after January 1, 2008; all subsection 165(1) tax calculated at 6% on that supply has been paid.",
             "The individual qualifies under 254(2). Total consideration includes the complex and any other taxable interest in it on which the individual paid 165(1) tax at 6%. Deduct one sixth of the 254(2) entitlement on the complex.",
         ],
         overrides=[edge("subjectTo","256.74(7)","subject to subsection (7)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-MINISTER', 'ETA-123-RECIPIENT', 'ETA-123-RES-COMPLEX', 'ETA-123-SALE', 'ETA-123-SUPPLY', 'ETA-123-TAX', 'ETA-123-TAXABLE-SUPPLY'],
         formula=sub(rate("1/100",var("totalConsideration")),rate("1/6",var("entitlement"))),
         quote="the total of all amounts, each of which is the consideration payable"),
    rule("ETA-256.74-6", "256.74(6)", "256.74", "applicationGate", "the joint recipients",
         "For a supply to two or more individuals apply (5) to all as a group; only the individual who applied under section 254 may apply under (5).",
         quote="as references to all of those individuals as a group"),
    rule("ETA-256.74-7", "256.74(7)", "256.74", "prohibition", "the Minister",
         "Withhold the rebate unless the person files within two years after the day ownership of the complex transfers to that person.",
         quote="within two years after the day on which ownership of the complex is transferred"),
    rule("ETA-256.75-1-E-PART", "256.75(1)(e)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the recipient. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient qualifies under 254.1(2).",
             "Deduct one sixth of the recipient's 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",rate("100/114",var("buildingPrice"))),rate("1/6",var("ordinaryEntitlement"))),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.75-1-F-PART", "256.75(1)(f)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the builder. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. For this builder computation read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient qualifies under 254.1(2).",
             "The builder has no ITC or rebate on the deemed tax except under this subsection or 256.2(4). Deduct one sixth of any builder's 256.2(4) entitlement.",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/114",var("buildingPrice")))),rate("1/6",var("entitlement"))),
         quote="pay a rebate to the builder equal to the amount determined by the formula"),
    rule("ETA-256.75-2-E-PART", "256.75(2)(e)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the recipient.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient does not qualify under 254.1(2).",
             "Use the eligible building price.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/114",var("buildingPrice")),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.75-2-F-PART", "256.75(2)(f)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the builder.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is in a participating province.",
             "The recipient does not qualify under 254.1(2).",
             "The builder has no ITC or other rebate on the deemed tax except this subsection.",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/100",sub(var("possessionValue"),rate("100/114",var("buildingPrice")))),
         quote="pay a rebate to the builder equal to the amount determined by the formula"),
    rule("ETA-256.75-1-E-OTHER", "256.75(1)(e)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the recipient. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient qualifies under 254.1(2).",
             "Deduct one sixth of the recipient's 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",rate("100/106",var("buildingPrice"))),rate("1/6",var("ordinaryEntitlement"))),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.75-1-F-OTHER", "256.75(1)(f)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the builder. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. For this builder computation read E−F for A and G for B. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient qualifies under 254.1(2).",
             "The builder has no ITC or rebate on the deemed tax except under this subsection or 256.2(4). Deduct one sixth of any builder's 256.2(4) entitlement.",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/106",var("buildingPrice")))),rate("1/6",var("entitlement"))),
         quote="pay a rebate to the builder equal to the amount determined by the formula"),
    rule("ETA-256.75-2-E-OTHER", "256.75(2)(e)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the recipient.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient does not qualify under 254.1(2).",
             "Use the eligible building price.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/106",var("buildingPrice")),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.75-2-F-OTHER", "256.75(2)(f)", "256.75", "duty", "the Minister",
         "Pay the transitional rebate to the builder.",
         conditions=[
             "Under a written-evidenced agreement with the builder entered into after May 2, 2006 and by October 30, 2007, the recipient receives an exempt land lease or exempt assignment and an exempt sale of the building or part containing the unit in a single unit residential complex or residential condominium unit.",
             "Possession under the agreement passes on or after January 1, 2008. Giving possession triggers the builder's deemed 191(1) supply and receipt and deemed payment of 165(1) tax at 6%.",
             "Building price totals consideration payable to the builder for the sale of the building, relevant part or other structure forming part of the complex; exclude amounts reasonably regarded as land rent or consideration for an option to purchase the land.",
             "The complex is outside participating provinces.",
             "The recipient does not qualify under 254.1(2).",
             "The builder has no ITC or other rebate on the deemed tax except this subsection.",
             "Value the complex at fair market value at the time of the deemed supply.",
         ],
         overrides=[edge("subjectTo","256.75(4)","subject to subsection (4)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/100",sub(var("possessionValue"),rate("100/106",var("buildingPrice")))),
         quote="pay a rebate to the builder equal to the amount determined by the formula"),
    rule("ETA-256.75-3", "256.75(3)", "256.75", "applicationGate", "the joint recipients",
         "Apply (1) or (2) to all individual recipients as a group; under (1)(e) only the individual who applied under 254.1 may apply under (1).",
         quote="only the individual that applied for the rebate under section 254.1"),
    rule("ETA-256.75-4", "256.75(4)", "256.75", "prohibition", "the Minister",
         "Withhold payment unless the application is within two years after the transfer of possession for a nonbuilder, or after the end of the month of the builder's deemed tax payment under (1)(c) or (2)(c) for the builder.",
         quote="the end of the month in which the tax"),
    rule("ETA-256.76-1-F-PART", "256.76(1)(f)", "256.76", "duty", "the Minister",
         "Pay the purchaser the transitional rebate. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is in a participating province.",
             "A 254.1(2) entitlement exists. Deduct one sixth of the section 254.1 entitlement on the complex.",
         ],
         overrides=[edge("subjectTo","256.76(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/114",var("buildingPrice")),rate("1/6",var("ordinaryEntitlement"))),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.76-1-G-PART", "256.76(1)(g)", "256.76", "duty", "the Minister",
         "Pay the purchaser the transitional rebate.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is in a participating province.",
             "There is no 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.76(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/114",var("buildingPrice")),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.76-1-F-OTHER", "256.76(1)(f)", "256.76", "duty", "the Minister",
         "Pay the purchaser the transitional rebate. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is outside participating provinces.",
             "A 254.1(2) entitlement exists. Deduct one sixth of the section 254.1 entitlement on the complex.",
         ],
         overrides=[edge("subjectTo","256.76(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/106",var("buildingPrice")),rate("1/6",var("ordinaryEntitlement"))),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.76-1-G-OTHER", "256.76(1)(g)", "256.76", "duty", "the Minister",
         "Pay the purchaser the transitional rebate.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "Both the land lease or assignment and the building sale are exempt. Possession of the unit passes to the recipient under the agreement on or after January 1, 2008.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%.",
             "If the deemed tax payment is on or after January 1, 2008, the following agreement test applies: The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008.",
             "Building price totals consideration payable to the builder for the building, relevant part or other structure of the complex or addition, excluding reasonably attributable land rent or land purchase option consideration.",
             "The complex is outside participating provinces.",
             "There is no 254.1(2) entitlement.",
         ],
         overrides=[edge("subjectTo","256.76(3)","subject to subsection (3)")],
         def_links=['ETA-123-CONSIDERATION', 'ETA-123-PARTICIPATING-PROV'],
         formula=rate("1/106",var("buildingPrice")),
         quote="pay a rebate to the particular person equal to the amount determined by the formula"),
    rule("ETA-256.76-2", "256.76(2)", "256.76", "applicationGate", "the joint recipients",
         "Apply (1) to all individual recipients as a group. Under (1)(f) only the section 254.1 applicant may claim.",
         quote="as references to all of those individuals as a group"),
    rule("ETA-256.76-3", "256.76(3)", "256.76", "prohibition", "the Minister",
         "Withhold the rebate unless the person files within two years after the day possession of the (1)(b) unit passes to the person.",
         quote="within two years after the day on which possession of the unit"),
    rule("ETA-256.77-1-PART", "256.77(1)", "256.77", "duty", "the Minister",
         "Pay the builder one percent of the valuation margin less one sixth of any 256.2(4) entitlement on the same complex or addition. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "The land supply is an exempt lease or a supply of that lease by assignment.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%.",
             "The deemed supply occurs on or after January 1, 2008.",
             "The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008.",
             "The complex is in a participating province.",
             "No ITC or rebate on the deemed tax except this subsection or 256.2(4). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition.",
         ],
         overrides=[edge("subjectTo","256.77(2)","subject to subsection (2)")],
         def_links=['ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/114",var("buildingPrice")))),rate("1/6",var("entitlement"))),
         quote="pay a rebate to the builder equal to the amount determined by the formula"),
    rule("ETA-256.77-1-OTHER", "256.77(1)", "256.77", "duty", "the Minister",
         "Pay the builder one percent of the valuation margin less one sixth of any 256.2(4) entitlement on the same complex or addition. The typed computation simplifies A × [0.01 − ((B/A)/6)] on its nonzero-base domain. At zero base the statutory quotient is undefined; the simplified expression supplies no statutory result there.",
         conditions=[
             "There is a written-evidenced agreement with a builder concerning a complex other than a single unit residential complex or residential condominium unit, or an addition. The recipient acquires the land lease or assignment and the exempt sale of the building or part containing the unit.",
             "The land supply is an exempt lease or a supply of that lease by assignment.",
             "Giving the recipient possession or giving another person possession of a unit under a like agreement results in the builder's deemed 191(3) or (4) supply and receipt of the complex or addition, with 165(1) tax deemed paid at 6%.",
             "The deemed supply occurs on or after January 1, 2008.",
             "The builder contracted with the recipient after May 2, 2006 and by October 30, 2007, or contracted in that same interval with another person under a qualifying agreement for a unit in the deemed supply which was not terminated before January 1, 2008.",
             "The complex is outside participating provinces.",
             "No ITC or rebate on the deemed tax except this subsection or 256.2(4). Use FMV at deemed supply time and total building or other structure sale consideration payable to the builder by all purchasers in the deemed complex or addition.",
         ],
         overrides=[edge("subjectTo","256.77(2)","subject to subsection (2)")],
         def_links=['ETA-123-PARTICIPATING-PROV'],
         formula=sub(rate("1/100",sub(var("possessionValue"),rate("100/106",var("buildingPrice")))),rate("1/6",var("entitlement"))),
         quote="pay a rebate to the builder equal to the amount determined by the formula"),
    rule("ETA-256.77-2", "256.77(2)", "256.77", "prohibition", "the Minister",
         "Withhold the rebate unless the builder files within two years after the end of the month of the subsection (1) deemed tax payment.",
         quote="within two years after the end of the month"),
]

VARS.update({"basicContent","saleTax","eligibleTax","pensionAmount","employerShares","certifiedPrice","applicableRate","attributedValue","customsCharges"})
for section, scope, tax_basis, targets in [
    ("257","A nonregistrant sells real property by taxable supply.","Ignore sections 167 and 167.11 in determining sale tax.",["257(1.1)","257(2)"]),
    ("257.1","A nonregistrant municipality or section 259 designated municipality sells capital personal property by taxable supply. For a designated municipality require designated municipal property.","Ignore section 167 in determining sale tax.",["257.1(2)"]),
]:
    words="subject to subsections (1.1) and (2)" if section=="257" else "subject to subsection (2)"
    DATA.extend([
        rule("ETA-"+section+"-1",section+"(1)",section,"duty","the Minister","Pay the lesser of the property's basic tax content at supply and the actual or hypothetical sale tax.",conditions=[scope,tax_basis],formula=lesser(var("basicContent"),var("saleTax")),overrides=[edge("subjectTo",t,words) for t in targets],quote="pay a rebate to the person equal to the lesser of"),
        rule("ETA-"+section+"-2",section+"(2)",section,"prohibition","the Minister","Withhold payment unless the person files within two years after the day consideration became due or was paid before it became due.",quote="consideration for the supply became due or was paid without having become due"),
        rule("ETA-"+section+"-3",section+"(3)",section,"applicationGate","the debtor","Where a creditor exercises a federal, provincial or debt-security-agreement right to cause a supply of the property in satisfaction of all or part of a debt or obligation, and the debtor has a redemption right under that authority, withhold the rebate until the right expires unexercised. For an entitled debtor, deem consideration due for (2) on expiry.",quote="the time limit for redeeming the property expires",overrides=[edge("deeming","date consideration becomes due for the filing deadline","consideration for the supply is deemed")]),
    ])
DATA += [
    rule("ETA-257-LIMIT","257(1.1)","257","prohibition","the Minister","For a non-arm's-length sale under (1) by a public sector body, cap the rebate at the lesser of A and (A/B) times C. A is basic tax content at supply; B recomputes it without B in paragraph (a) or K in paragraph (b) of the 123(1) definition. C is the actual or hypothetical tax disregarding section 167 alone. The variable-denominator computation stays in prose.",quote="the rebate under subsection (1) shall not exceed the lesser of"),
    rule("ETA-258-PLAN","258(1)","258","definition","the Act","A legal aid plan for this section is administered under provincial government authority.",quote="administered under the authority of the government of a province"),
    rule("ETA-258-2-A","258(2)(a)","258","duty","the Minister","Pay the administrator of a provincial legal aid plan the tax payable on a taxable supply of legal services under a legal aid plan when the administrator pays tax on that supply.",def_links=["ETA-258-PLAN"],formula=var("eligibleTax"),quote="equal to the amount of tax payable by the person"),
    rule("ETA-258-2-B","258(2)(b)","258","prohibition","the plan administrator","The administrator paying that legal-services tax has no other rebate for tax on the same supply.",def_links=["ETA-258-PLAN"],quote="shall not be entitled to any other rebate"),
    rule("ETA-258-3","258(3)","258","prohibition","the Minister","Require filing within four years after the end of the reporting period in which tax became payable.",quote="within four years after the end of the reporting period"),
    rule("ETA-258.1-VEHICLE","258.1(1)","258.1","definition","the Act","A qualifying motor vehicle has a device designed exclusively to help place an uncollapsed wheelchair in it, or an auxiliary driving control facilitating driving by an individual with a disability.",quote="without having to collapse the wheelchair"),
    rule("ETA-258.1-2","258.1(2)","258.1","duty","the Minister","For a registrant's taxable sale of a qualifying motor vehicle, pay the recipient the tax calculated on the certified price portion.",conditions=["Recipient paid all tax and applies within four years after the first day any tax on the supply becomes payable.","Supplier identifies in writing to the recipient the price reasonably attributable to incorporated features or adaptations for wheelchair use or transport, or an auxiliary control facilitating disabled driving."],formula=mul(var("certifiedPrice"),var("applicableRate")),def_links=["ETA-258.1-VEHICLE"],quote="tax calculated on the certified amount of the purchase price"),
    rule("ETA-258.1-3","258.1(3)","258.1","permission","the registrant","On a taxable sale of a qualifying vehicle for which tax is paid or payable, pay or credit the recipient's hypothetical (2) entitlement assuming full tax payment and a proper application, if the recipient submits the claim to the registrant within four years after any tax first became payable.",def_links=["ETA-258.1-VEHICLE"],quote="may pay to or credit in favour of the recipient"),
    rule("ETA-258.1-4","258.1(4)(a)","258.1","duty","the registrant",
         "Transmit the application to the Minister with the registrant’s Division V return for the reporting period in which the registrant paid or credited an amount on account of the rebate to or in favour of the recipient.",
         conditions=["The recipient submits its subsection (2) rebate application to the registrant in the circumstances of subsection (3)."],
         quote="the registrant shall transmit the application to the Minister"),
    rule("ETA-258.1-4-B","258.1(4)(b)","258.1","prohibition","the Minister",
         "No interest under subsection 297(4) is payable on this rebate.",
         conditions=["The recipient submits its subsection (2) rebate application to the registrant in the circumstances of subsection (3)."],
         overrides=[edge("exception","297(4)","interest under subsection 297(4) is not payable")],
         quote="interest under subsection 297(4) is not payable in respect of the rebate",
         def_links="ETA-123-MINISTER ETA-123-RECIPIENT ETA-123-REGISTRANT".split()),
    rule("ETA-258.1-4-C","258.1(4)(c)","258.1","prohibition","the recipient",
         "The recipient may claim no input tax credit for the tax to which the rebate amount paid or credited by the registrant relates.",
         conditions=["The recipient submits its subsection (2) rebate application to the registrant in the circumstances of subsection (3)."],
         quote="the recipient is not entitled to claim any input tax credit in respect of the tax",
         def_links=["ETA-123-RECIPIENT","ETA-123-REGISTRANT","ETA-123-TAX"]),
    rule("ETA-258.1-5","258.1(5)","258.1","duty","the registrant and the recipient","If the registrant paid or credited under (3) knowing or having reason to know of ineligibility or overpayment, both owe the full amount or excess to the Receiver General under 264 jointly and severally or solidarily.",quote="jointly and severally or solidarily liable"),
]
modification_conditions=["The owner acquires a service performed on their vehicle outside Canada or a participating province, specially equipping or adapting it for wheelchair use or transport or fitting auxiliary driving controls to facilitate driving by an individual with a disability.","After the service, the owner imports the vehicle or brings it into that province, pays all the tax payable and files within four years after the import or entry."]
DATA += [
    rule("ETA-258.2-D","258.2(d)","258.2","duty","the Minister","On import pay the Division III tax calculated on the portion of section 215 value attributable to the service and other property supplied in conjunction with and because of it, plus customs duties and taxes calculated on that portion under the Customs Tariff, Special Import Measures Act or another customs law.",conditions=modification_conditions,formula=mul(var("applicableRate"),add(var("attributedValue"),var("customsCharges"))),quote="that portion of the total tax payable under Division III"),
    rule("ETA-258.2-E","258.2(e)","258.2","duty","the Minister","On provincial entry pay Division IV.1 tax calculated on the service and related nonvehicle property's attributable value included in the value to which that province's tax rate applies.",conditions=modification_conditions,formula=mul(var("applicableRate"),var("attributedValue")),quote="that portion of the total tax payable under Division IV.1"),
]
DATA += [
    rule("ETA-259.1-BOOK","259.1(1)","259.1","definition","the Act","Exclude items consisting of or principally comprising newspapers; nonsubscription periodicals or those with over 5% advertising space; brochures, pamphlets, sales catalogues, price lists, advertising, warranty booklets, owner manuals, books primarily for writing, colouring books, books primarily for drawing or inserting or affixing items, cut-out or press-out books, event programs, agendas, calendars, syllabuses, timetables, directories, chart or street/road-map collections, rate books, blueprint/pattern/stencil collections, prescribed property, collections of or items similar to these exclusions. The directory/chart/map exclusion preserves guidebooks and atlases containing maps other than street or road maps.",quote="the main component of which is"),
    rule("ETA-259.1-PERSON","259.1(1)","259.1","definition","the Act","Include municipalities, school authorities, universities, and operators of publicly funded postsecondary colleges or technical institutes receiving governmental or municipal funding to assist ongoing educational services to the public and primarily providing vocational, technical or general instruction. Include charities, public institutions and qualifying nonprofits operating public lending libraries, and prescribed charities or qualifying nonprofits primarily promoting literacy.",def_links=["ETA-259-2"],quote="the primary purpose of which is the promotion of literacy"),
    rule("ETA-259.1-PROPERTY","259.1(1)","259.1","definition","the Act","Include a printed book or its update, an audio recording all or substantially all of which reads a printed book aloud, or printed scripture of any religion, bound or unbound.",def_links=["ETA-259.1-BOOK"],quote="a bound or unbound printed version of scripture"),
    rule("ETA-259.1-2","259.1(2)","259.1","duty","the Minister","Pay the specified person the 165(1) or 212 tax becoming payable in the claim period on acquiring or importing specified property. Test status on the last day of the period or its fiscal year. Exclude purchases/imports for sale or for transferring ownership in supplying other property or services. For a paragraph (f) literacy body those exclusions apply only when the sale or other supply is for consideration.",def_links=["ETA-259.1-PERSON","ETA-259.1-PROPERTY","ETA-259-CLAIM"],overrides=[edge("subjectTo","259.1(3)","subject to subsection (3)")],formula=var("eligibleTax"),quote="equal to the amount of tax under subsection 165(1) or section 212"),
    rule("ETA-259.1-3","259.1(3)","259.1","prohibition","the Minister","Require filing within four years after the end of the claim period in which tax became payable.",def_links=["ETA-259-CLAIM"],quote="within four years after the end of the claim period"),
    rule("ETA-259.1-4","259.1(4)","259.1","prohibition","the claimant","File at most one application per claim period except under (5).",overrides=[edge("exception","259.1(5)","Except where subsection (5) applies")],quote="not make more than one application"),
    rule("ETA-259.1-5","259.1(5)","259.1","duty","the claimant","An entitled person operating through separate branches or divisions and required by 259(10) to apply separately for a branch or division must also apply separately for it here, at most once per claim period.",quote="shall file separate applications under this section"),
    rule("ETA-259.2-LEGION","259.2(1)","259.2","definition","the Act","Legion entity means Dominion Command and any provincial command or branch of the Royal Canadian Legion.",quote="the Dominion Command or any provincial command or branch"),
    rule("ETA-259.2-2","259.2(2)","259.2","duty","the Minister","Pay a Legion entity the tax that became payable, or was paid before becoming payable, during its claim period on acquiring, importing or bringing a poppy or wreath into a participating province. The province restriction attaches to bringing in.",def_links=["ETA-259.2-LEGION","ETA-259-CLAIM"],overrides=[edge("subjectTo","259.2(3)","subject to subsection (3)")],formula=var("eligibleTax"),quote="property that is a poppy or wreath"),
    rule("ETA-259.2-3","259.2(3)","259.2","prohibition","the Minister","Require the entity to apply within four years after the final day of the claim period containing the tax event.",quote="within four years after the last day of the claim period"),
    rule("ETA-259.2-4","259.2(4)","259.2","prohibition","the Legion entity","Apply at most once for rebates under this section in each claim period.",quote="must not make more than one application"),
    rule("ETA-260-1","260(1)","260","duty","the Minister","Pay the full tax paid on the supply to the charity or public institution that received the supply of property or service, paid that tax and exported the property or service.",formula=var("taxPaid"),overrides=[edge("subjectTo","260(2)","subject to subsection (2)")],quote="equal to the amount of tax paid in respect of the supply"),
    rule("ETA-260-2","260(2)","260","prohibition","the Minister","Require filing within four years after the end of the claimant's fiscal year in which the supply tax became payable.",quote="within four years after the end of the fiscal year"),
    rule("ETA-261-1","261(1)","261","duty","the Minister","Return an amount paid as, on account of, or taken into account as Part IX tax, net tax, penalty, interest or another obligation when it was neither payable nor remittable by the payer, whether paid by mistake or otherwise.",formula=var("paidOrApplied"),overrides=[edge("subjectTo",t,"subject to subsections (2) to (3)") for t in ("261(2)","261(2.1)","261(3)")],quote="whether the amount was paid by mistake or otherwise"),
    rule("ETA-261-2","261(2)","261","prohibition","the Minister","Exclude to the extent an amount entered a reporting period's tax or net tax assessed under 296, was itself assessed under 296, qualifies for rebate under 215.1(1)/(2) or 216(6), or qualifies for a Customs Act 69, 73, 74 or 76 refund by reason of 215.1(3) or 216(7).",quote="to the extent that"),
    rule("ETA-261-2.1","261(2.1)","261","prohibition","the Minister","For an emission allowance supply require payment to the Receiver General or the existence of prescribed circumstances or satisfaction of prescribed conditions.",quote="the person paid the amount to the Receiver General"),
    rule("ETA-261-3","261(3)","261","prohibition","the Minister","Require filing within two years after the day the claimant paid or remitted the amount.",quote="within two years after the day the amount was paid or remitted"),
    rule("ETA-261-4","261(4)","261","prohibition","the claimant","Apply no more than once in any calendar month, subject to the branch rules.",overrides=[edge("subjectTo",t,"Subject to subsections (5) and (6)") for t in ("261(5)","261(6)")],quote="in any calendar month"),
    rule("ETA-261.01-2","261.01(2)","261.01","duty","the Minister","For a pension entity qualifying on the final day of its claim period, pay its pension rebate amount less the sum of employer shares. For each (5) election multiply the employer's amount for A there by its elected percentage. For each (6) election take the amount under (6)(a). The formula accepts the resulting aggregate and the pension rebate amount as inputs.",formula=excess(var("pensionAmount"),var("employerShares")),quote="the pension rebate amount of the pension entity"),
    rule("ETA-261.01-3","261.01(3)","261.01","prohibition","the Minister","Require an application within two years after the Division V return deadline for the claim period for a pension entity that is a registrant, or after the last day of the period for another entity.",quote="the pension entity files an application for the rebate within two years"),
    rule("ETA-261.01-4","261.01(4)","261.01","prohibition","the pension entity","Apply no more than once for a (2) rebate for the same claim period, subject to the separate-claim rule in (3.2).",quote="shall not make more than one application"),
]
for section,provision,eligibility in [
    ("261.1","261.1(1)","A Canadian resident buys tangible personal property (excluding 252(1)(a) or (c) property), a mobile home or a floating home by sale in a participating province and removes it to another province within thirty days after delivery."),
    ("261.2","261.2","A resident of a participating province pays 212.1(2) tax on 212.1(2)(b) property imported elsewhere in Canada for consumption or use exclusively in a province other than the home participating province."),
    ("261.3","261.3(1)","A Canadian resident receives a supply in a participating province of intangible personal property or a service acquired for consumption, use or supply wholly or partly outside that province."),
    ("261.31","261.31(2)","Tax under 165(2), 212.1, 218.1 or Division IV.1 is payable by a 149(1)(a)(vi) or (ix) listed financial institution other than a selected listed financial institution, or by a prescribed person."),
]:
    DATA.append(rule("ETA-"+section+"-REBATE",provision,section,"duty","the Minister","Pay the prescribed amount if the prescribed conditions are met.",conditions=[eligibility],def_links=["ETA-123-PRESCRIBED","ETA-123-TAX"],overrides=[edge("subjectTo","261.4","subject to section 261.4")],formula=var("prescribedAmount"),quote="equal to the amount determined in prescribed manner"))
DATA += [
    rule("ETA-261.1-2","261.1(2)","261.1","applicationGate","the claimant","Exclude the period the person holds the property in storage after delivery in the participating province when counting the thirty days to removal.",quote="the period during which the person holds the property in storage"),
    rule("ETA-261.4-1","261.4(1)","261.4","prohibition","the Minister","For 261.1 require filing within one year after removal; for 261.2 to 261.31 require filing within one year after tax became payable. Require any prescribed circumstances. An individual cannot have another application under this section in the same calendar quarter unless this is a prescribed application. Others cannot have another in the same calendar month.",quote="within one year after"),
    rule("ETA-261.4-2","261.4(2)","261.4","prohibition","the Minister","Deny rebates under 261.1 through 261.3 on tax paid or payable by a listed financial institution within 149(1)(a)(vi) or (ix).",quote="under any of sections 261.1 to 261.3"),
]

VARS.update({"eligibleBase","pensionRate","provincialPension","electedShare","allocationShare","recoveryRate","separateExcess"})
vehicle_entry=["A qualifying motor vehicle is sold outside Canada or a participating province. The supplier identifies in writing the price portion reasonably attributable to features or adaptations for wheelchair use/transport or auxiliary controls assisting driving by a person with a disability.","The recipient imports the vehicle or brings it into the participating province, pays all corresponding tax, and applies within four years after that entry."]
for letter,base,statement in [
    ("F",add(var("attributedValue"),var("customsCharges")),"For importation, pay Division III tax on the certified price included in section 215 value plus duties and taxes on that portion under the Customs Tariff, Special Import Measures Act or other customs law."),
    ("G",var("attributedValue"),"For provincial entry, pay Division IV.1 tax on the certified price included in the value subject to the provincial rate."),
]:
    DATA.append(rule("ETA-258.1-6-"+letter,"258.1(6)("+letter.lower()+")","258.1","duty","the Minister",statement,conditions=vehicle_entry,formula=mul(var("applicableRate"),base),def_links=["ETA-258.1-VEHICLE"],quote="that portion of the total tax payable under Division "+("III" if letter=="F" else "IV.1")))
DATA += [
    rule("ETA-258.1-7","258.1(7)","258.1","applicationGate","the supplier and recipient","For a registrant's written agreement after April 3, 1998 for taxable lease of a then-qualifying vehicle, exclude from lease tax under that agreement or a variation/renewal the supplier's written, reasonably attributable price for wheelchair or auxiliary disability driving adaptations. If the recipient later exercises a purchase option under any such agreement, deem the vehicle qualifying then for (2) and (6).",def_links=["ETA-258.1-VEHICLE"],overrides=[edge("deeming","qualifying vehicle status when the purchase option is exercised","the vehicle is deemed")],quote="after April 3, 1998"),
    rule("ETA-261-5","261(5)","261","permission","the claimant","An entitled person active through separate branches or divisions and authorized under 239(2) to file separate Division V returns for a branch or division may apply separately for it, at most once per calendar month.",quote="the person may file separate applications"),
    rule("ETA-261-6","261(6)","261","applicationGate","the claimant","For an entitled person active in separate branches or divisions who has not applied under 239, apply 239 with activities for commercial activities, section 261 applications for returns, and person for registrant. If authorized through that route, make at most one application per branch or division per calendar month.",quote="applications under section 261"),
    rule("ETA-261.31-3","261.31(3)","261.31","permission","the insurer and its segregated fund","Jointly elect in prescribed form with prescribed information for the insurer to pay or credit the fund's (2) rebates on supplies by that insurer to the fund.",quote="may elect, in prescribed form containing prescribed information"),
    rule("ETA-261.31-4","261.31(4)","261.31","duty","the insurer and fund","File the election with the Minister in prescribed manner no later than the day the insurer files its Division V return for a reporting period in which it pays or credits the fund a (2) rebate.",quote="on or before the day the insurer files a return"),
    rule("ETA-261.31-5","261.31(5)","261.31","permission","the insurer","Pay or credit the fund its hypothetical (2) entitlement assuming compliance with 261.4 on a taxable supply by the insurer to the fund. Require a filed election effective when tax becomes payable and the fund's prescribed application with prescribed information delivered to the insurer within one year after that day.",quote="if the segregated fund complied with section 261.4"),
    rule("ETA-261.31-6","261.31(6)(a)","261.31","duty","the insurer",
         "Transmit the application to the Minister with the insurer’s Division V return for the insurer’s reporting period in which the rebate was paid or credited to the segregated fund.",
         conditions=["The insurer’s segregated fund submits its subsection (2) rebate application to the insurer in the circumstances of subsection (5)."],
         quote="the insurer shall transmit the application to the Minister"),
    rule("ETA-261.31-6-B","261.31(6)(b)","261.31","prohibition","the Minister",
         "No interest under subsection 297(4) is payable on this rebate.",
         conditions=["The insurer’s segregated fund submits its subsection (2) rebate application to the insurer in the circumstances of subsection (5)."],
         overrides=[edge("exception","297(4)","interest under subsection 297(4) is not payable")],
         quote="interest under subsection 297(4) is not payable in respect of the rebate",
         def_links="ETA-123-MINISTER ETA-123-DEF-SEGREGATED-FUND ETA-123-DEF-INSURER".split()),
    rule("ETA-261.31-7","261.31(7)","261.31","duty","the insurer and its fund","If the insurer deducts the credited or paid amount under 234(5) for a reporting period knowing or having reason to know of ineligibility or excess, both owe the full amount or excess to the Receiver General under 264 jointly and severally or solidarily.",quote="the insurer and the segregated fund are jointly and severally"),
]
def pension(suffix, ref, kind, actor, text, quote, **fields):
    return rule("ETA-261.01-"+suffix,"261.01("+ref+")","261.01",kind,actor,text,quote=quote,**fields)

for suffix,meaning,quote in [
    ("ACTIVE","Use the definition of active member in Income Tax Regulations 8500(1).","has the meaning assigned by subsection 8500(1)"),
    ("CLAIM","Apply the 259(1) definition of claim period here.","claim period has the meaning assigned by subsection 259(1)"),
    ("EMPLOYER-CONTRIB","An employer contribution is a contribution to a pension plan deductible by the employer under Income Tax Act 20(1)(q).","may be deducted by the employer"),
    ("EMPLOYEE-CONTRIB","An employee PRPP contribution is deductible by the employee under Income Tax Act 60(i) and remitted by the employer to the plan administrator under a contract covering all employees or a class.","is remitted by the employer"),
    ("QUAL-EMPLOYER","A qualifying employer is a participating employer that is a registrant. If employer contributions were made in the preceding calendar year it must have contributed then; otherwise it must have employed at least one active member then.","was the employer of one or more active members"),
    ("QUAL","A qualifying entity's plan must pass both tests: listed financial institutions contributed less than 10% of employer contributions in the last preceding calendar year with employer contributions, and they cannot reasonably be expected to contribute 10% or more in the next calendar year when contributions are required.","listed financial institutions made 10% or more"),
    ("NONQUAL","A non-qualifying pension entity is a pension entity other than a qualifying pension entity.","is not a qualifying pension entity"),
    ("RECOVERABLE","Recoverable tax is tax included in the period's ITC, reasonably regarded as recovered or recoverable by rebate, refund or remission under another ETA section or Act of Parliament, or reasonably included in an adjustment, refund or credit for which the person received a 232(3) credit note or issued a debit note.","has obtained or is entitled to obtain a rebate, refund or remission"),
    ("ELIGIBLE","Exclude recoverable tax. Include tax due or paid before due in the claim period on pension-plan property or service supplies, imports or provincial entries for plan consumption, use or supply. Exclude deemed payment except 191, tax at a time of 259 entitlement, 165(1) or 191 residential complex/addition/land tax eligible under 256.2 then or on payment, and 165(2), 212.1, 218.1 or Division IV.1 amounts for a selected listed institution throughout the period. Separately include tax deemed paid in the period by 172.1 or 172.2.","other than a recoverable amount in respect of the claim period"),
    ("RECOVERY","Fiscal-year recovery is the lesser of 100% and (ITCs for reporting periods in year plus 259 entitlements for claim periods in year) divided by tax due or paid before due in year. If a selected listed institution at any time in year, restrict every component to 165(1), 212, 218 and 218.01 tax. Variable division stays in prose.","the lesser of"),
]:
    DATA.append(pension(suffix,"1","definition","the Act",meaning,quote))
pension_base="B totals paragraph (a) eligible tax plus H. On a timely (3) application H totals amounts indicated under (3.1) and paragraph (b) eligible tax included in separate claims under (3.2)(a); on a timely (9) election H is the (10)(c) total; otherwise H is zero."
DATA += [
    pension("AMOUNT","1","definition","the Act","Pension rebate amount equals A times B. A is 33% for a registered plan. For a PRPP with employer or employee PRPP contributions in the last calendar year ending by period end, A is 33% of the ratio of employer contributions plus those employers' employees' PRPP contributions to all contributions. If neither type was made but future employer contributions are reasonably expected, use projected sums for the first such future year on the same basis. Otherwise A is zero. The PRPP ratios stay in prose.", "33% × (C/D)",conditions=[pension_base],formula=mul(var("pensionRate"),var("eligibleBase")),def_links=["ETA-261.01-ELIGIBLE","ETA-261.01-EMPLOYER-CONTRIB","ETA-261.01-EMPLOYEE-CONTRIB"]),
    pension("PROV","1","definition","the Act","A selected listed institution throughout the period sums, over participating provinces, pension rebate amount times its 225.2(2) C percentage for the taxation year in which the fiscal year ends times the provincial tax rate divided by the 165(1) rate. Otherwise zero. The rate quotient stays in prose.","the total of all amounts, each of which is determined for a participating province"),
    pension("3.1","3.1","duty","the pension entity","Show the total paragraph (b) eligible amounts elected into the pension rebate amount, excluding amounts separately claimed under (3.2)(a).","the pension entity elects to include"),
    pension("3.2-A","3.2","permission","the pension entity","For eligible tax deemed paid under 172.1(8.01)(b)(i) or deemed payable under 172.11, separately claim the (2) portion for the excess amount after the beginning of the fiscal year containing the period and by the Division V return deadline if the pension entity is a registrant, otherwise by period end.","despite subsection (4)",overrides=[edge("notwithstanding","261.01(4)","despite subsection (4)")]),
    pension("3.2-B","3.2","permission","the pension entity","Separately elect under (5) or (6) for the excess portion as distinct from the remainder if the separate excess application complies with (a) and the corresponding election is filed at the same time.","the particular election is filed at the same time"),
    pension("EXCESS","3.3","definition","the Act","For (3.2) and (3.3), the excess for the particular deemed tax is the hypothetical pension rebate amount if that tax were the only eligible amount for the period.","the only eligible amount of the pension entity"),
    pension("REMAINDER","3.3","definition","the Act","For (3.2) and (3.3) subtract from the pension rebate amount all excess amounts for which a separate (3.2)(a) claim was made.","remaining pension rebate amount",formula=excess(var("pensionAmount"),var("separateExcess")),def_links=["ETA-261.01-EXCESS"]),
]
joint_pension="The pension entity qualifies on the claim period's final day and elects jointly for that period with every qualifying employer for the calendar year containing that day."
employer_allocation="In the calendar year preceding the year of the final day, if employer contributions were made, use this employer's contributions plus its employees' PRPP contributions (the latter only if it contributed), divided by all employer contributions for a registered plan or all contributions for a PRPP. Otherwise if any qualifying employer employed an active member that year, divide this employer's number of employees who were active members by the sum of those counts for all qualifying employers. Otherwise use zero. The variable quotients stay in prose."
deduction_period="Deduct in computing net tax for the reporting period containing the day of filing the election with the Minister."
all_amounts=add(var("pensionAmount"),var("provincialPension"))
mixed_share=mul(var("electedShare"),var("allocationShare"))
DATA += [
    pension("5","5","permission","each qualifying employer","Deduct the sum of the pension and provincial pension rebate amounts multiplied by the employer's elected percentage.","the percentage specified for the qualifying employer in the election",conditions=[joint_pension,"Each qualifying employer was engaged exclusively in commercial activities throughout the claim period.",deduction_period],formula=mul(all_amounts,var("electedShare"))),
    pension("6-A","6","definition","the Act","Each employer's shared portion equals pension rebate amount times elected percentage times its contribution or membership allocation.","a “shared portion”",conditions=[joint_pension,"At least one qualifying employer was not engaged exclusively in commercial activities throughout the period.",employer_allocation],formula=mul(var("pensionAmount"),mixed_share)),
    pension("6-B","6","permission","each qualifying employer","Under the joint mixed-activity election, add to the employer's (6)(a) shared portion the provincial pension amount times its elected percentage times its (6)(a) allocation. Multiply the sum by its tax recovery rate for the fiscal year ending on or before period end.","the tax recovery rate of the qualifying employer",conditions=[joint_pension,"At least one qualifying employer was not exclusively commercial throughout the period.",deduction_period,employer_allocation],formula=mul(mul(all_amounts,mixed_share),var("recoveryRate"))),
    pension("7","7","definition","the Act","For (5)/(6) an employer that is a financial institution at any point in the claim period must have all activities commercial throughout that period. Another employer must have all or substantially all activities commercial.","all or substantially all of the activities"),
    pension("8","8","duty","the pension entity","Make the joint (5)/(6) election in prescribed form with prescribed information. File it with the Minister in prescribed manner with the (2) claim, within two years after the Division V deadline for a registrant or last claim-period day for another entity. State each elected percentage. Under (5) the combined percentages cannot exceed 100%; under (6) each employer's percentage cannot exceed 100%.","the total of which for all qualifying employers shall not exceed 100%"),
    pension("9","9","permission","each qualifying employer","On the entity's nonqualifying status at period end and joint election with all qualifying employers for the calendar year of that day, deduct the combined pension and provincial pension rebate amounts times the employer's allocation times its recovery rate for the fiscal year ending on or before period end. No elected percentage factor applies.","a non-qualifying pension entity on the last day",conditions=[employer_allocation,deduction_period],formula=mul(mul(all_amounts,var("allocationShare")),var("recoveryRate"))),
    pension("10","10","duty","the pension entity","Use prescribed form and information for the (9) election, file with the Minister in prescribed manner within two years after the Division V claim-period return deadline if the pension entity is a registrant, otherwise after period end. Indicate the total paragraph (b) eligible amounts elected into the pension rebate amount.","the pension entity elects to include in the determination"),
    pension("11","11","prohibition","the pension entity","File at most one (9) election for a claim period.","Not more than one election under subsection (9)"),
    pension("12","12","duty","the qualifying employer and pension entity","Where the employer deducted under (5), (6)(b) or (9) and either party knew or ought to have known the employer was ineligible or overclaimed, both owe the full amount or excess to the Receiver General jointly and severally or solidarily.","either the qualifying employer or the pension entity"),
]
for section in ("259.1","259.2"):
    DATA.append(rule("ETA-"+section+"-CLAIM",section+"(1)",section,"definition","the Act","Use the claim period assigned by 259(1) for this section.",def_links=["ETA-259-CLAIM"],quote="claim period has the " + ("meaning assigned by subsection 259(1)" if section=="259.1" else "same meaning as in subsection 259(1)")))
DATA.append(rule("ETA-259.1-NPO","259.1(1)","259.1","definition","the Act","Use the qualifying non-profit organization definition in 259(2).",def_links=["ETA-259-2"],quote="qualifying non-profit organization has the meaning assigned by subsection 259(2)"))
pension_dependencies={
    "CLAIM":["ETA-259-CLAIM"],"ELIGIBLE":["RECOVERABLE","CLAIM"],"NONQUAL":["QUAL"],"QUAL":["EMPLOYER-CONTRIB"],"QUAL-EMPLOYER":["EMPLOYER-CONTRIB","ACTIVE"],
    "AMOUNT":["CLAIM"],"PROV":["AMOUNT","CLAIM"],"RECOVERY":["CLAIM"],"2":["QUAL","AMOUNT","CLAIM","QUAL-EMPLOYER"],"3":["CLAIM"],"4":["CLAIM"],
    "3.1":["ELIGIBLE","AMOUNT"],"3.2-A":["EXCESS","REMAINDER","ELIGIBLE"],"3.2-B":["EXCESS","REMAINDER","ELIGIBLE"],"EXCESS":["ELIGIBLE","AMOUNT"],"REMAINDER":["AMOUNT"],
    "5":["AMOUNT","PROV","QUAL-EMPLOYER","QUAL","7"],"6-A":["AMOUNT","QUAL","QUAL-EMPLOYER","ACTIVE","EMPLOYEE-CONTRIB","EMPLOYER-CONTRIB","7"],
    "6-B":["PROV","RECOVERY","6-A","QUAL-EMPLOYER","7"],"7":["QUAL-EMPLOYER","CLAIM"],"8":["QUAL-EMPLOYER","CLAIM"],"9":["NONQUAL","QUAL-EMPLOYER","AMOUNT","PROV","ACTIVE","RECOVERY","EMPLOYER-CONTRIB","EMPLOYEE-CONTRIB"],"10":["ELIGIBLE","AMOUNT","CLAIM"],"11":["CLAIM"],"12":["QUAL-EMPLOYER"],
}
for row in DATA:
    if row["id"].startswith("ETA-261.01-"):
        for term in pension_dependencies.get(row["id"].removeprefix("ETA-261.01-"),[]):
            row["defLinks"].append(term if term.startswith("ETA-") else "ETA-261.01-"+term)
# These terms govern the named transactions, deadlines and parties.
additional_scope_links = {
    "ETA-257-1": "MINISTER PERSON PROPERTY REAL-PROPERTY REGISTRANT SALE SUPPLY TAX TAXABLE-SUPPLY",
    "ETA-257.1-1": "MINISTER PERSON PROPERTY PERSONAL-PROPERTY CAPITAL-PROPERTY REGISTRANT SALE SUPPLY TAX TAXABLE-SUPPLY",
    "ETA-257-2":"CONSIDERATION REAL-PROPERTY SALE SUPPLY PERSON","ETA-257.1-2":"CONSIDERATION SUPPLY PERSON",
    "ETA-258-2-A":"MINISTER PERSON PROVINCE SERVICE SUPPLY TAX TAXABLE-SUPPLY","ETA-258-2-B":"PERSON TAX SUPPLY","ETA-258-3":"PERSON TAX REPORTING-PERIOD",
    "ETA-258.1-2":"CONSIDERATION INDIVIDUAL MINISTER RECIPIENT REGISTRANT SALE SUPPLIER SUPPLY TAX TAXABLE-SUPPLY",
    "ETA-259.1-2":"CONSIDERATION MINISTER PERSON PROPERTY SALE SERVICE SUPPLY TAX","ETA-259.2-2":"MINISTER PARTICIPATING-PROV PROPERTY TAX",
    "ETA-260-1":"MINISTER RECIPIENT PROPERTY SERVICE SUPPLY TAX","ETA-260-2":"PERSON SUPPLY TAX",
    "ETA-261.4-1":"INDIVIDUAL MONTH PARTICIPATING-PROV PERSON PRESCRIBED PROPERTY TAX",
    "ETA-261.01-5":"MINISTER REPORTING-PERIOD TAX","ETA-261.01-6-B":"MINISTER REPORTING-PERIOD TAX",
    "ETA-261.01-9":"MINISTER REPORTING-PERIOD TAX",
}
for row in DATA:
    for suffix in additional_scope_links.get(row["id"],"").split():
        target="ETA-123-"+suffix
        if target not in row["defLinks"]:
            row["defLinks"].append(target)
    if row["id"]=="ETA-261.1-2":
        row["overrides"].append(edge("exception","261.1(1)","shall not be taken into account"))

VARS.update({"grossContent","excludedContent","valueRatio","federalSlfiTax","provincialAllocation","provinceRate"})
content_links=["ETA-123-PROPERTY","ETA-123-IMPROVEMENT","ETA-123-PARTICIPATING-PROV","ETA-123-TAX","ETA-123-CONSIDERATION","ETA-123-CAPITAL-PROPERTY"]
skip_167="Disregard 153(4) and 167, and disregard 167.11 only for property acquired under a qualifying-supply agreement that was not the supplier's capital property immediately before acquisition. Also disregard exclusive commercial consumption, use or supply for the specified hypothetical taxes."
recovery_ledger="Exclude exempt tax under another Act or law, and otherwise unexcluded 165(2) or 212.1 tax payable or hypothetically payable while a selected listed financial institution. For actual acquisition/entry and improvement tax include recoveries available by rebate, refund, remission or otherwise, including those available on exclusive noncommercial use. For hypothetical tax include the recoveries that would be available if payable and acquired for exclusively noncommercial activities. Exclude ITCs and amounts already counted under the exemption or SLFI limbs from the recovery limbs."
content_formula=mul(sub(var("grossContent"),var("excludedContent")),lesser(lit(1),var("valueRatio")))
DATA += [
    rule("ETA-123-BASIC-A","123(1)","123","definition","the Act","Except where the provincial-entry branch applies, basic tax content is (A minus B) times the lesser of one and H/I. H is current fair market value. I totals the last supply consideration or section 215 import value plus subsequent acquired or imported improvement values (consideration, or 215 or 220.05(1), 220.06(1), 220.07(3) for imports or provincial entries). The typed formula takes the actual ratio as an input; division at I=0 has no statutory result stated here.",
         conditions=["A(i) and (ii) count actual tax payable on last acquisition or import and subsequent improvements acquired, imported or brought into a participating province. A(iii) counts hypothetical section 165 tax on last acquisition and subsequent acquired improvements. A(iv) counts hypothetical 218, 218.1 or Division IV.1 tax on last acquisition/import and subsequent improvements but for exclusive commercial activities. A(v) adds each applicable SLFI adjustment.",skip_167,"B(i) and (ii) address A(i)–(iv); B(iii) actual recovery addresses A(i)–(ii); B(iv) hypothetical recovery addresses A(iii)–(iv). "+recovery_ledger],
         def_links=content_links,formula=content_formula,quote="except where paragraph (b) applies, the amount determined by the formula"),
    rule("ETA-123-BASIC-B","123(1)","123","definition","the Act","When property was brought from another province for consumption, use or supply in the participating province and 220.05 tax was required or would have been required but for exclusive commercial activities or exemption under another law, use (J minus K) times the lesser of one and Q/R. Q is current FMV. R totals entry value under 220.05(1), 220.06(1) or 220.07(3) and subsequent acquired/imported improvements valued at consideration or, for imported or provincially entered improvements, under 215 or the named provincial provisions. The typed ratio input requires a defined Q/R.",
         conditions=["J(i) is paragraph (a) content immediately before entry. J(ii) is actual 220.05 entry tax, (iii) actual subsequent improvement tax, (iv) hypothetical 165 tax on improvements acquired after entry, (v) hypothetical 220.05 entry tax and 218, 218.1 or Division IV.1 subsequent improvement tax but for exclusive commercial activities, and (vi) the applicable SLFI adjustments.",skip_167,"K(i) and (ii) address J(ii)–(v); K(iii) addresses actual J(ii)–(iii) and K(iv) hypothetical J(iv)–(v). "+recovery_ledger],
         formula=content_formula,def_links=content_links+["ETA-123-BASIC-A"],quote="the basic tax content of the property, determined under paragraph (a), immediately before"),
    rule("ETA-123-FISCAL-YEAR","123(1)","123","definition","the Act","Use the period determined under 244.1 if it applies. Otherwise use the period elected under 244 if that election is in effect; otherwise use the person's taxation year.",def_links=["ETA-123-PERSON"],quote="the period that the person elected to be the fiscal year"),
]
for suffix,denominator,when in [
    ("SEVEN",7,"The amount is or would be included in element A of 225.2(2) for an SLFI reporting period ending before July 1, 2006."),
    ("SIX",6,"The amount is included, or would be included if the tax became payable, in element A of 225.2(2) for an SLFI reporting period ending after June 30, 2006 and before January 1, 2008."),
    ("FIVE",5,"Every other case, including a period in either historical window when the amount is neither included nor hypothetically included in element A."),
]:
    DATA.append(rule("ETA-123-BASIC-SLFI-"+suffix,"123(1)","123","definition","the Act",
                     "Compute each A(v) or J(vi) adjustment as the relevant federal tax times the person's 225.2(2) percentage for the province for the taxation year including the actual or hypothetical tax event times the provincial tax rate divided by the applicable federal denominator.",
                     conditions=[when,"D is non-exempt 165(1), 212 or 218 tax from A(i)–(iii) payable or hypothetically payable while the person was an SLFI. M is the corresponding J(iii) or (iv) tax payable or hypothetically payable after entry while an SLFI."],
                     formula=rate(f"100/{denominator}",mul(var("federalSlfiTax"),mul(var("provincialAllocation"),var("provinceRate")))),
                     quote={"SEVEN":"ends before July 1, 2006","SIX":"ends after June 30, 2006, but before January 1, 2008","FIVE":"5%, in any other case"}[suffix]))
for entry in DATA:
    rid=entry["id"]
    if rid in {"ETA-257-1","ETA-257.1-1","ETA-257-LIMIT","ETA-256.2-CONTENT"}:
        entry["defLinks"].extend(["ETA-123-BASIC-A","ETA-123-BASIC-B"])
    if rid in {"ETA-123-BASIC-A","ETA-123-BASIC-B"}:
        entry["defLinks"].extend("ETA-123-BASIC-SLFI-"+suffix for suffix in ["SEVEN","SIX","FIVE"])
    if rid in {"ETA-259-2","ETA-253-2","ETA-259-FUNDING","ETA-259-3-GENERAL","ETA-259-3-PRESCRIBED","ETA-259-CLAIM","ETA-259-4-A","ETA-259-4-B","ETA-259-4-B-PRESC","ETA-259-5","ETA-259-MEDFUND","ETA-259-QUALFUND","ETA-259-2.1","ETA-259-5.1-F-II","ETA-259.1-2","ETA-260-2","ETA-261.01-PROV","ETA-261.01-3.2-A","ETA-261.01-6-B","ETA-261.01-9","ETA-261.01-RECOVERY"}:
        entry["defLinks"].append("ETA-123-FISCAL-YEAR")

DATA += [
    rule("ETA-123-TAXATION-YEAR","123(1)","123","definition","the Act","Use the ITA taxation year for an ITA taxpayer other than an unincorporated person exempt under ITA 149(1) from Part I tax on all or part of taxable income. For a partnership under ITA 249.1(1)(b)(ii), use the business fiscal period under 249.1(1). Otherwise determine the ITA taxation year as if the person were a corporation other than a professional corporation as defined in ITA 248(1).",quote="the period that would be the taxation year of the person"),
    rule("ETA-123-FINANCIAL","123(1)","123","definition","the Act","At the relevant time apply the financial institution test under section 149.",quote="at that time a financial institution under section 149"),
    rule("ETA-123-LISTED","123(1)","123","definition","the Act","Listed financial institutions are the persons identified by 149(1)(a).",quote="listed financial institution means a person referred to in paragraph 149(1)(a)",def_links=["ETA-149-LISTED"]),
    rule("ETA-149-LISTED","149(1)(a)","149","definition","the Act","Classes at any time in the particular year are banks; corporations authorized under federal or provincial law to offer public trustee services in Canada; principal-business traders, dealers, brokers or salespersons in money or financial instruments; credit unions; insurers or persons principally insuring under insurance policies; insurer segregated funds; CDIC; persons principally lending money, purchasing debt securities or both; investment plans; section 158 service providers; and corporations deemed financial institutions under 151.",quote="a segregated fund of an insurer"),
    rule("ETA-123-SELECTED-LISTED","123(1)","123","definition","the Act","At the relevant time require listed financial institution status and selected status under 225.2(1).",quote="a selected listed financial institution under subsection 225.2(1)",def_links=["ETA-123-LISTED","ETA-225.2-SELECTED"]),
    rule("ETA-225.2-SELECTED","225.2(1)","225.2","definition","the Act","For Part IX require a listed financial institution in classes 149(1)(a)(i)–(x) during the taxation year in which the fiscal year ends, and prescribed financial institution status throughout the reporting period in that fiscal year. Class (xi) alone does not meet the first limb.",quote="a prescribed financial institution throughout the reporting period",def_links=["ETA-123-LISTED","ETA-123-PRESCRIBED","ETA-123-REPORTING-PERIOD","ETA-123-TAXATION-YEAR"]),
    rule("ETA-167.11-BANK","167.11(1)","167.11","definition","the Act","For this section authorized foreign bank takes its meaning from Bank Act section 2.",quote="authorized foreign bank has the meaning assigned by section 2"),
    rule("ETA-167.11-BRANCH","167.11(1)","167.11","definition","the Act","For this section use paragraph (b) of the definition of branch in Bank Act section 2.",quote="a branch as defined in paragraph (b) of the definition"),
    rule("ETA-167.11-SUPPLY","167.11(1)","167.11","definition","the Act","The property or service supply is made in Canada under an agreement other than one between a registered supplier and unregistered recipient at signing. Supplier is a Canadian-resident corporation related to the recipient. Supply must follow June 27, 1999 and precede the statutory cutoff.",
         conditions=["If the Superintendent makes a Bank Act 534(1) order for the recipient after royal assent of the enacting Act but before its first anniversary, the cutoff is one year after the order; otherwise one year after assent.","Recipient is a nonresident authorized foreign bank or has applied to the Superintendent for a Bank Act 524(1) order to become one. It acquires for consumption, use or supply to establish and commence its Canadian business as such a bank at its foreign bank branch."],
         quote="qualifying supply means a supply of property or a service",def_links=["ETA-167.11-BANK","ETA-167.11-BRANCH","ETA-123-REGISTRANT","ETA-123-RECIPIENT","ETA-123-SUPPLIER","ETA-123-PROPERTY","ETA-123-SERVICE","ETA-123-SUPPLY","ETA-123-NON-RESIDENT"]),
    rule("ETA-244-ELECTED","244(1)","244","permission","the person","If its taxation year differs from the calendar year, elect calendar fiscal years effective on the first day of a calendar year.",quote="effective on the first day of a calendar year",def_links=["ETA-123-TAXATION-YEAR"]),
    rule("ETA-244-PERIOD","244(2)","244","permission","the individual or trust","If the taxation year differs from the ITA fiscal period of a business carried on by the individual or trust or its partnership, elect that fiscal period as the fiscal year starting on the first day of one of those periods.",quote="effective on the first day of one of those fiscal periods",def_links=["ETA-123-TAXATION-YEAR"]),
    rule("ETA-244-REVOKE","244(3)","244","permission","the electing person","Revoke effective on the first day of a taxation year beginning more than one year after the election became effective.",quote="begins more than one year after the day the election became effective",def_links=["ETA-123-TAXATION-YEAR"]),
    rule("ETA-244-FILE","244(4)","244","duty","the electing or revoking person","Use prescribed form and prescribed information, specify the effective date and file with the Minister no later than that day.",quote="specify the day the election or revocation is to become effective"),
    rule("ETA-244.1-START","244.1(1)","244.1","definition","the Act","For a 149(1)(a)(vi) or (ix) institution selected-listed throughout the particular reporting period but not throughout the preceding period, end the fiscal year on December 31 of the calendar year in which it began. At the start of the following January 1, calendar fiscal years begin and any 244 election ends.",def_links=["ETA-123-SELECTED-LISTED","ETA-123-REPORTING-PERIOD"],quote="the particular fiscal year ends on the last day of the particular calendar year"),
    rule("ETA-244.1-SPECIAL","244.1(2)","244.1","definition","the Act","For a (vi) or (ix) institution selected-listed throughout the particular reporting period, prescribed circumstances replace (1): begin the next fiscal year on the prescribed day and end the particular year immediately before it.",overrides=[edge("notwithstanding","244.1(1)","Despite subsection (1)")],def_links=["ETA-123-SELECTED-LISTED","ETA-123-PRESCRIBED"],quote="the following fiscal year of the person begins on a prescribed day"),
    rule("ETA-244.1-CEASE","244.1(3)","244.1","definition","the Act","If a (vi) or (ix) institution selected-listed throughout a reporting period in a fiscal year is not selected-listed throughout a reporting period in its following fiscal year, end the latter year on the day it would end without 244.1.",def_links=["ETA-123-SELECTED-LISTED"],quote="that following fiscal year ends on the day on which it would end"),
    rule("ETA-244.1-ILP","244.1(4)","244.1","definition","the Act","For an investment limited partnership with a year beginning in 2018 and including January 1, 2019 that would have been selected-listed throughout a reporting period under a hypothetical 2019 calendar fiscal year, end the actual year December 31, 2018. From January 1, 2019 use calendar fiscal years subject to (2) and terminate any 244 election. If the first post-2018 taxation year starts later than January 1, deem the partnership a financial institution, listed institution and 149(1)(a)(ix) person from January 1 through the day before that year starts for Part IX except 149.",def_links=["ETA-123-SELECTED-LISTED","ETA-123-TAXATION-YEAR"],overrides=[edge("subjectTo","244.1(2)","subject to subsection (2)"),edge("deeming","investment partnership's three interim statuses outside section 149","the investment limited partnership is deemed")],quote="the particular fiscal year ends on December 31, 2018"),
]
for record in DATA:
    rid=record["id"]
    if rid=="ETA-123-FISCAL-YEAR":
        record["defLinks"].extend(["ETA-123-TAXATION-YEAR","ETA-244.1-START","ETA-244.1-SPECIAL","ETA-244.1-CEASE","ETA-244.1-ILP"])
    if rid in {"ETA-123-BASIC-A","ETA-123-BASIC-B"}:
        record["defLinks"].extend(["ETA-167.11-SUPPLY","ETA-123-SELECTED-LISTED"])
    if rid.startswith("ETA-123-BASIC-SLFI-") or rid in {"ETA-261.01-ELIGIBLE","ETA-261.01-PROV","ETA-261.01-RECOVERY","ETA-261.31-REBATE"}:
        record["defLinks"].append("ETA-123-SELECTED-LISTED")
    if rid in {"ETA-261.01-QUAL","ETA-261.4-2","ETA-261.31-REBATE"}:
        record["defLinks"].append("ETA-123-LISTED")
    if rid=="ETA-261.01-7":
        record["defLinks"].append("ETA-123-FINANCIAL")
    if rid=="ETA-257-LIMIT":
        record["statement"]=record["statement"].replace("without B in paragraph (a) or K in paragraph (b)", "without reference both to B in paragraph (a) and to K in paragraph (b), including when paragraph (b) imports paragraph (a) content from immediately before entry")
for record in DATA:
    rid=record["id"]
    if rid=="ETA-256.2-8-A":
        record["defLinks"].append("ETA-256.2-UNIT")
    elif rid=="ETA-256.2-9.1":
        record["overrides"].append(edge("exception","256.2(9)","is to be read as a reference to"))
    elif rid=="ETA-256.2-10":
        record["conditions"].insert(0,"The seller was entitled to claim the subsection (3) rebate for this qualifying unit.")
        record["defLinks"].extend(["ETA-256.2-UNIT","ETA-123-PRESCRIBED"])
    elif rid=="ETA-259-5.1-F-II":
        record["defLinks"].extend(["ETA-259-SELECTED","ETA-259-CHARITY","ETA-259-2"])
    elif rid=="ETA-259-4.3":
        record["defLinks"].extend(["ETA-259-FEDRATE","ETA-259-PROVRATE"])
# The same acquisition predicates are repeated in the 2006, early-agreement
# 2008 and later-agreement 2008 provisions. Filing-only and group rules do
# not use these predicates as their operative test.
for record in DATA:
    if record["formula"] is None:
        continue
    if record["section"] in {"256.3","256.7","256.74"}:
        required=["PERSON","RECIPIENT","SUPPLY","TAXABLE-SUPPLY","RES-COMPLEX","SALE","TAX","MINISTER","CONSIDERATION"]
    elif record["section"] in {"256.4","256.71","256.75","256.5","256.72","256.76","256.6","256.73","256.77"}:
        required=["PERSON","RECIPIENT","SUPPLY","EXEMPT-SUPPLY","SALE","RES-COMPLEX","RES-UNIT","TAX","MINISTER","CONSIDERATION","PARTICIPATING-PROV"]
    else:
        continue
    for term in required:
        link="ETA-123-"+term
        if link not in record["defLinks"]:
            record["defLinks"].append(link)
DATA += [
    rule("ETA-123-BUILDER","123(1)","123","definition","the Act","For a residential complex or an addition to a multiple unit complex, include a holder of an interest in the underlying real property who constructs the addition, constructs or substantially renovates the complex, or engages someone to do that work. Include acquisition of an interest while the addition is under construction or the complex is under construction or substantial renovation. Include supplying a mobile or floating home before any individual's residential use or occupation.",
         conditions=["Also include acquisition before condominium registration (for a condominium complex or residential condominium unit) or before any individual's residence or lodging, primarily to sell the complex, parts or interests, or lease, license or similarly supply the complex or parts to persons other than individuals acquiring outside business or an adventure or concern in the nature of trade. Include a deemed builder under 190(1).",
                     "Exclude individuals under (a), (b) or (d) who construct, renovate, engage others for that work, or acquire the complex or interest outside business or an adventure or concern in the nature of trade. Exclude (c) individuals supplying the mobile or floating home outside that setting. Exclude (a)–(c) persons whose only interest is a right to purchase the complex or an interest from its builder."],
         def_links=["ETA-123-PERSON","ETA-123-INDIVIDUAL","ETA-123-SUPPLY","ETA-123-REAL-PROPERTY","ETA-123-RES-COMPLEX","ETA-123-RES-CONDO-UNIT","ETA-123-SALE","ETA-123-BUSINESS"],quote="whose only interest in the complex is a right to purchase"),
    rule("ETA-123-FIRST-BUYER","123(1)","123","definition","the Act","At the testing time the individual must be at least 18 and a Canadian citizen or permanent resident within the meaning specified in IRPA 2(1). From the beginning of the fourth preceding calendar year through the day before the day containing that testing time, the individual must never have occupied a residential unit anywhere as their primary residence while they held a listed ownership interest. If they have a spouse or common-law partner at the testing time apply the same occupation test to that individual's occupation while that other person owned a listed interest.",
         conditions=["For either owner count ownership of the complex, the building or the part containing the unit. For a Canadian unit count a cooperative housing corporation share giving possession. Outside Canada count a share or interest in a similar entity giving possession."],
         def_links=["ETA-123-INDIVIDUAL","ETA-123-RES-UNIT","ETA-123-RES-COMPLEX","ETA-123-2-CANADA"],quote="the beginning of the fourth preceding calendar year"),
]
for record in DATA:
    if record["section"] in {"254","254.1","255","256","256.2","256.4","256.5","256.6","256.71","256.72","256.73","256.75","256.76","256.77"}:
        norm=" ".join([record["actor"],record["statement"],*record["conditions"]]).lower()
        if re.search(r"\bbuilder\b",norm):
            record["defLinks"].append("ETA-123-BUILDER")
    if record["id"] in {"ETA-254-2.1-F","ETA-254-2.1-G","ETA-254.1-2.1-F","ETA-254.1-2.1-G","ETA-255-2.1-F","ETA-255-2.1-G","ETA-256-2.1"}:
        record["defLinks"].append("ETA-123-FIRST-BUYER")

# Statutory inputs supplied by the incorporated regulations.
by_id = {row["id"]: row for row in DATA}
by_id["ETA-123-FIRST-BUYER"]["statement"] = by_id["ETA-123-FIRST-BUYER"]["statement"].replace("that individual's occupation","the applicant's occupation")
by_id["ETA-252-1"]["defLinks"].append("ETA-123-2-CANADA")
by_id["ETA-263.3-1"]["defLinks"].append("ETA-123-BUILDER")
by_id["ETA-225.2-SELECTED"]["defLinks"].append("ETA-123-FISCAL-YEAR")
by_id["ETA-261.01-ACTIVE"]["statement"] += " Under ITR 8500(1), in that calendar year benefits must accrue to the member under a defined benefit provision for all or part of the year, or contributions relating to that year must be made by or for the member under a money purchase provision."
by_id["ETA-261.3-REBATE"]["conditions"].append("SOR/2010-151 s.20 requires tax under 165(2) to become payable on consideration and at least 10% use, consumption or supply elsewhere than in participating provinces with an equal or higher rate at that time. Under s.21 subtract from that tax the sum of the provincial components: zero for a specified item in that province, otherwise hypothetical tax at the lower of that province's rate and the supply province's rate, times the share of use, consumption or supply there.")
by_id["ETA-261.4-1"]["conditions"].append("SOR/2010-151 s.22 requires an otherwise eligible 261.1 or 261.3 rebate to be supported by a receipt including at least $5 of tax. The total otherwise eligible rebates in the application under 261.1 through 261.31 must be at least $25.")
by_id["ETA-261.31-REBATE"]["conditions"].extend([
    "SOR/2010-151 s.21.1(1) prescribes a selected listed financial institution that is a provincial stratified investment plan. Under (2)(a) aggregate the series differences times the applicable s.51 series allocation. Under (2)(b) a provincial investment plan uses the single difference. For 165(2) supplies and 212.1/218.1/220.06(1) tangible property use actual tax less the hypothetical tax for the participating series or plan province, otherwise less zero. For 220.05(1)/220.07(1) entries the comparison is actual tax for the entry province, hypothetical tax for a different participating province, and zero elsewhere. The residual (a) and (b) cases yield zero.",
    "Under (2)(c), subtract the sum of provincial hypothetical taxes times the extent of funds held or invested for provincial residents. Use (i) for 165(2) supplies; (ii) for 212.1/218.1/220.06(1) tangible property; (iii) for 218.1/220.08(1) intangibles or services assuming exclusive provincial use; and (iv) for 220.05(1)/220.07(1) entry assuming entry in each province. The variable number of provinces or series is aggregated outside the formula."
])
by_id["ETA-263.01-4"]["conditions"].append("SOR/2010-151 s.21.1(3) prescribes tax payable, or paid before payable, by the prescribed plan on a supply acquired wholly or partly for the activities of a provincial series.")
for row in DATA:
    # The source uses a quotient even when its outer multiplier is the divisor.
    if row["section"] in {"256.3","256.4","256.5","256.6","256.7","256.71","256.72","256.73","256.74","256.75","256.76","256.77"} and row.get("formula") and "entitlement" in str(row["formula"]).lower() and "nonzero" not in row["statement"]:
        row["statement"] += " This simplified amount applies only where the variable denominator in the statutory quotient is nonzero. With a zero denominator the source quotient gives no amount; the computed extension must not be used."
for rid in ("ETA-123-BASIC-A","ETA-123-BASIC-B"):
    by_id[rid]["statement"] += " The valuation ratio input requires a nonzero statutory denominator. An absent or undefined ratio supplies no valuation result."
VARS.update({"actualProvincialTax", "allocationTotal", "comparisonTax", "seriesShare"})
for rid, parent, explanation, expr in [
    ("ETA-261.3-NET", "ETA-261.3-REBATE", "Under SOR/2010-151 s.21 subtract the total of the province-specific comparison taxes times their use percentages from the tax under s.20(a).", sub(var("actualProvincialTax"),var("allocationTotal"))),
    ("ETA-261.31-SERIES", "ETA-261.31-REBATE", "Under SOR/2010-151 s.21.1(2)(a)(i) to (iii) calculate one series contribution as actual tax less the applicable comparison tax, multiplied by its s.51 allocation. Sum these contributions for the plan.", mul(sub(var("actualProvincialTax"),var("comparisonTax")),var("seriesShare"))),
]:
    parent_rule = by_id[parent]
    DATA.append(rule(rid, parent_rule["provision"], parent_rule["section"], "definition", "the Act", explanation, quote=parent_rule["quote"], formula=expr, conditions=list(parent_rule["conditions"])))

by_id["ETA-259-PROVRATE"]["conditions"].append("Where paragraph (f) applies, SOR/91-37 s.5 prescribes: non-selected charities or qualifying non-profits, Ontario 82%, Nova Scotia/New Brunswick/PEI/Newfoundland and Labrador 50%; hospitals, Ontario 87%, Nova Scotia 83%, New Brunswick 100%; schools, Ontario 93%, Nova Scotia 68%, New Brunswick 100%; universities or public colleges, Ontario 78%, Nova Scotia 67%, with 100% in New Brunswick for public colleges only; municipalities, Ontario 78%, Nova Scotia/New Brunswick/Newfoundland and Labrador 57.14%; facility operators or external suppliers, Ontario 87%. Apply statutory rules where a prescribed percentage is absent.")
by_id["ETA-259-3-PRESCRIBED"]["conditions"].append("SOR/91-37 s.5.2(1) requires residence in at least two provinces and one of three classes: charity outside selected bodies; qualifying non-profit outside selected bodies; or selected body that is neither charity nor qualifying non-profit. Exclude s.4 property and services. Sum the s.5.2(2) components for the participating provinces of residence, using the applicable s.5.1 reference time.")
by_id["ETA-259-4-B-PRESC"]["conditions"].append("SOR/91-37 s.5.3 prescribes residence in at least two provinces. Sum each participating province of residence's component using the municipality percentage and intended use in designated activities in that province at the relevant time.")
by_id["ETA-259-4.1-PRESC"]["conditions"].append("SOR/91-37 s.5.4(1) prescribes selected bodies that are charities, public institutions or qualifying non-profits. Under (2) exclude s.4 supplies. Add 50% of total federal qualifying amounts, provincial base components under (b) using its zero/50% rules, and the applicable activity-specific increments under (c) onward. Each increment uses the qualifying amount and intended-use share; the provincial incremental percentage has a zero floor. Activity, capacity, resident province and s.5.1 relevant time select the inputs. The full multi-activity aggregation remains a prescribed input.")
by_id["ETA-256.2-3.1"]["conditions"].append("SOR/2024-157 s.4(1) excludes an excluded equity housing supply. Under (a) require an addition or a complex/interest outside the excluded renovated housing supply category. Under (b) the converted property had to exist, be outside construction and not be in residential-complex use on September 13, 2023. Under (2)/(3) test the particular complex or addition: at least four units with four each having private kitchen, bath and living area, or at least ten units. All or substantially all units must be qualifying units held for an eligible purpose at the statutory time. For an addition, also test eligible purpose for all or substantially all units of the combined complex and addition.")
by_id["ETA-261.01-EMPLOYER-CONTRIB"]["conditions"].append("ITA 20(1)(q) refers to deductible employer RPP/PRPP contributions permitted by 147.2(1) or 147.5(10). Identify the permitted amount from employer and plan facts.")
by_id["ETA-261.01-EMPLOYEE-CONTRIB"]["conditions"].append("ITA 60(i) refers to deductions under 146, 146.3, 146.6, 147.3(13.1) or 147.5(19). The pension rebate definition also requires an employee contribution to the PRPP under the specified employer remittance arrangement.")
VARS.update({"qualifyingAmount","intendedShare","specifiedProvincialRate"})
for rid, parent, scope in [
    ("ETA-259-3-PROV-COMP", "ETA-259-3-PRESCRIBED", "SOR/91-37 s.5.2(2): the person's specified provincial rate and intended activity share in that province"),
    ("ETA-259-4-PROV-COMP", "ETA-259-4-B-PRESC", "SOR/91-37 s.5.3(2): the municipality rate and intended designated-activity share in that province"),
]:
    parent_rule = by_id[parent]
    DATA.append(rule(rid,parent_rule["provision"],"259","definition","the Act","Compute one component per provincial qualifying amount per participating province of residence: multiply the applicable rate, qualifying amount and share. Use "+scope+".",
                     quote=parent_rule["quote"],conditions=list(parent_rule["conditions"]),def_links=["ETA-259-PROVRATE"],
                     formula=mul(var("specifiedProvincialRate"),mul(var("qualifyingAmount"),var("intendedShare")))))

# Formula input provenance checked against the tax, consideration and rate
# operands of these provisions. Scope-specific definitions stay on their own uses.
for rid in ("ETA-254-2.1-F", "ETA-254-2.1-G", "ETA-256-2-FIVE",
            "ETA-256-2-SIX", "ETA-256-2-MIXED", "ETA-256-2.1",
            "ETA-256.2-3", "ETA-256.2-3.2", "ETA-256.2-4",
            "ETA-256.2-5", "ETA-256.2-6.1"):
    by_id[rid]["defLinks"].append("ETA-123-TAX")
for rid in ("ETA-254-2.1-G", "ETA-255-2.1-F", "ETA-255-2.1-G"):
    by_id[rid]["defLinks"].append("ETA-123-CONSIDERATION")
for rid in ("ETA-123-BASIC-SLFI-SEVEN", "ETA-123-BASIC-SLFI-SIX", "ETA-123-BASIC-SLFI-FIVE"):
    by_id[rid]["defLinks"].append("ETA-123-TAX-RATE")
by_id["ETA-261.01-6-B"]["defLinks"].append("ETA-261.01-AMOUNT")


# Part IX definitions incorporated by the rebate provisions.
PART_IX_TERMS = [
    ('assessment', 'ETA-123-DEF-ASSESSMENT', 'an assessment under this Part and includes a', 'An assessment or reassessment under Part IX is an assessment here.'),
    ('calendar quarter', 'ETA-123-DEF-CALENDAR-QUARTER', 'a period of three months beginning on the', 'The four calendar quarters start on January 1, April 1, July 1 and October 1 and each lasts three months.'),
    ('charity', 'ETA-123-DEF-CHARITY', 'a registered charity or registered Canadian amateur athletic', 'Under Part IX the ITA 248(1) registered charity and registered Canadian amateur athletic association classes qualify, except a public institution. Apply a section-specific definition where provided.'),
    ('common-law partner', 'ETA-123-DEF-COMMON-LAW-PARTNER', 'a person who is the common-law partner of', 'Determine common-law partnership for the individual at the time in question using the Income Tax Act test.'),
    ('cooperative corporation', 'ETA-123-DEF-COOPERATIVE-CORPORATION', 'a cooperative housing corporation and any other cooperative', 'Include a cooperative housing corporation and other cooperatives within ITA 136(2).'),
    ('cooperative housing corporation', 'ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION', 'a corporation that was incorporated, by or under', 'The corporation must be established under Canadian or provincial legislation for leasing, licensing or similarly supplying member residential units for individual residence. Its governing statute, charter, articles, by-laws or member contracts must require operation at or near cost after reasonable reserves and contemplate distributing surpluses according to patronage. Members other than cooperative corporations have at most one vote. Individuals or other cooperative corporations must constitute at least 90% of members and hold at least 90% of shares.'),
    ('credit note', 'ETA-123-DEF-CREDIT-NOTE', 'a credit note issued under subsection 232(3)', 'A credit note for Part IX is one issued under 232(3).'),
    ('debit note', 'ETA-123-DEF-DEBIT-NOTE', 'a debit note issued under subsection 232(3)', 'A debit note for Part IX is one issued under 232(3).'),
    ('debt security', 'ETA-123-DEF-DEBT-SECURITY', 'a right to be paid money and includes', 'Include rights to monetary payment and monetary deposits. Exclude leases, licences or comparable arrangements for use of non-financial-instrument property.'),
    ('designated municipal property', 'ETA-123-DEF-DESIGNATED-MUNICIPAL-PROPERTY', 'property (a) that is property of a person', 'At the relevant time the owner must be designated a municipality under 259. At that time the owner must intend to consume, use or supply the property in designated activities and otherwise than exclusively in non-designated activities. Apply the 123(1) exclusive test to the latter activities: all for a financial institution, all or substantially all for any other person. The gross tax component in 259(1) must include tax on the supply, import or provincial entry of the property or an improvement at that time, tax deemed paid or collected then, a 129(7) small-supplier-division net-tax addition then, or a 171(4)(b) net-tax addition on cessation of registration then.'),
    ('employee', 'ETA-123-DEF-EMPLOYEE', 'an officer', 'An officer also counts as an employee.'),
    ('employer', 'ETA-123-DEF-EMPLOYER', 'the person from whom the officer receives remuneration', "For an officer, the employer is the person paying the officer's remuneration."),
    ('officer', 'ETA-123-DEF-OFFICER', 'a person who holds an office', 'A person holding an office is an officer.'),
    ('export', 'ETA-123-DEF-EXPORT', 'export from Canada', 'For Part IX an export is an export from Canada.'),
    ('fair market value', 'ETA-123-DEF-FAIR-MARKET-VALUE', 'the fair market value of the property or', 'Determine the fair market value of the supplied property or service disregarding all tax that section 154 excludes from consideration.'),
    ('fiscal quarter', 'ETA-123-DEF-FISCAL-QUARTER', 'a period that is determined under section 243', 'Use the fiscal quarter of that person as determined under section 243.'),
    ('foreign convention', 'ETA-123-DEF-FOREIGN-CONVENTION', 'a convention (a) at least 75% of the', "When the sponsor sets the price, at least 75% of admissions must reasonably be expected to go to non-residents. The sponsoring organization's head office must be outside Canada; if it has none, the member with management and control, or a majority of those members, must be non-resident."),
    ('goods', 'ETA-123-DEF-GOODS', 'goods has the same meaning as in the', 'Use the meaning of goods under the Customs Act.'),
    ('government', 'ETA-123-DEF-GOVERNMENT', 'Her Majesty in right of Canada or a', 'The federal Crown and each provincial Crown are governments for Part IX.'),
    ('harmonization date', 'ETA-123-DEF-HARMONIZATION-DATE', '(a) April 1, 1997 in the case of', 'Use April 1, 1997 for Nova Scotia, New Brunswick, Newfoundland and Labrador, and the Nova Scotia and Newfoundland offshore areas. Use July 1, 2010 for Ontario and the prescribed date for another participating province.'),
    ('hospital authority', 'ETA-123-DEF-HOSPITAL-AUTHORITY', 'an organization that operates a public hospital and', 'The organization must operate a public hospital and hold a ministerial designation as a hospital authority for Part IX.'),
    ('import', 'ETA-123-DEF-IMPORT', 'import into Canada', 'For Part IX importation means bringing into Canada.'),
    ('insurer', 'ETA-123-DEF-INSURER', 'a person who is licensed or otherwise authorized', "Require a licence or other legal authorization for insurance business in Canada under federal or provincial law, or in the other jurisdiction under that jurisdiction's law."),
    ('multiple unit residential complex', 'ETA-123-DEF-MULTIPLE-UNIT-RESIDENTIAL-COMPLEX', 'multiple unit residential complex means a residential complex that contains more than one residential unit, but does not include a condominium complex', 'Require a residential complex containing at least two residential units. Exclude a condominium complex.'),
    ('municipality', 'ETA-123-DEF-MUNICIPALITY', '(a) an incorporated city, town, village, metropolitan authority,', 'An incorporated city, town, village, metropolitan authority, township, district, county, rural municipality or other incorporated municipal body qualifies regardless of its designation. Other local authorities qualify if the Minister determines them to be municipalities for Part IX.'),
    ('non-profit organization', 'ETA-123-DEF-NON-PROFIT-ORGANIZATION', 'a person (other than an individual, an estate,', "For the general Part IX definition exclude individuals, estates, trusts, charities, public institutions, municipalities and governments. Other persons must be organized and operated solely for non-profit purposes. Income cannot be payable or otherwise available for a proprietor's, member's or shareholder's personal benefit, except for a club, society or association principally promoting amateur athletics in Canada. Apply the additional or modified tests in the particular rebate provision."),
    ('office', 'ETA-123-DEF-OFFICE', 'office has the meaning assigned by subsection 248(1)', "Apply ITA 248(1) except for a trustee in bankruptcy, a receiver including a 266(1) receiver, and a trustee of a trust or personal representative of a deceased person when the entitlement for acting in that capacity is included in the person's income for ITA purposes or, for an individual, income from a business."),
    ('organizer', 'ETA-123-DEF-ORGANIZER', 'a person who acquires the convention facility or', 'For a convention the organizer both acquires the convention facility or related supplies and organizes the event for its sponsor, a different person.'),
    ('participating employer', 'ETA-123-DEF-PARTICIPATING-EMPLOYER', '(a) in the case of a registered pension', "For an RPP include an employer that contributes or must contribute for employees or former employees, pays or must pay them under the plan, or is prescribed for ITA 147.1(1)'s participating-employer definition. For a PRPP include an employer that contributes or must contribute for all or a class of employees or former employees. Also include an employer that remits or must remit members' contributions to the PRPP administrator under a contract with that administrator covering all or a class of employees. Member takes its ITA 147.5(1) meaning."),
    ('pension entity', 'ETA-123-DEF-PENSION-ENTITY', 'a person in respect of the pension plan', 'The person must be the plan-governed trust, the corporation within paragraph (b) of the pension-plan definition, or a person prescribed for that plan.'),
    ('pension plan', 'ETA-123-DEF-PENSION-PLAN', 'a registered pension plan or a pooled registered', 'An RPP or PRPP must govern a trust, meet the corporate route, or have a person prescribed for the pension-entity definition. The corporation must be incorporated and operated solely to administer the plan, except that it may also administer or act as trustee of an ITA 248(1) retirement compensation arrangement trust exclusively benefiting people provided with benefits under the plan. For an RPP the Minister must accept the corporation under ITA 149(1)(o.1)(ii) as its funding medium. For a PRPP it must be within ITA 149(1)(o.2) and all shares and rights to acquire shares must have belonged to the plan continuously since incorporation.'),
    ('pooled registered pension plan', 'ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN', 'pooled registered pension plan has the same meaning', 'Apply the meaning given to a pooled registered pension plan in ETA 149(5)(a).'),
    ('PRPP administrator', 'ETA-123-DEF-PRPP-ADMINISTRATOR', 'PRPP administrator of a pooled registered pension plan', 'Use administrator as defined for the pooled registered pension plan in ITA 147.5(1).'),
    ('registered pension plan', 'ETA-123-DEF-REGISTERED-PENSION-PLAN', 'registered pension plan has the same meaning as', 'Apply the meaning given to a registered pension plan in ETA 149(5)(a).'),
    ('public college', 'ETA-123-DEF-PUBLIC-COLLEGE', 'an organization that operates a post-secondary college or', 'The organization operates a post-secondary college or technical institute funded by a government or municipality to assist continuing educational services to the public. Its primary purpose is instruction in one or more vocational, technical or general educational fields.'),
    ('public institution', 'ETA-123-DEF-PUBLIC-INSTITUTION', 'a registered charity (within the meaning assigned by', 'An ITA 248(1) registered charity qualifies if it is a school authority, public college, university, hospital authority or a local authority determined to be a municipality under paragraph (b) of the Part IX definition.'),
    ('public sector body', 'ETA-123-DEF-PUBLIC-SECTOR-BODY', 'a government or a public service body', 'Include governments and public service bodies.'),
    ('public service body', 'ETA-123-DEF-PUBLIC-SERVICE-BODY', 'a non-profit organization, a charity, a municipality, a', 'The person must be a non-profit organization, charity, municipality, school authority, hospital authority, public college or university.'),
    ('school authority', 'ETA-123-DEF-SCHOOL-AUTHORITY', 'an organization that operates an elementary or secondary', 'The organization operates an elementary or secondary school meeting the educational standards of the province where it operates.'),
    ('segregated fund', 'ETA-123-DEF-SEGREGATED-FUND', 'a specified group of properties that is held', "The insurer must hold an identified pool of property in respect of insurance policies whose reserves vary wholly or partly with that pool's fair market value."),
    ('short-term accommodation', 'ETA-123-DEF-SHORT-TERM-ACCOMMODATION', 'a residential complex or a residential unit that', "The residential unit or complex is supplied by lease, licence or similar arrangement for an individual's uninterrupted residential or lodging occupancy for less than a month. For 252.4 also include overnight shelter supplied in a 163(3) tour package with food and guide service; exclude shelter on a train, trailer, boat or structure that is self-propelled or readily adaptable for self-propulsion. For 252.4 exclude timeshares and units or complexes in a tour package's non-taxable portion under 163(3)."),
    ('single unit residential complex', 'ETA-123-DEF-SINGLE-UNIT-RESIDENTIAL-COMPLEX', 'a residential complex that does not contain more', 'The general Part IX term means a residential complex containing at most one residential unit and excludes a residential condominium unit. The housing provisions can modify this meaning for their own purposes.'),
    ('small supplier', 'ETA-123-DEF-SMALL-SUPPLIER', 'small supplier , at any time, means a', 'At the relevant time the person must qualify under 148 or 148.1.'),
    ('substantial renovation', 'ETA-123-DEF-SUBSTANTIAL-RENOVATION', 'the renovation or alteration of the whole or', 'All or substantially all of the pre-existing building or relevant part containing residential units must be removed or replaced by the work. Exclude the foundation, exterior walls, interior supporting walls, floors, roof and staircases from that test; for the part described in paragraph (b) of residential complex also exclude common areas and other appurtenances. On completion the building or part must be or form part of a residential complex. Identify the applicable part under paragraphs (a) to (e) of residential complex.'),
    ('trailer park', 'ETA-123-DEF-TRAILER-PARK', 'a piece of land that is owned by', "Use the person's owned or leased land consisting exclusively of sites supplied or intended to be supplied under a lease, licence or similar arrangement to owners, lessees, occupants or possessors of mobile homes, travel trailers, motor homes or similar vehicles or trailers situated or to be situated on them, plus land reasonably necessary for residents' use and enjoyment or for the business of supplying the sites."),
    ('residential trailer park', 'ETA-123-DEF-RESIDENTIAL-TRAILER-PARK', 'the land that is included in a trailer', "Include the land of the person's trailer park or immediately contiguous parks and improvements reasonably needed for residents' use or the site-rental business. Require at least two sites. All or substantially all sites must be supplied or intended for continuous possession or use under a lease, licence or similar arrangement for at least one month for a mobile home or other residential unit, or twelve months for other travel trailers, motor homes or similar vehicles or trailers. All or substantially all sites must be suitable for year-round individual residence if occupied by mobile homes."),
    ('university', 'ETA-123-DEF-UNIVERSITY', 'a recognized degree-granting institution or an organization that', 'Include recognized degree-granting institutions, organizations operating an affiliated college, and organizations operating a research body of such an institution.'),
    ('emission allowance', 'ETA-123-DEF-EMISSION-ALLOWANCE', '(a) an allowance, credit or similar instrument (other', "Include prescribed property. Otherwise require an allowance, credit or similar instrument outside the prescribed exclusions, issued or created by or for a government, foreign government or political subdivision, supranational or international organization, its established body or agency. It must represent a specific quantity of greenhouse gas emissions in carbon-dioxide equivalents and be usable to meet a requirement under a regulator's emissions scheme or a prescribed scheme."),
    ('money', 'ETA-123-DEF-MONEY', 'any currency, cheque, promissory note, letter of credit,', "Include domestic or foreign currency, cheques, promissory notes, letters of credit, drafts, travellers' cheques, bills of exchange, postal notes, money orders, postal remittances and similar instruments. Exclude currency worth more than face value as legal tender in the issuing country and currency held or supplied for numismatic value."),
    ('patronage dividend', 'ETA-123-DEF-PATRONAGE-DIVIDEND', 'an amount that is deductible under section 135', "The amount must qualify for deduction under ITA 135 in computing the payer's income."),
    ('insurance policy', 'ETA-123-DEF-INSURANCE-POLICY', '(a) a policy or contract of insurance (other', "Include an insurer's insurance and reinsurance contracts, annuities and their stated variants with non-annual payment intervals or payments varying by assets or interest rates, and contracts with asset-linked reserves. Exclude a tangible-property quality, fitness or performance warranty supplied to a purchaser acquiring the property otherwise than for resale. Also include accident/sickness insurance irrespective of issuer and bid, performance, maintenance or payment bonds on construction contracts."),
    ('financial service', 'ETA-123-DEF-FINANCIAL-SERVICE', '(a) the exchange, payment, issue, receipt or transfer', "Apply the inclusions and exclusions of 123(1). Inclusions (a)–(i) cover money transfer, exchange, payment, receipt and issue; accounts; lending, borrowing, dealing in or repaying financial instruments; guarantees, acceptances and indemnities; interest, principal, benefits and dividends other than patronage dividends; insurance claim payments; advances, credit, loans, underwriting and card-voucher payment agreements. Under (j) include investigating and recommending compensation for marine claims or other non-life, non-accident/sickness claims when supplied by an insurer or provincially licensed claims provider, or to an insurer or group of insurers by a person relieved of a licence that would otherwise be required. Under (j.1) include the damage or loss appraisal for the insurer or claims adjuster where the appraiser inspects the property or its last-known location. Include deemed supplies under 150(1)/158, agreeing or arranging for (a)–(i) services outside (n)–(t), and prescribed inclusions. Exclusions (n)–(t) cover payment for nonfinancial supplies; non-insurance warranty/guarantee settlements on nonfinancial supplies; advice outside (j)/(j.1); investment-plan or investment-entity management/administration and the manager's other non-prescribed services; asset management; professional accounting, actuarial, legal and notarial practice; arranging cooperative share transfers; non-debtor contracted debt collection including negotiation and enforcement, except pure receipt of third-party account payments unless collection/enforcement is permitted or collecting debts is the service provider's main business; non-prescribed credit management for actual or potential lenders; non-prescribed preparatory or associated information, research, design, document, assistance, marketing or similar services; accompanying property other than a financial instrument or prescribed property; non-prescribed network-operator services including transaction authorization, clearing, settlement or associated services; deemed taxable services and prescribed exclusions. Exact external prescriptions, statutory categories and their application to facts remain incorporated."),
]

for term, identifier, quote, statement in PART_IX_TERMS:
    DATA.append(rule(identifier, "123(1)", "123", "definition", "the Act", statement, quote=quote))

# Link explicit term uses in the authored norm; keep local definitions in their
# statutory scope. Do not use the scanner's full-section text to infer a use.
for record in DATA:
    words = " ".join([record["actor"], record["statement"], *record["conditions"]]).lower()
    for term, identifier, _, _ in PART_IX_TERMS:
        if record["id"] == identifier:
            continue
        if term in {"charity", "non-profit organization"} and record["section"] in {"259","259.1"}:
            if record["id"] not in {"ETA-259-CHARITY","ETA-259-NPO"}:
                continue
        if term == "single unit residential complex" and record["section"] in {"254","254.1","256"}:
            if record["kind"] != "definition":
                continue
        if term in {"money","goods","government","office","employer","employee","import","export","assessment"}:
            # Match these shorter names only in their identified substantive uses.
            scopes = {"money":{"259","123"}, "goods":{"252","123"}, "government":{"258","259","259.1","123"},
                      "office":{"253","123"}, "employer":{"253","261.01","123"}, "employee":{"253","261.01","123"},
                      "import":{"256","258.1","258.2","259","259.1","259.2","261.2","123"},
                      "export":{"252","252.2","123"}, "assessment":{"253","259","261.01","261"}}
            if record["section"] not in scopes[term]:
                continue
        spelling = re.escape(term.lower()).replace(r"\-", "[- ]")
        if re.search(r"(?<!\w)" + spelling + r"(?:s|es)?(?!\w)", words):
            if term == "office" and re.search(r"head office", words) and record["section"] != "253":
                continue
            record["defLinks"].append(identifier)

support_links = {
    "COMMON-LAW-PARTNER":["INDIVIDUAL","PERSON"],
    "COOPERATIVE-HOUSING-CORPORATION":["RES-UNIT","SUPPLY","INDIVIDUAL"],
    "DEBT-SECURITY":["PROPERTY"], "DESIGNATED-MUNICIPAL-PROPERTY":["PROPERTY","IMPROVEMENT","TAX","SUPPLY","PARTICIPATING-PROV","REGISTRANT"],
    "FAIR-MARKET-VALUE":["PROPERTY","SERVICE","SUPPLY","CONSIDERATION","TAX"],
    "FOREIGN-CONVENTION":["CONVENTION","NON-RESIDENT","PERSON","2-CANADA"],
    "HOSPITAL-AUTHORITY":["MINISTER"], "INSURER":["PERSON","2-CANADA"],
    "MULTIPLE-UNIT-RESIDENTIAL-COMPLEX":["RES-COMPLEX","RES-UNIT"],
    "MUNICIPALITY":["MINISTER"], "NON-PROFIT-ORGANIZATION":["PERSON","INDIVIDUAL","2-CANADA"],
    "ORGANIZER":["CONVENTION","CONV-FACILITY","RELATED-CONV","PERSON"],
    "PENSION-ENTITY":["PERSON","PRESCRIBED"], "PENSION-PLAN":["PRESCRIBED"],
    "SHORT-TERM-ACCOMMODATION":["RES-COMPLEX","RES-UNIT","RECIPIENT","SUPPLY","INDIVIDUAL","MONTH"],
    "SINGLE-UNIT-RESIDENTIAL-COMPLEX":["RES-COMPLEX","RES-UNIT","RES-CONDO-UNIT"],
    "SUBSTANTIAL-RENOVATION":["RES-COMPLEX","RES-UNIT"],
    "TRAILER-PARK":["SUPPLY"], "RESIDENTIAL-TRAILER-PARK":["RES-UNIT","INDIVIDUAL","MONTH"],
    "EXPORT":["2-CANADA"], "IMPORT":["2-CANADA"], "HARMONIZATION-DATE":["PARTICIPATING-PROV","PRESCRIBED"],
}
for record in DATA:
    prefix = "ETA-123-DEF-"
    if record["id"].startswith(prefix):
        record["defLinks"].extend("ETA-123-" + link for link in support_links.get(record["id"][len(prefix):], []))
for rid in ("ETA-257-3","ETA-257.1-3"):
    by_id[rid]["defLinks"].append("ETA-123-DEF-DEBT-SECURITY")
by_id["ETA-263.01-2"]["defLinks"].append("ETA-123-DEF-INSURANCE-POLICY")
# Include the direct uses of the multiple-unit class in the s. 256
# extension and the complex/addition or unit-location tests of s. 256.2.
for rid in ("ETA-254-SINGLE", "ETA-254.1-SINGLE", "ETA-256-SINGLE",
            "ETA-256.2-FIRST", "ETA-256.2-3", "ETA-256.2-3.3", "ETA-256.2-3.4",
            "ETA-256.2-4", "ETA-256.2-5", "ETA-256.2-6.1", "ETA-256.2-7",
            "ETA-256.2-8-A", "ETA-256.2-8-B", "ETA-256.2-10"):
    by_id[rid]["defLinks"].append("ETA-123-DEF-MULTIPLE-UNIT-RESIDENTIAL-COMPLEX")
by_id["ETA-256.2-6"]["defLinks"].append("ETA-123-DEF-RESIDENTIAL-TRAILER-PARK")
by_id["ETA-259-NPO"]["defLinks"].append("ETA-123-DEF-NON-PROFIT-ORGANIZATION")
by_id["ETA-259-CHARITY"]["defLinks"].append("ETA-123-DEF-CHARITY")
by_id["ETA-261.01-QUAL-EMPLOYER"]["defLinks"].append("ETA-123-DEF-PARTICIPATING-EMPLOYER")
by_id["ETA-123-FIRST-BUYER"]["defLinks"].extend(["ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION", "ETA-123-DEF-COMMON-LAW-PARTNER"])

# Direct, use-site-specific links. Follow links already verified in the charging
# block recursively so its definitions retain their original meaning in this slice.
USE_TERMS = {
    "ETA-252-1": "NON-RESIDENT PERSON RECIPIENT SUPPLY PERSONAL-PROPERTY PROPERTY CONSUMER EXCISABLE TAX MINISTER",
    "ETA-252-2": "NON-RESIDENT REGISTRANT EXCLUSIVE CONSUMER PROPERTY SERVICE TAX MINISTER",
    "ETA-252-3-A": "RECIPIENT SUPPLIER PRESCRIBED TAX",
    "ETA-252-3-B": "RECIPIENT SUPPLIER PRESCRIBED TAX",
    "ETA-252.2-GATE": "NON-RESIDENT CONSIDERATION TAXABLE-SUPPLY ZERO-RATED",
    "ETA-252.3-SITE": "NON-RESIDENT RECIPIENT REAL-PROPERTY CONVENTION BUSINESS EXCLUSIVE TAX",
    "ETA-252.3-SUPPLIES": "NON-RESIDENT RECIPIENT REAL-PROPERTY CONVENTION RELATED-CONV TAX",
    "ETA-252.4-CAMP": "MONTH INDIVIDUAL SUPPLY",
    "ETA-252.4-TOUR": "CONV-FACILITY RELATED-CONV",
    "ETA-252.4-1-D": "SPONSOR REGISTRANT CONV-FACILITY RELATED-CONV CONSIDERATION TAX",
    "ETA-252.4-1-E": "SPONSOR REGISTRANT PARTICIPATING-PROV RELATED-CONV TAX",
    "ETA-252.4-2": "SPONSOR REGISTRANT TAX",
    "ETA-252.4-2-BAR": "SPONSOR REGISTRANT TAX",
    "ETA-252.4-3": "CONV-FACILITY RELATED-CONV PARTICIPATING-PROV CONSIDERATION TAX",
    "ETA-252.4-4": "SPONSOR CONV-FACILITY TAXABLE-SUPPLY RELATED-CONV REGISTRANT",
    "ETA-252.4-4-BAR": "SPONSOR CONV-FACILITY TAXABLE-SUPPLY REGISTRANT",
    "ETA-252.4-5": "REGISTRANT REPORTING-PERIOD PRESCRIBED MINISTER",
    "ETA-252.41-1-A": "NON-RESIDENT SUPPLIER REAL-PROPERTY RECIPIENT TAXABLE-SUPPLY TAX",
    "ETA-252.41-1-B": "NON-RESIDENT SUPPLIER CONSIDERATION TAXABLE-SUPPLY",
    "ETA-252.41-2-PAY": "NON-RESIDENT SUPPLIER TAX",
    "ETA-252.41-2-FILE": "SUPPLIER MINISTER REPORTING-PERIOD",
    "ETA-252.41-2-INT": "SUPPLIER",
    "ETA-252.41-3": "SUPPLIER PERSON",
    "ETA-252.5-C": "REGISTRANT PERSON TAX",
    "ETA-252.5-D": "REGISTRANT PERSON TAX",
    "ETA-253-1": "REGISTRANT INDIVIDUAL PARTICIPATING-PROV TAX PRESCRIBED",
    "ETA-253-2": "CAPITAL-PROPERTY COMMERCIAL-ACTIVITY REPORTING-PERIOD",
    "ETA-253-3": "INDIVIDUAL PRESCRIBED MINISTER",
    "ETA-253-4": "INDIVIDUAL",
    "ETA-253-5-A": "INDIVIDUAL",
    "ETA-253-5-B": "INDIVIDUAL",
    "ETA-253-6": "MINISTER PERSON",
    "ETA-253-7": "MINISTER",
    "ETA-254-2-H": "RES-CONDO-UNIT TAXABLE-SUPPLY CONSIDERATION TAX SALE EXEMPT-SUPPLY",
    "ETA-254-2-I": "RES-CONDO-UNIT TAXABLE-SUPPLY CONSIDERATION TAX SALE EXEMPT-SUPPLY",
    "ETA-254-3": "RES-COMPLEX RES-CONDO-UNIT INDIVIDUAL",
    "ETA-254-REL": "INDIVIDUAL",
    "ETA-254-SINGLE": "RES-UNIT RES-COMPLEX",
    "ETA-259-NPO": "PRESCRIBED",
    "ETA-259-FUNDING": "PRESCRIBED PERSON",
    "ETA-263.2": "RECIPIENT SUPPLIER TAXABLE-SUPPLY SERVICE TAX",
    "ETA-263.3-1": "INDIVIDUAL MINISTER",
    "ETA-123-CONSUMER": "INDIVIDUAL PROPERTY SERVICE COMMERCIAL-ACTIVITY EXEMPT-SUPPLY",
}
local_links = {
    "ETA-254-2-H": ["ETA-254-REL", "ETA-254-SINGLE"],
    "ETA-254-2-I": ["ETA-254-REL", "ETA-254-SINGLE"],
    "ETA-259-2": ["ETA-259-NPO", "ETA-259-FUNDING"],
}
for item in DATA:
    item["defLinks"].extend("ETA-123-" + term for term in USE_TERMS.get(item["id"], "").split())
    item["defLinks"].extend(local_links.get(item["id"], []))

def add_incorporated_definitions():
    with open(os.path.join(ROOT, "results", "eta-charging-place-of-supply-rules.json"), encoding="utf-8") as source:
        available = {item["id"]: item for item in json.load(source) if item["kind"] == "definition"}
    included = {item["id"] for item in DATA}
    pending = sorted({link for item in DATA for link in item["defLinks"]})
    while pending:
        rule_id = pending.pop()
        if rule_id in included:
            continue
        item = available[rule_id]
        # The charging block alone emits these predicates in its Lean records.
        item.pop("etaPosCond", None)
        DATA.append(item)
        included.add(rule_id)
        pending.extend(item["defLinks"])

add_incorporated_definitions()

DATA.extend([
    rule("ETA-126-1","126(1)","126","definition","the Act","Related persons are deemed not to deal at arm’s length. For unrelated persons dealing at arm’s length at a particular time is a question of fact.",quote="it is a question of fact",def_links=["ETA-123-PERSON","ETA-126-2","ETA-126-3"],overrides=[edge("deeming","non-arm’s-length dealing between related persons","related persons shall be deemed not to deal with each other at arm’s length")]),
    rule("ETA-126-2","126(2)","126","definition","the Act","Use the related-person rules in ITA 251(2) to (6).",quote="by reason of subsections 251(2) to (6)",def_links=["ETA-123-PERSON"]),
    rule("ETA-126-3","126(3)","126","definition","the Act","A member of a partnership is deemed related to the partnership.",quote="a member of a partnership shall be deemed to be related",overrides=[edge("deeming","relationship of the member to the partnership","a member of a partnership shall be deemed to be related to the partnership")]),
])
equity_exclusion = ("SOR/2024-157 s.3.1 covers a taxable sale of the complex, an interest or an addition to a corporation, including a cooperative. It makes a share supply giving the holder the right to possess a unit or the right to enter a proprietary or similar lease. The supply is excluded equity housing if a subsequent share supply for higher total consideration would not be prohibited by the incorporating statute, charter, articles, by-laws, shareholder/member contracts with the corporation or contracts among shareholders/members. Count all consideration for the share and interests in the corporation, complex or unit.")
by_id["ETA-256.2-2.1"]["conditions"].extend(["SOR/2024-157 s.4.1 requires that the taxable supply not be an excluded equity housing supply.", equity_exclusion])
by_id["ETA-256.2-3.1"]["conditions"].extend([equity_exclusion, "Under regulation s.2 eligible purpose means a purpose in 256.2(1) qualifying residential unit (a)(ii)(A) or (A.1). Under regulation s.3 the substantially renovated complex must have been held or used as residential immediately before renovation. Exclude a 191(3) self-supply resulting from the renovation. Also exclude a sale to a non-builder or a supply of an interest if no individual occupied the complex as residence or lodging after substantial completion."])
def transition_operands(row):
    """State the inputs to the withdrawn lease and builder quotients."""
    section = row["section"]
    if section not in {"256.4","256.5","256.6","256.71","256.72","256.73","256.75","256.76","256.77"}:
        return ""
    late = section in {"256.75","256.76","256.77"}
    rate_divisor = 6 if late else 7
    participating = row["id"].endswith("-PART")
    divisor = (114 if participating else 106) if late else (115 if participating else 107)
    if section in {"256.6","256.73","256.77"}:
        return (f"Calculate A × [0.01 − ((B/A)/{rate_divisor})], where A = C − D × (100/E) and E = {divisor} for this location. "
                "C is the fair market value of the deemed-supplied complex or addition at the time of the deemed supply. "
                "D totals consideration payable by all purchasers to the builder for sales of the building, parts of it or other structures forming part of that complex or addition. "
                "B is the builder’s rebate entitlement, if any, under 256.2(4) for that complex or addition.")
    multiple = section in {"256.5","256.72","256.76"}
    property_scope = "complex or addition" if multiple else "complex"
    purchase = (f"C totals the consideration payable by the particular purchaser to the builder for the sale of the building or part described in (a)(ii) or another structure forming part of the {property_scope}. "
                f"Exclude consideration reasonably regarded as rent for the land supplies attributable to the complex or consideration for an option to buy that land. D = {divisor} for this location.")
    if not multiple and "-1-F-" in row["id"]:
        return (f"Calculate (E − F) × [0.01 − ((G/(E − F))/{rate_divisor})]. E is the complex’s fair market value at the deemed supply under paragraph (c). "
                f"F is paragraph (e)’s A = C × (100/D). {purchase} G is the builder’s rebate entitlement, if any, under 256.2(4).")
    rebate = "254.1" if multiple else "254.1(2)"
    return (f"Calculate A × [0.01 − ((B/A)/{rate_divisor})], where A = C × (100/D). {purchase} "
            f"B is the purchaser’s rebate entitlement under {rebate} for the complex.")


nonzero_examples = {}
provisions = sorted({r["provision"] for r in DATA})
for row in DATA:
    rid = row["id"]
    if rid in {"ETA-261.01-QUAL-EMPLOYER","ETA-261.01-3","ETA-261.01-3.2-A","ETA-261.01-10"}:
        row["defLinks"].append("ETA-123-REGISTRANT")
    if rid == "ETA-123-PERSONAL-TRUST":
        row["statement"] = row["statement"].split(" ITA s. 248(1) and")[0]
        row["defLinks"].extend(["ETA-123-DEF-CHARITY","ETA-123-DEF-PUBLIC-INSTITUTION"])
    if rid == "ETA-123-RELATED-CONV":
        row["statement"] = row["statement"].removesuffix(" Section 252.4 is outside this block.")
    words = " ".join([row["statement"], *row["conditions"]]).lower().replace("’","'")
    if not rid.startswith("ETA-126-") and ("arm's length" in words or "arm’s-length" in words or rid in {"ETA-254-REL","ETA-257-LIMIT","ETA-256.2-UNIT","ETA-263.4-2-A","ETA-263.4-2-B"}):
        row["defLinks"].append("ETA-126-1")
    for override in list(row["overrides"]):
        if override["target"] in {"252.4","252.41","261.4","256.2(8)"}:
            for provision in provisions:
                if rid == "ETA-261.31-REBATE" and provision == "261.4(2)":
                    continue  # Subsection (2) ends at section 261.3.
                if provision.startswith(override["target"] + "("):
                    row["overrides"].append(dict(override, target=provision, note="Encoded subdivision of the cited parent."))
    if row["section"].startswith("256.") and row["formula"] and "nonzero" in row["statement"]:
        nonzero_examples[rid] = row["formula"]
        row["formula"] = None
        row["statement"] = row["statement"].replace("The typed computation simplifies", "The statutory expression is")
        operands = transition_operands(row)
        if operands:
            # Preserve any separate entitlement to an additional transitional rebate.
            lead = row["statement"].partition("The statutory expression is")[0]
            row["statement"] = lead + operands + " At a zero statutory divisor the quotient has no defined arithmetic value."
        row["statement"] += " The statutory variable quotient is retained in prose. There is no evaluable rule formula."

# Direct statutory dependencies by consuming rule. Section-specific terms
# take priority over Part IX homonyms. Keep these additions local to this
# block, including for definitions incorporated from the charging block.
direct_definitions = {
    "ETA-123-2-CANADA": "ETA-123-DEF-GOVERNMENT",
    "ETA-123-AMOUNT": "ETA-123-DEF-MONEY",
    "ETA-123-BASIC-A": "ETA-123-PERSON ETA-123-SUPPLIER ETA-123-SUPPLY",
    "ETA-123-BASIC-B": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-PERSON ETA-123-PROVINCE ETA-123-SUPPLIER ETA-123-SUPPLY",
    "ETA-123-BASIC-SLFI-FIVE": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-REPORTING-PERIOD ETA-123-TAX ETA-123-TAXATION-YEAR",
    "ETA-123-BASIC-SLFI-SEVEN": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-REPORTING-PERIOD ETA-123-TAX ETA-123-TAXATION-YEAR",
    "ETA-123-BASIC-SLFI-SIX": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-REPORTING-PERIOD ETA-123-TAX ETA-123-TAXATION-YEAR",
    "ETA-123-BUILDER": "ETA-123-DEF-CONDOMINIUM-COMPLEX ETA-123-DEF-MULTIPLE-UNIT-RESIDENTIAL-COMPLEX ETA-123-FLOATING-HOME ETA-123-MOBILE-HOME",
    "ETA-123-BUSINESS": "ETA-123-DEF-OFFICE",
    "ETA-123-CONSUMER": "ETA-123-SUPPLY",
    "ETA-123-CONV-FACILITY": "ETA-123-DEF-ORGANIZER",
    "ETA-123-DEF-CALENDAR-QUARTER": "ETA-123-MONTH",
    "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION": "ETA-123-PROVINCE",
    "ETA-123-DEF-DEBT-SECURITY": "ETA-123-DEF-MONEY",
    "ETA-123-DEF-DESIGNATED-MUNICIPAL-PROPERTY": "ETA-123-PERSON",
    "ETA-123-DEF-EMISSION-ALLOWANCE": "ETA-123-PRESCRIBED ETA-123-PROPERTY",
    "ETA-123-DEF-EMPLOYER": "ETA-123-PERSON",
    "ETA-123-DEF-FINANCIAL-SERVICE": "ETA-123-BUSINESS ETA-123-CONSIDERATION ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-DEF-INSURANCE-POLICY ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-PROVINCE ETA-123-SERVICE ETA-123-SUPPLIER ETA-123-SUPPLY ETA-123-TAXABLE-SUPPLY",
    "ETA-123-DEF-FISCAL-QUARTER": "ETA-123-PERSON",
    "ETA-123-DEF-FOREIGN-CONVENTION": "ETA-123-CONSIDERATION ETA-123-SPONSOR",
    "ETA-123-DEF-GOVERNMENT": "ETA-123-PROVINCE",
    "ETA-123-DEF-HARMONIZATION-DATE": "ETA-123-NL-OFFSHORE ETA-123-NS-OFFSHORE",
    "ETA-123-DEF-INSURANCE-POLICY": "ETA-123-PERSON ETA-123-PROPERTY",
    "ETA-123-DEF-INSURER": "ETA-123-BUSINESS ETA-123-PROVINCE",
    "ETA-123-DEF-MONEY": "ETA-123-DEF-FAIR-MARKET-VALUE",
    "ETA-123-DEF-MULTIPLE-UNIT-RESIDENTIAL-COMPLEX": "ETA-123-DEF-CONDOMINIUM-COMPLEX",
    "ETA-123-DEF-NON-PROFIT-ORGANIZATION": "ETA-123-DEF-CHARITY ETA-123-DEF-MUNICIPALITY",
    "ETA-123-DEF-OFFICE": "ETA-123-INDIVIDUAL ETA-123-PERSON",
    "ETA-123-DEF-OFFICER": "ETA-123-PERSON",
    "ETA-123-DEF-ORGANIZER": "ETA-123-SPONSOR",
    "ETA-123-DEF-PARTICIPATING-EMPLOYER": "ETA-123-DEF-PENSION-PLAN ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN ETA-123-DEF-REGISTERED-PENSION-PLAN ETA-123-PRESCRIBED",
    "ETA-123-DEF-PATRONAGE-DIVIDEND": "ETA-123-PERSON",
    "ETA-123-DEF-PENSION-ENTITY": "ETA-123-DEF-PENSION-PLAN",
    "ETA-123-DEF-PENSION-PLAN": "ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN ETA-123-DEF-REGISTERED-PENSION-PLAN ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-PERSON",
    "ETA-123-DEF-PUBLIC-COLLEGE": "ETA-123-SERVICE",
    "ETA-123-DEF-PUBLIC-SECTOR-BODY": "ETA-123-DEF-PUBLIC-SERVICE-BODY",
    "ETA-123-DEF-RESIDENTIAL-TRAILER-PARK": "ETA-123-BUSINESS ETA-123-MOBILE-HOME ETA-123-PERSON",
    "ETA-123-DEF-SCHOOL-AUTHORITY": "ETA-123-DEF-GOVERNMENT ETA-123-PROVINCE",
    "ETA-123-DEF-SHORT-TERM-ACCOMMODATION": "ETA-123-SERVICE",
    "ETA-123-DEF-SMALL-SUPPLIER": "ETA-123-PERSON",
    "ETA-123-DEF-TRAILER-PARK": "ETA-123-BUSINESS ETA-123-INDIVIDUAL ETA-123-MOBILE-HOME ETA-123-PERSON",
    "ETA-123-EXCLUSIVE": "ETA-123-FINANCIAL",
    "ETA-123-FINANCIAL": "ETA-123-PERSON",
    "ETA-123-IMPROVEMENT": "ETA-123-DEF-GOODS",
    "ETA-123-INDIVIDUAL": "ETA-123-PERSON",
    "ETA-123-LISTED": "ETA-123-PERSON",
    "ETA-123-PARTICIPATING-PROV": "ETA-123-DEF-GOVERNMENT",
    "ETA-123-PROPERTY": "ETA-123-DEF-MONEY",
    "ETA-123-RES-COMPLEX": "ETA-123-DEF-COMMON-LAW-PARTNER ETA-123-DEF-RESIDENTIAL-TRAILER-PARK",
    "ETA-123-SERVICE": "ETA-123-DEF-EMPLOYEE ETA-123-DEF-EMPLOYER ETA-123-DEF-MONEY ETA-123-DEF-OFFICE",
    "ETA-123-TAX-RATE": "ETA-123-DEF-GOVERNMENT",
    "ETA-123-TAXATION-YEAR": "ETA-123-PERSON",
    "ETA-149-LISTED": "ETA-123-2-CANADA ETA-123-BUSINESS ETA-123-DEF-MONEY ETA-123-FINANCIAL ETA-123-PERSON ETA-123-PROVINCE ETA-123-SERVICE",
    "ETA-167.11-SUPPLY": "ETA-123-2-CANADA ETA-123-BUSINESS ETA-123-PERSON",
    "ETA-225.2-SELECTED": "ETA-123-FINANCIAL",
    "ETA-244-ELECTED": "ETA-123-PERSON",
    "ETA-244-FILE": "ETA-123-MINISTER ETA-123-PRESCRIBED",
    "ETA-244-PERIOD": "ETA-123-INDIVIDUAL",
    "ETA-244-REVOKE": "ETA-123-PERSON",
    "ETA-244.1-CEASE": "ETA-123-PERSON ETA-123-REPORTING-PERIOD",
    "ETA-244.1-ILP": "ETA-123-FINANCIAL ETA-123-PERSON ETA-123-REPORTING-PERIOD",
    "ETA-244.1-SPECIAL": "ETA-123-PERSON ETA-123-REPORTING-PERIOD",
    "ETA-244.1-START": "ETA-123-PERSON",
    "ETA-252-2": "ETA-123-PERSON",
    "ETA-252-3-A": "ETA-123-SUPPLY",
    "ETA-252-3-B": "ETA-123-SUPPLY",
    "ETA-252.2-GATE": "ETA-123-PERSON ETA-123-PROPERTY ETA-123-TAX",
    "ETA-252.3-SITE": "ETA-123-PERSON ETA-123-SUPPLY",
    "ETA-252.3-SUPPLIES": "ETA-123-PERSON ETA-123-SUPPLY",
    "ETA-252.4-1-D": "ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-252.4-1-E": "ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-252.4-2": "ETA-123-SUPPLY",
    "ETA-252.4-2-BAR": "ETA-123-SUPPLY",
    "ETA-252.4-3": "ETA-123-MINISTER ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-252.4-4": "ETA-123-DEF-SHORT-TERM-ACCOMMODATION ETA-123-PERSON ETA-123-RECIPIENT ETA-123-SUPPLIER ETA-123-SUPPLY ETA-123-TAX",
    "ETA-252.4-4-BAR": "ETA-123-DEF-SHORT-TERM-ACCOMMODATION ETA-123-PERSON ETA-123-RECIPIENT ETA-123-RELATED-CONV ETA-123-SUPPLIER ETA-123-SUPPLY ETA-123-TAX ETA-252.4-CAMP",
    "ETA-252.4-5": "ETA-123-PERSON",
    "ETA-252.4-CAMP": "ETA-123-SERVICE ETA-252.4-TOUR",
    "ETA-252.41-1-A": "ETA-123-MINISTER ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-252.41-1-B": "ETA-123-PERSON ETA-123-PERSONAL-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-252.41-2-FILE": "ETA-123-NON-RESIDENT ETA-123-PERSON ETA-123-SUPPLY ETA-123-TAX",
    "ETA-252.41-2-INT": "ETA-123-MINISTER ETA-123-NON-RESIDENT ETA-123-PERSON ETA-123-SUPPLY ETA-123-TAX",
    "ETA-252.41-2-PAY": "ETA-123-PERSON ETA-123-SUPPLY",
    "ETA-253-1": "ETA-123-2-CANADA ETA-123-LISTED ETA-123-MINISTER ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-253-2": "ETA-123-INDIVIDUAL ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-SERVICE ETA-123-TAX",
    "ETA-253-6": "ETA-123-DEF-ASSESSMENT",
    "ETA-254-2-H": "ETA-123-INDIVIDUAL",
    "ETA-254-2-I": "ETA-123-INDIVIDUAL",
    "ETA-254-2.1-F": "ETA-123-CONSIDERATION ETA-123-INDIVIDUAL",
    "ETA-254-2.1-G": "ETA-123-INDIVIDUAL",
    "ETA-254-4": "ETA-123-INDIVIDUAL ETA-123-RES-CONDO-UNIT ETA-123-SALE ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-254-5-A": "ETA-123-MINISTER",
    "ETA-254-6": "ETA-123-INDIVIDUAL ETA-123-RES-CONDO-UNIT ETA-254-SINGLE",
    "ETA-254-SINGLE": "ETA-123-SUPPLY",
    "ETA-254.1-2-H": "ETA-123-CONSIDERATION ETA-123-INDIVIDUAL ETA-123-SALE ETA-123-SUPPLY",
    "ETA-254.1-2-I": "ETA-123-SUPPLY",
    "ETA-254.1-2.1-F": "ETA-123-CONSIDERATION ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-INDIVIDUAL",
    "ETA-254.1-2.1-G": "ETA-123-CONSIDERATION ETA-123-DEF-FAIR-MARKET-VALUE",
    "ETA-254.1-2.2": "ETA-123-RES-COMPLEX ETA-123-SUPPLY ETA-123-TAX",
    "ETA-254.1-3": "ETA-123-INDIVIDUAL ETA-123-RES-COMPLEX",
    "ETA-254.1-4": "ETA-123-INDIVIDUAL ETA-123-RES-CONDO-UNIT ETA-123-SUPPLY",
    "ETA-254.1-5-A": "ETA-123-MINISTER ETA-123-REPORTING-PERIOD",
    "ETA-254.1-6": "ETA-123-INDIVIDUAL ETA-123-RES-COMPLEX",
    "ETA-254.1-CONS": "ETA-123-INDIVIDUAL ETA-123-SALE ETA-123-SUPPLY",
    "ETA-254.1-REL": "ETA-123-INDIVIDUAL",
    "ETA-254.1-SINGLE": "ETA-123-RES-UNIT ETA-123-SUPPLY",
    "ETA-255-2.1-F": "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-INDIVIDUAL ETA-123-RES-COMPLEX",
    "ETA-255-2.1-G": "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-RES-COMPLEX",
    "ETA-255-3": "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-INDIVIDUAL",
    "ETA-255-REL": "ETA-123-INDIVIDUAL",
    "ETA-256-2-FIVE": "ETA-123-DEF-SUBSTANTIAL-RENOVATION ETA-123-EXEMPT-SUPPLY ETA-123-FLOATING-HOME ETA-123-IMPROVEMENT ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-MOBILE-HOME ETA-123-PERSON ETA-123-RECIPIENT ETA-123-SALE ETA-123-SUPPLY",
    "ETA-256-2-MIXED": "ETA-123-DEF-SUBSTANTIAL-RENOVATION ETA-123-EXEMPT-SUPPLY ETA-123-FLOATING-HOME ETA-123-IMPROVEMENT ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-MOBILE-HOME ETA-123-PERSON ETA-123-RECIPIENT ETA-123-SALE ETA-123-SUPPLY",
    "ETA-256-2-SIX": "ETA-123-DEF-SUBSTANTIAL-RENOVATION ETA-123-EXEMPT-SUPPLY ETA-123-FLOATING-HOME ETA-123-IMPROVEMENT ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-MOBILE-HOME ETA-123-PERSON ETA-123-RECIPIENT ETA-123-SALE ETA-123-SUPPLY",
    "ETA-256-2.1": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-RES-COMPLEX ETA-123-RES-CONDO-UNIT ETA-256-SINGLE",
    "ETA-256-2.11": "ETA-123-INDIVIDUAL ETA-123-RES-COMPLEX ETA-123-TAX",
    "ETA-256-2.2": "ETA-123-2-CANADA ETA-123-EXEMPT-SUPPLY ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-SALE ETA-123-SUPPLIER",
    "ETA-256-3": "ETA-123-DEF-SUBSTANTIAL-RENOVATION ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-RES-COMPLEX",
    "ETA-256-REL": "ETA-123-INDIVIDUAL",
    "ETA-256-SINGLE": "ETA-123-RES-UNIT ETA-123-SUPPLY",
    "ETA-256.1-1": "ETA-123-EXEMPT-SUPPLY ETA-123-IMPROVEMENT ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY ETA-123-RES-COMPLEX ETA-123-RES-UNIT ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-256.1-2": "ETA-123-PERSON ETA-123-PROPERTY ETA-123-SUPPLY",
    "ETA-256.2-10": "ETA-123-DEF-SUBSTANTIAL-RENOVATION ETA-123-PERSON ETA-123-RES-COMPLEX ETA-123-RES-UNIT ETA-123-SALE ETA-123-SUPPLY",
    "ETA-256.2-2.01": "ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-RES-COMPLEX ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-2.1": "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-3": "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-DEF-SINGLE-UNIT-RESIDENTIAL-COMPLEX ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-PERSON ETA-123-RECIPIENT ETA-123-RES-COMPLEX ETA-123-RES-CONDO-UNIT ETA-123-RES-UNIT ETA-123-SALE ETA-123-SUPPLIER ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-3.1": "ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-REAL-PROPERTY ETA-123-RES-COMPLEX ETA-123-SALE ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-3.2": "ETA-123-SUPPLIER",
    "ETA-256.2-3.3": "ETA-123-DEF-SUBSTANTIAL-RENOVATION ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-RES-COMPLEX ETA-123-RES-UNIT ETA-123-SALE ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-3.4": "ETA-123-BUILDER ETA-123-DEF-SUBSTANTIAL-RENOVATION ETA-123-PERSON ETA-123-RES-COMPLEX ETA-123-RES-UNIT ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-4": "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-DEF-SINGLE-UNIT-RESIDENTIAL-COMPLEX ETA-123-EXEMPT-SUPPLY ETA-123-MINISTER ETA-123-PERSON ETA-123-RECIPIENT ETA-123-RES-COMPLEX ETA-123-RES-CONDO-UNIT ETA-123-RES-UNIT ETA-123-SALE ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-5": "ETA-123-DEF-COOPERATIVE-HOUSING-CORPORATION ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-DEF-SINGLE-UNIT-RESIDENTIAL-COMPLEX ETA-123-EXEMPT-SUPPLY ETA-123-MINISTER ETA-123-PERSON ETA-123-RECIPIENT ETA-123-RES-COMPLEX ETA-123-RES-CONDO-UNIT ETA-123-RES-UNIT ETA-123-SALE ETA-123-SUPPLIER ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-6": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-EXEMPT-SUPPLY ETA-123-INDIVIDUAL ETA-123-MINISTER ETA-123-PERSON ETA-123-RES-UNIT ETA-123-SALE ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-6.1": "ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-256.2-7": "ETA-123-EXEMPT-SUPPLY ETA-123-PERSON ETA-123-REPORTING-PERIOD ETA-123-RES-COMPLEX ETA-123-SUPPLY ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-256.2-8-A": "ETA-123-RES-UNIT",
    "ETA-256.2-8-B": "ETA-123-DEF-SINGLE-UNIT-RESIDENTIAL-COMPLEX ETA-123-RES-COMPLEX ETA-123-RES-UNIT",
    "ETA-256.2-9": "ETA-123-PERSON ETA-123-TAX",
    "ETA-256.2-9.1": "ETA-123-PERSON ETA-123-SUPPLIER ETA-123-TAX",
    "ETA-256.2-AREA": "ETA-123-RES-COMPLEX ETA-123-RES-UNIT",
    "ETA-256.2-CONTENT": "ETA-123-PROPERTY ETA-123-TAX",
    "ETA-256.2-FIRST": "ETA-123-RES-COMPLEX ETA-123-RES-UNIT",
    "ETA-256.2-SELF": "ETA-123-INDIVIDUAL ETA-123-RES-UNIT",
    "ETA-256.2-UNIT": "ETA-123-INDIVIDUAL ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-RECIPIENT ETA-123-RES-COMPLEX ETA-123-RES-UNIT ETA-123-SALE ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-256.21-1": "ETA-123-DEF-GOVERNMENT ETA-123-HARMONIZATION-AGMT ETA-123-MINISTER ETA-123-NEW-HVAT-SYSTEM ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY",
    "ETA-256.21-10": "ETA-123-DEF-ASSESSMENT ETA-123-MINISTER",
    "ETA-256.21-2": "ETA-123-PERSON ETA-123-PRESCRIBED",
    "ETA-256.21-3": "ETA-123-INDIVIDUAL ETA-123-PERSON ETA-123-PRESCRIBED",
    "ETA-256.21-4-A": "ETA-123-MINISTER ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-REPORTING-PERIOD",
    "ETA-256.21-5": "ETA-123-PERSON",
    "ETA-256.21-6": "ETA-123-NEW-HVAT-SYSTEM ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROVINCE",
    "ETA-256.21-7": "ETA-123-MINISTER ETA-123-PARTICIPATING-PROV ETA-123-PRESCRIBED",
    "ETA-256.21-8": "ETA-123-MINISTER",
    "ETA-256.21-9": "ETA-123-PERSON",
    "ETA-256.3-2": "ETA-123-RES-UNIT",
    "ETA-256.3-3": "ETA-123-PARTICIPATING-PROV",
    "ETA-256.3-4-I": "ETA-123-PARTICIPATING-PROV",
    "ETA-256.3-4-II": "ETA-123-RES-UNIT",
    "ETA-256.3-5": "ETA-123-INDIVIDUAL",
    "ETA-256.3-6": "ETA-123-INDIVIDUAL ETA-123-RES-COMPLEX ETA-123-SUPPLY",
    "ETA-256.3-7": "ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-256.4-3": "ETA-123-INDIVIDUAL",
    "ETA-256.4-4": "ETA-123-PERSON ETA-123-RES-COMPLEX ETA-123-TAX",
    "ETA-256.5-2": "ETA-123-INDIVIDUAL",
    "ETA-256.5-3": "ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-256.6-1-OTHER": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-RES-CONDO-UNIT",
    "ETA-256.6-1-PART": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-RES-CONDO-UNIT",
    "ETA-256.6-2": "ETA-123-RES-COMPLEX ETA-123-TAX",
    "ETA-256.7-2": "ETA-123-RES-UNIT",
    "ETA-256.7-3": "ETA-123-PARTICIPATING-PROV",
    "ETA-256.7-4-I": "ETA-123-PARTICIPATING-PROV",
    "ETA-256.7-4-II": "ETA-123-RES-UNIT",
    "ETA-256.7-5": "ETA-123-INDIVIDUAL",
    "ETA-256.7-6": "ETA-123-INDIVIDUAL ETA-123-RES-COMPLEX ETA-123-SUPPLY",
    "ETA-256.7-7": "ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-256.71-3": "ETA-123-INDIVIDUAL",
    "ETA-256.71-4": "ETA-123-PERSON ETA-123-RES-COMPLEX ETA-123-TAX",
    "ETA-256.72-2": "ETA-123-INDIVIDUAL",
    "ETA-256.72-3": "ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-256.73-1-OTHER": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-RES-CONDO-UNIT",
    "ETA-256.73-1-PART": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-RES-CONDO-UNIT",
    "ETA-256.73-2": "ETA-123-RES-COMPLEX ETA-123-TAX",
    "ETA-256.74-2": "ETA-123-RES-UNIT",
    "ETA-256.74-3": "ETA-123-PARTICIPATING-PROV",
    "ETA-256.74-4-I": "ETA-123-PARTICIPATING-PROV",
    "ETA-256.74-4-II": "ETA-123-RES-UNIT",
    "ETA-256.74-5": "ETA-123-INDIVIDUAL",
    "ETA-256.74-6": "ETA-123-INDIVIDUAL ETA-123-RES-COMPLEX ETA-123-SUPPLY",
    "ETA-256.74-7": "ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-256.75-3": "ETA-123-INDIVIDUAL",
    "ETA-256.75-4": "ETA-123-PERSON ETA-123-RES-COMPLEX ETA-123-TAX",
    "ETA-256.76-2": "ETA-123-INDIVIDUAL",
    "ETA-256.76-3": "ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-256.77-1-OTHER": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-RES-CONDO-UNIT",
    "ETA-256.77-1-PART": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-RES-CONDO-UNIT",
    "ETA-256.77-2": "ETA-123-RES-COMPLEX ETA-123-TAX",
    "ETA-257-3": "ETA-123-CONSIDERATION ETA-123-PERSON ETA-123-PROVINCE ETA-123-REAL-PROPERTY ETA-123-SUPPLY",
    "ETA-257-LIMIT": "ETA-123-PERSON ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-257.1-3": "ETA-123-CONSIDERATION ETA-123-PERSON ETA-123-PERSONAL-PROPERTY ETA-123-PROVINCE ETA-123-SUPPLY",
    "ETA-258-PLAN": "ETA-123-PROVINCE",
    "ETA-258.1-3": "ETA-123-RECIPIENT ETA-123-REGISTRANT ETA-123-SALE ETA-123-SUPPLIER ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-258.1-4": "ETA-123-MINISTER ETA-123-RECIPIENT ETA-123-REGISTRANT ETA-123-REPORTING-PERIOD ETA-123-SUPPLIER",
    "ETA-258.1-5": "ETA-123-RECIPIENT ETA-123-REGISTRANT",
    "ETA-258.1-6-F": "ETA-123-TAX",
    "ETA-258.1-6-G": "ETA-123-PARTICIPATING-PROV ETA-123-TAX ETA-123-TAX-RATE",
    "ETA-258.1-7": "ETA-123-CONSIDERATION ETA-123-INDIVIDUAL ETA-123-RECIPIENT ETA-123-REGISTRANT ETA-123-SUPPLIER ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-258.1-VEHICLE": "ETA-123-INDIVIDUAL",
    "ETA-258.2-D": "ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-258.2-E": "ETA-123-PARTICIPATING-PROV ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX ETA-123-TAX-RATE",
    "ETA-259-10": "ETA-123-PERSON",
    "ETA-259-11": "ETA-123-PERSON ETA-123-REGISTRANT",
    "ETA-259-12": "ETA-123-PERSON ETA-123-PRESCRIBED",
    "ETA-259-13": "ETA-123-MINISTER",
    "ETA-259-14": "ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-TAX",
    "ETA-259-15": "ETA-123-DEF-FAIR-MARKET-VALUE ETA-123-PERSON ETA-123-PROPERTY ETA-123-SUPPLY",
    "ETA-259-2": "ETA-123-PERSON",
    "ETA-259-2.1": "ETA-123-PROVINCE ETA-123-SERVICE",
    "ETA-259-3-GENERAL": "ETA-123-LISTED ETA-123-MINISTER ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-TAX",
    "ETA-259-3-PRESCRIBED": "ETA-123-LISTED ETA-123-MINISTER ETA-123-NEW-HVAT-SYSTEM ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-TAX ETA-259-PROVRATE",
    "ETA-259-3-PROV-COMP": "ETA-123-FISCAL-YEAR ETA-123-LISTED ETA-123-NEW-HVAT-SYSTEM ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-TAX ETA-259-NCT ETA-259-SELECTED",
    "ETA-259-4-A": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-4-B": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-4-B-PRESC": "ETA-123-NEW-HVAT-SYSTEM ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX ETA-259-PROVRATE",
    "ETA-259-4-PROV-COMP": "ETA-123-NEW-HVAT-SYSTEM ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-4.01": "ETA-123-PERSON ETA-123-TAX",
    "ETA-259-4.1-OTHER": "ETA-123-DEF-HOSPITAL-AUTHORITY ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-SERVICE ETA-123-TAX ETA-259-EXTERNAL ETA-259-OP",
    "ETA-259-4.1-PRESC": "ETA-123-DEF-HOSPITAL-AUTHORITY ETA-123-NEW-HVAT-SYSTEM ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-SERVICE ETA-123-TAX ETA-259-EXTERNAL ETA-259-FEDRATE ETA-259-OP ETA-259-PROVRATE",
    "ETA-259-4.11": "ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-259-4.12": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-4.2": "ETA-123-PERSON ETA-123-TAX",
    "ETA-259-4.21": "ETA-123-PERSON ETA-123-TAX",
    "ETA-259-4.3": "ETA-123-NEW-HVAT-SYSTEM ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE",
    "ETA-259-5": "ETA-123-PERSON ETA-123-REGISTRANT",
    "ETA-259-5.1-E": "ETA-123-MINISTER ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLIER ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-5.1-F-I": "ETA-123-MINISTER ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLIER ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-5.1-F-II": "ETA-123-MINISTER ETA-123-MONTH ETA-123-PERSON ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-SUPPLIER ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-5.1-G": "ETA-123-MINISTER ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLIER ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259-6": "ETA-123-PERSON",
    "ETA-259-6.1": "ETA-123-MONTH ETA-123-PERSON ETA-123-PROPERTY ETA-123-REGISTRANT ETA-123-SERVICE ETA-123-TAX",
    "ETA-259-7": "ETA-123-DEF-IMPORT ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-259-8": "ETA-123-DEF-IMPORT ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-259-ANCILLARY": "ETA-123-EXEMPT-SUPPLY ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLIER ETA-123-SUPPLY",
    "ETA-259-CLAIM": "ETA-123-PERSON",
    "ETA-259-FACSUP": "ETA-123-EXEMPT-SUPPLY ETA-123-INDIVIDUAL ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLIER",
    "ETA-259-FEDRATE": "ETA-123-DEF-HOSPITAL-AUTHORITY ETA-123-DEF-SCHOOL-AUTHORITY ETA-123-DEF-UNIVERSITY ETA-259-EXTERNAL ETA-259-OP",
    "ETA-259-HOME": "ETA-123-EXEMPT-SUPPLY ETA-123-INDIVIDUAL ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLIER ETA-259-2.1",
    "ETA-259-MEDFUND": "ETA-123-CONSIDERATION ETA-123-PERSON ETA-123-SERVICE ETA-123-SUPPLIER ETA-123-SUPPLY ETA-259-2 ETA-259-CHARITY",
    "ETA-259-MIDWIFE": "ETA-123-PERSON ETA-123-PROVINCE",
    "ETA-259-MUNI": "ETA-123-MINISTER ETA-123-PERSON ETA-123-SERVICE",
    "ETA-259-NCT": "ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-TAX",
    "ETA-259-PHYS": "ETA-123-PERSON ETA-123-PROVINCE",
    "ETA-259-PROVRATE": "ETA-123-DEF-GOVERNMENT ETA-123-DEF-HOSPITAL-AUTHORITY ETA-123-DEF-SCHOOL-AUTHORITY ETA-123-DEF-UNIVERSITY ETA-123-HARMONIZATION-AGMT ETA-123-NEW-HVAT-SYSTEM ETA-123-PARTICIPATING-PROV ETA-123-PERSON",
    "ETA-259-QUALFUND": "ETA-123-CONSIDERATION ETA-123-EXEMPT-SUPPLY ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY ETA-259-2 ETA-259-CHARITY",
    "ETA-259-SELECTED": "ETA-123-DEF-HOSPITAL-AUTHORITY",
    "ETA-259-SPECSUP": "ETA-123-PERSON ETA-123-PROPERTY ETA-123-SALE ETA-123-SUPPLY ETA-123-TAXABLE-SUPPLY",
    "ETA-259-TAX-CHARGED": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-259.1-3": "ETA-123-TAX ETA-259.1-PERSON",
    "ETA-259.1-4": "ETA-259.1-CLAIM",
    "ETA-259.1-5": "ETA-123-PERSON ETA-259.1-CLAIM",
    "ETA-259.1-BOOK": "ETA-123-PRESCRIBED ETA-123-PROPERTY",
    "ETA-259.1-PERSON": "ETA-123-DEF-CHARITY ETA-123-DEF-GOVERNMENT ETA-123-DEF-MUNICIPALITY ETA-123-DEF-SCHOOL-AUTHORITY ETA-123-DEF-UNIVERSITY ETA-123-PRESCRIBED ETA-123-SERVICE ETA-259.1-NPO",
    "ETA-259.2-2": "ETA-123-DEF-IMPORT",
    "ETA-259.2-3": "ETA-123-TAX ETA-259.2-CLAIM ETA-259.2-LEGION",
    "ETA-259.2-4": "ETA-259.2-CLAIM ETA-259.2-LEGION",
    "ETA-261-1": "ETA-123-MINISTER ETA-123-PERSON ETA-123-TAX",
    "ETA-261-2": "ETA-123-MINISTER ETA-123-PERSON ETA-123-REPORTING-PERIOD ETA-123-TAX",
    "ETA-261-2.1": "ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-SUPPLY",
    "ETA-261-3": "ETA-123-PERSON",
    "ETA-261-4": "ETA-123-PERSON",
    "ETA-261-5": "ETA-123-PERSON",
    "ETA-261-6": "ETA-123-PERSON ETA-123-REGISTRANT",
    "ETA-261.01-10": "ETA-123-MINISTER ETA-123-PRESCRIBED",
    "ETA-261.01-12": "ETA-123-DEF-PENSION-PLAN ETA-123-REPORTING-PERIOD",
    "ETA-261.01-2": "ETA-123-MINISTER",
    "ETA-261.01-3.1": "ETA-261.01-CLAIM",
    "ETA-261.01-3.2-A": "ETA-123-TAX ETA-261.01-CLAIM",
    "ETA-261.01-3.2-B": "ETA-123-TAX ETA-261.01-CLAIM",
    "ETA-261.01-5": "ETA-123-DEF-PENSION-PLAN ETA-261.01-CLAIM",
    "ETA-261.01-6-A": "ETA-123-DEF-PENSION-PLAN ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN ETA-123-DEF-REGISTERED-PENSION-PLAN ETA-261.01-CLAIM",
    "ETA-261.01-6-B": "ETA-123-DEF-PENSION-PLAN ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN ETA-123-DEF-REGISTERED-PENSION-PLAN ETA-261.01-ACTIVE ETA-261.01-CLAIM ETA-261.01-EMPLOYEE-CONTRIB ETA-261.01-EMPLOYER-CONTRIB ETA-261.01-QUAL",
    "ETA-261.01-7": "ETA-123-DEF-PENSION-ENTITY ETA-123-DEF-PENSION-PLAN",
    "ETA-261.01-8": "ETA-123-DEF-PENSION-PLAN ETA-123-MINISTER ETA-123-PRESCRIBED ETA-123-REGISTRANT",
    "ETA-261.01-9": "ETA-123-DEF-PENSION-ENTITY ETA-123-DEF-PENSION-PLAN ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN ETA-123-DEF-REGISTERED-PENSION-PLAN ETA-261.01-CLAIM",
    "ETA-261.01-AMOUNT": "ETA-123-DEF-PENSION-ENTITY ETA-123-DEF-PENSION-PLAN ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN ETA-123-DEF-REGISTERED-PENSION-PLAN",
    "ETA-261.01-ELIGIBLE": "ETA-123-DEF-PENSION-ENTITY ETA-123-DEF-PENSION-PLAN ETA-123-PARTICIPATING-PROV ETA-123-PROPERTY ETA-123-RES-COMPLEX ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-261.01-EMPLOYEE-CONTRIB": "ETA-123-DEF-POOLED-REGISTERED-PENSION-PLAN ETA-123-DEF-PRPP-ADMINISTRATOR",
    "ETA-261.01-EXCESS": "ETA-123-DEF-PENSION-ENTITY ETA-123-TAX ETA-261.01-CLAIM",
    "ETA-261.01-PROV": "ETA-123-DEF-PENSION-ENTITY ETA-123-PARTICIPATING-PROV ETA-123-TAX-RATE ETA-123-TAXATION-YEAR",
    "ETA-261.01-QUAL": "ETA-123-DEF-PENSION-ENTITY ETA-123-DEF-PENSION-PLAN",
    "ETA-261.01-QUAL-EMPLOYER": "ETA-123-DEF-PENSION-PLAN",
    "ETA-261.01-RECOVERABLE": "ETA-123-PERSON ETA-123-TAX ETA-261.01-CLAIM",
    "ETA-261.01-RECOVERY": "ETA-123-PERSON ETA-123-REPORTING-PERIOD ETA-123-TAX",
    "ETA-261.01-REMAINDER": "ETA-123-DEF-PENSION-ENTITY ETA-261.01-CLAIM",
    "ETA-261.1-2": "ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY",
    "ETA-261.1-REBATE": "ETA-123-2-CANADA ETA-123-FLOATING-HOME ETA-123-MINISTER ETA-123-MOBILE-HOME ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PERSONAL-PROPERTY ETA-123-PROPERTY ETA-123-PROVINCE ETA-123-SALE ETA-123-SUPPLY",
    "ETA-261.2-REBATE": "ETA-123-DEF-IMPORT ETA-123-MINISTER ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PROPERTY ETA-123-PROVINCE",
    "ETA-261.3-NET": "ETA-123-2-CANADA ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PERSONAL-PROPERTY ETA-123-PRESCRIBED ETA-123-RECIPIENT ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-261.3-REBATE": "ETA-123-2-CANADA ETA-123-MINISTER ETA-123-PARTICIPATING-PROV ETA-123-PERSON ETA-123-PERSONAL-PROPERTY ETA-123-RECIPIENT ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-261.31-3": "ETA-123-PRESCRIBED",
    "ETA-261.31-4": "ETA-123-DEF-SEGREGATED-FUND ETA-123-MINISTER ETA-123-PRESCRIBED ETA-123-REPORTING-PERIOD",
    "ETA-261.31-5": "ETA-123-DEF-SEGREGATED-FUND ETA-123-PRESCRIBED ETA-123-SUPPLY ETA-123-TAX ETA-123-TAXABLE-SUPPLY",
    "ETA-261.31-6": "ETA-123-DEF-SEGREGATED-FUND ETA-123-MINISTER ETA-123-REPORTING-PERIOD",
    "ETA-261.31-7": "ETA-123-DEF-SEGREGATED-FUND ETA-123-REPORTING-PERIOD",
    "ETA-261.31-REBATE": "ETA-123-FINANCIAL ETA-123-MINISTER ETA-123-PERSON",
    "ETA-261.31-SERIES": "ETA-123-FINANCIAL ETA-123-LISTED ETA-123-PERSON ETA-123-PRESCRIBED ETA-123-SELECTED-LISTED ETA-123-TAX",
    "ETA-261.4-2": "ETA-123-TAX",
    "ETA-263": "ETA-123-TAX",
    "ETA-263.01-1": "ETA-123-PERSON ETA-123-PROPERTY ETA-123-SELECTED-LISTED ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-263.01-2": "ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY",
    "ETA-263.01-3": "ETA-123-2-CANADA ETA-123-PERSON ETA-123-PROPERTY ETA-123-SERVICE ETA-123-SUPPLY ETA-123-TAX",
    "ETA-263.01-4": "ETA-123-PERSON ETA-123-TAX",
    "ETA-263.2": "ETA-123-PERSON ETA-123-SUPPLY",
    "ETA-263.3-2": "ETA-123-INDIVIDUAL",
    "ETA-263.3-3": "ETA-123-INDIVIDUAL",
    "ETA-263.4-1": "ETA-123-BUILDER",
    "ETA-263.4-3": "ETA-123-RES-COMPLEX",
    "ETA-263.4-4": "ETA-123-BUILDER ETA-123-INDIVIDUAL ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-263.4-5": "ETA-123-BUILDER ETA-123-INDIVIDUAL ETA-123-PERSON ETA-123-RES-COMPLEX",
    "ETA-264-2": "ETA-123-PERSON",
}
for row in DATA:
    row["defLinks"].extend(direct_definitions.get(row["id"], "").split())
    if row["id"] in {"ETA-256.2-3", "ETA-256.2-4", "ETA-256.2-5"}:
        row["conditions"].append(transition_scope)
        row["statement"] += " Under s. 125 treat a negative result of the separate A1 × A2 formula as zero before comparing it with $6,300."
        row["defLinks"].append("ETA-256.2-6.1")

# Section 125 applies to each completed fixed-divisor builder amount,
# including the separate additional rebate under 256.71(2)(f).
for row in DATA:
    if row["provision"] in {"256.4(2)(f)", "256.71(2)(f)", "256.75(2)(f)"}:
        row["formula"] = greater(lit(0), row["formula"])
        row["statement"] += " Under s. 125 treat a negative result of this formula as zero."
    if row["id"] == "ETA-123-DEF-DESIGNATED-MUNICIPAL-PROPERTY":
        row["defLinks"].append("ETA-123-EXCLUSIVE")

# Keep the complex distinct from the units counted within it.
DATA.append(rule("ETA-123-DEF-CONDOMINIUM-COMPLEX", "123(1)", "123", "definition", "the Act",
                 "A condominium complex is a residential complex containing at least two residential condominium units.",
                 quote="condominium complex means a residential complex that contains more than one residential condominium unit",
                 def_links=["ETA-123-RES-COMPLEX", "ETA-123-RES-CONDO-UNIT"]))

COMBOS = [("ETA-252-1","252.2","subjectTo"), ("ETA-252-3-B","252(2)","exception"),
          ("ETA-254-2-I","254(3)","subjectTo")]
EVALUATOR = """
private def housingAmount (r : Rule) (tax consideration : Amount) : Amount :=
  evalExpr [("taxPaid", tax), ("totalConsideration", consideration)]
    (r.formula.getD (.lit (Amount.ofInt 0)))
"""
GOLDEN = [
    ('ontario_psb_provincial_component', 'amountEq (evalExpr [("specifiedProvincialRate", ⟨82,100⟩), ("qualifyingAmount", ⟨200,1⟩), ("intendedShare", ⟨1,4⟩)] (rule_ETA_259_3_PROV_COMP.formula.getD (.lit ⟨0,1⟩))) ⟨41,1⟩ = true'),
    ('ns_municipal_designated_component', 'amountEq (evalExpr [("specifiedProvincialRate", ⟨5714,10000⟩), ("qualifyingAmount", ⟨200,1⟩), ("intendedShare", ⟨1,2⟩)] (rule_ETA_259_4_PROV_COMP.formula.getD (.lit ⟨0,1⟩))) ⟨5714,100⟩ = true'),
    ('provincial_net', 'amountEq (evalExpr [("actualProvincialTax", ⟨80,1⟩), ("allocationTotal", ⟨20,1⟩)] (rule_ETA_261_3_NET.formula.getD (.lit ⟨0,1⟩))) ⟨60,1⟩ = true'),
    ('provincial_series', 'amountEq (evalExpr [("actualProvincialTax", ⟨80,1⟩), ("comparisonTax", ⟨50,1⟩), ("seriesShare", ⟨1,4⟩)] (rule_ETA_261_31_SERIES.formula.getD (.lit ⟨0,1⟩))) ⟨15,2⟩ = true'),
    ('historic_slfi', 'amountEq (evalExpr [("federalSlfiTax", ⟨140,1⟩), ("provincialAllocation", ⟨1,2⟩), ("provinceRate", ⟨8,100⟩)] (rule_ETA_123_BASIC_SLFI_SEVEN.formula.getD (.lit ⟨0,1⟩))) ⟨80,1⟩ = true'),
    ('entry_content', 'amountEq (evalExpr [("grossContent", ⟨115,1⟩), ("excludedContent", ⟨15,1⟩), ("valueRatio", ⟨1,2⟩)] (rule_ETA_123_BASIC_B.formula.getD (.lit ⟨0,1⟩))) ⟨50,1⟩ = true'),
    ('content_ratio_cap', 'amountEq (evalExpr [("grossContent", ⟨160,1⟩), ("excludedContent", ⟨40,1⟩), ("valueRatio", ⟨5,4⟩)] (rule_ETA_123_BASIC_A.formula.getD (.lit ⟨0,1⟩))) ⟨120,1⟩ = true'),
    ('ordinary_content', 'amountEq (evalExpr [("grossContent", ⟨160,1⟩), ("excludedContent", ⟨40,1⟩), ("valueRatio", ⟨3,4⟩)] (rule_ETA_123_BASIC_A.formula.getD (.lit ⟨0,1⟩))) ⟨90,1⟩ = true'),
    ('registered_pension', 'amountEq (evalExpr [("pensionRate", ⟨33,100⟩), ("eligibleBase", ⟨300,1⟩)] (rule_ETA_261_01_AMOUNT.formula.getD (.lit ⟨0,1⟩))) ⟨99,1⟩ = true'),
    ('remaining_pension', 'amountEq (evalExpr [("pensionAmount", ⟨1000,1⟩), ("separateExcess", ⟨80,1⟩)] (rule_ETA_261_01_REMAINDER.formula.getD (.lit ⟨0,1⟩))) ⟨920,1⟩ = true'),
    ('nonqualifying_share', 'amountEq (evalExpr [("pensionAmount", ⟨1000,1⟩), ("provincialPension", ⟨100,1⟩), ("allocationShare", ⟨1,2⟩), ("recoveryRate", ⟨3,4⟩)] (rule_ETA_261_01_9.formula.getD (.lit ⟨0,1⟩))) ⟨825,2⟩ = true'),
    ('mixed_commercial_share', 'amountEq (evalExpr [("pensionAmount", ⟨1000,1⟩), ("provincialPension", ⟨100,1⟩), ("electedShare", ⟨2,5⟩), ("allocationShare", ⟨1,2⟩), ("recoveryRate", ⟨3,4⟩)] (rule_ETA_261_01_6_B.formula.getD (.lit ⟨0,1⟩))) ⟨165,1⟩ = true'),
    ('all_commercial_share', 'amountEq (evalExpr [("pensionAmount", ⟨1000,1⟩), ("provincialPension", ⟨100,1⟩), ("electedShare", ⟨2,5⟩)] (rule_ETA_261_01_5.formula.getD (.lit ⟨0,1⟩))) ⟨440,1⟩ = true'),
    ('pension_net', 'amountEq (evalExpr [("pensionAmount", ⟨1000,1⟩), ("employerShares", ⟨100,1⟩)] (rule_ETA_261_01_2.formula.getD (.lit ⟨0,1⟩))) ⟨900,1⟩ = true'),
    ('legion_tax', 'amountEq (evalExpr [("eligibleTax", ⟨77,1⟩)] (rule_ETA_259_2_2.formula.getD (.lit ⟨0,1⟩))) ⟨77,1⟩ = true'),
    ('legal_aid', 'amountEq (evalExpr [("eligibleTax", ⟨65,1⟩)] (rule_ETA_258_2_A.formula.getD (.lit ⟨0,1⟩))) ⟨65,1⟩ = true'),
    ('nonregistrant_cap', 'amountEq (evalExpr [("basicContent", ⟨600,1⟩), ("saleTax", ⟨480,1⟩)] (rule_ETA_257_1.formula.getD (.lit ⟨0,1⟩))) ⟨480,1⟩ = true'),
    ('late_2008_rental', 'amountEq (evalExpr [("totalConsideration", ⟨200000,1⟩), ("entitlement", ⟨5040,1⟩)] (rule_ETA_256_74_2.formula.getD (.lit ⟨0,1⟩))) ⟨1160,1⟩ = true'),
    ('late_2008_basic', 'amountEq (evalExpr [("totalConsideration", ⟨200000,1⟩), ("entitlement", ⟨5040,1⟩)] (rule_ETA_256_74_1.formula.getD (.lit ⟨0,1⟩))) ⟨2000,1⟩ = true'),
    ('early_2008_rental', 'amountEq (evalExpr [("totalConsideration", ⟨200000,1⟩), ("entitlement", ⟨5040,1⟩)] (rule_ETA_256_7_2.formula.getD (.lit ⟨0,1⟩))) ⟨1280,1⟩ = true'),
    ('early_2008_basic', 'amountEq (evalExpr [("totalConsideration", ⟨200000,1⟩), ("entitlement", ⟨5040,1⟩)] (rule_ETA_256_7_1.formula.getD (.lit ⟨0,1⟩))) ⟨2000,1⟩ = true'),
    ('newfoundland_other_activities', 'amountEq (evalExpr [("additionApplies", ⟨1,1⟩), ("ordinaryEntitlement", ⟨70,1⟩), ("hypotheticalEntitlement", ⟨30,1⟩)] (rule_ETA_259_4_3.formula.getD (.lit ⟨0,1⟩))) ⟨100,1⟩ = true'),
    ('multi_builder', 'amountEq (evalExpr [("buildingPrice", ⟨230000,1⟩), ("possessionValue", ⟨300000,1⟩), ("ordinaryEntitlement", ⟨5040,1⟩), ("entitlement", ⟨1400,1⟩)] (rule_ETA_256_6_1_PART.formula.getD (.lit ⟨0,1⟩))) ⟨800,1⟩ = true'),
    ('multi_purchaser', 'amountEq (evalExpr [("buildingPrice", ⟨230000,1⟩), ("possessionValue", ⟨300000,1⟩), ("ordinaryEntitlement", ⟨5040,1⟩), ("entitlement", ⟨1400,1⟩)] (rule_ETA_256_5_1_F_PART.formula.getD (.lit ⟨0,1⟩))) ⟨1280,1⟩ = true'),
    ('builder_transition', 'amountEq (evalExpr [("buildingPrice", ⟨230000,1⟩), ("possessionValue", ⟨300000,1⟩), ("ordinaryEntitlement", ⟨5040,1⟩), ("entitlement", ⟨1400,1⟩)] (rule_ETA_256_4_1_F_PART.formula.getD (.lit ⟨0,1⟩))) ⟨800,1⟩ = true'),
    ('leased_transition', 'amountEq (evalExpr [("buildingPrice", ⟨230000,1⟩), ("possessionValue", ⟨300000,1⟩), ("ordinaryEntitlement", ⟨5040,1⟩), ("entitlement", ⟨1400,1⟩)] (rule_ETA_256_4_1_E_PART.formula.getD (.lit ⟨0,1⟩))) ⟨1280,1⟩ = true'),
    ('transition_coop', 'amountEq (evalExpr [("totalConsideration", ⟨200000,1⟩), ("entitlement", ⟨5040,1⟩), ("taxPaid", ⟨14000,1⟩)] (rule_ETA_256_3_4_II.formula.getD (.lit ⟨0,1⟩))) ⟨1280,1⟩ = true'),
    ('transition_rental', 'amountEq (evalExpr [("totalConsideration", ⟨200000,1⟩), ("entitlement", ⟨5040,1⟩), ("taxPaid", ⟨14000,1⟩)] (rule_ETA_256_3_2.formula.getD (.lit ⟨0,1⟩))) ⟨1280,1⟩ = true'),
    ('transition_basic', 'amountEq (evalExpr [("totalConsideration", ⟨200000,1⟩), ("entitlement", ⟨5040,1⟩), ("taxPaid", ⟨14000,1⟩)] (rule_ETA_256_3_1.formula.getD (.lit ⟨0,1⟩))) ⟨2000,1⟩ = true'),
    ('landlord_net', 'amountEq (evalExpr [("acquisitionTax", ⟨9000,1⟩), ("improvementTax", ⟨1000,1⟩), ("otherEntitlements", ⟨2500,1⟩)] (rule_ETA_256_1_1.formula.getD (.lit ⟨0,1⟩))) ⟨7500,1⟩ = true'),
    ('rental_unit', 'amountEq (evalExpr [("federalTax165_1", ⟨60000,1⟩), ("taxShare", ⟨1,4⟩), ("unitValue", ⟨400000,1⟩)] (rule_ETA_256_2_3.formula.getD (.lit ⟨0,1⟩))) ⟨2700,1⟩ = true'),
    ('purpose_built', 'amountEq (evalExpr [("taxPaid", ⟨60000,1⟩), ("floorShare", ⟨1,4⟩)] (rule_ETA_256_2_3_2.formula.getD (.lit ⟨0,1⟩))) ⟨15000,1⟩ = true'),
    ('student_unit', 'amountEq (evalExpr [("hypotheticalEntitlement", ⟨8000,1⟩), ("floorShare", ⟨1,4⟩)] (rule_ETA_256_2_3_4.formula.getD (.lit ⟨0,1⟩))) ⟨2000,1⟩ = true'),
    ('rental_buyer_credits', 'amountEq (evalExpr [("federalTax165_1", ⟨60000,1⟩), ("taxShare", ⟨1,4⟩), ("unitValue", ⟨400000,1⟩), ("ordinaryEntitlement", ⟨400,1⟩), ("extraEntitlement", ⟨300,1⟩)] (rule_ETA_256_2_4.formula.getD (.lit ⟨0,1⟩))) ⟨2000,1⟩ = true'),
    ('rental_land', 'amountEq (evalExpr [("landTaxBase", ⟨5000,1⟩), ("siteValue", ⟨100000,1⟩)] (rule_ETA_256_2_6.formula.getD (.lit ⟨0,1⟩))) ⟨900,1⟩ = true'),
    ('psb_overlap_provincial_floor', 'amountEq (evalExpr [("overlapBase", ⟨100,1⟩), ("weightedFederalBase", ⟨60,1⟩), ("federalRate", ⟨83,100⟩), ("weightedProvincialBase", ⟨20,1⟩), ("provincialRate", ⟨40,100⟩)] (rule_ETA_259_4_1_OTHER.formula.getD (.lit ⟨0,1⟩))) ⟨698,10⟩ = true'),
    ('owner_five', 'amountEq (evalExpr [("taxPaid", ⟨22000,1⟩), ("completionValue", ⟨400000,1⟩)] (rule_ETA_256_2_FIVE.formula.getD (.lit ⟨0,1⟩))) ⟨3150,1⟩ = true'),
    ('owner_six', 'amountEq (evalExpr [("taxPaid", ⟨22000,1⟩), ("completionValue", ⟨400000,1⟩)] (rule_ETA_256_2_SIX.formula.getD (.lit ⟨0,1⟩))) ⟨3780,1⟩ = true'),
    ('owner_mixed', 'amountEq (evalExpr [("taxPaid", ⟨30000,1⟩), ("completionValue", ⟨350000,1⟩), ("shareAtSeven", ⟨1,2⟩), ("shareAtSix", ⟨1,2⟩)] (rule_ETA_256_2_MIXED.formula.getD (.lit ⟨0,1⟩))) ⟨8190,1⟩ = true'),
    ('owner_additional', 'amountEq (evalExpr [("taxPaid", ⟨60000,1⟩), ("completionValue", ⟨1250000,1⟩)] (rule_ETA_256_2_1.formula.getD (.lit ⟨0,1⟩))) ⟨25000,1⟩ = true'),
    ('lease_50000_cap', 'amountEq (evalExpr [("buildingPrice", ⟨1050000,1⟩)] (rule_ETA_254_1_2_1_F.formula.getD (.lit ⟨0,1⟩))) ⟨50000,1⟩ = true'),
    ('coop_50000_cap', 'amountEq (evalExpr [("totalConsideration", ⟨1050000,1⟩)] (rule_ETA_255_2_1_F.formula.getD (.lit ⟨0,1⟩))) ⟨50000,1⟩ = true'),
    ("coop_ordinary_mid", "amountEq (housingAmount rule_ETA_255_2_H ⟨0,1⟩ ⟨420000,1⟩) ⟨3150,1⟩ = true"),
    ("coop_additional_mid", "amountEq (housingAmount rule_ETA_255_2_1_G ⟨0,1⟩ ⟨1312500,1⟩) ⟨25000,1⟩ = true"),
    ('lease_lower', 'amountEq (evalExpr [("buildingPrice", ⟨300000,1⟩)] (rule_ETA_254_1_2_H.formula.getD (.lit ⟨0,1⟩))) ⟨5130,1⟩ = true'),
    ('lease_mid', 'amountEq (evalExpr [("buildingPrice", ⟨300000,1⟩), ("possessionValue", ⟨420000,1⟩)] (rule_ETA_254_1_2_I.formula.getD (.lit ⟨0,1⟩))) ⟨2565,1⟩ = true'),
    ('lease_additional', 'amountEq (evalExpr [("buildingPrice", ⟨300000,1⟩), ("ordinaryEntitlement", ⟨5130,1⟩)] (rule_ETA_254_1_2_1_F.formula.getD (.lit ⟨0,1⟩))) ⟨9180,1⟩ = true'),
    ('lease_additional_mid', 'amountEq (evalExpr [("buildingPrice", ⟨1200000,1⟩), ("possessionValue", ⟨1312500,1⟩)] (rule_ETA_254_1_2_1_G.formula.getD (.lit ⟨0,1⟩))) ⟨25000,1⟩ = true'),
    ('public_body_general', 'amountEq (evalExpr [("federalRate", ⟨1,2⟩), ("federalBase", ⟨100,1⟩), ("provincialRate", ⟨1,4⟩), ("provincialBase", ⟨80,1⟩)] (rule_ETA_259_3_GENERAL.formula.getD (.lit ⟨0,1⟩))) ⟨70,1⟩ = true'),
    ('public_body_prescribed', 'amountEq (evalExpr [("federalRate", ⟨1,2⟩), ("federalBase", ⟨100,1⟩), ("prescribedAmount", ⟨12,1⟩)] (rule_ETA_259_3_PRESCRIBED.formula.getD (.lit ⟨0,1⟩))) ⟨62,1⟩ = true'),
    ("first_buyer_after_ordinary", "amountEq (evalExpr [(\"taxPaid\", ⟨15000,1⟩), (\"ordinaryEntitlement\", ⟨5400,1⟩)] (rule_ETA_254_2_1_F.formula.getD (.lit ⟨0,1⟩))) ⟨9600,1⟩ = true"),
    ("first_buyer_at_cap", "amountEq (housingAmount rule_ETA_254_2_1_F ⟨50000,1⟩ ⟨1000000,1⟩) ⟨50000,1⟩ = true"),
    ("first_buyer_mid_phaseout", "amountEq (housingAmount rule_ETA_254_2_1_G ⟨62500,1⟩ ⟨1250000,1⟩) ⟨25000,1⟩ = true"),
    ("ordinary_lower_band", "amountEq (housingAmount rule_ETA_254_2_H ⟨15000,1⟩ ⟨300000,1⟩) ⟨5400,1⟩ = true"),
    ("ordinary_at_cap", "amountEq (housingAmount rule_ETA_254_2_H ⟨17500,1⟩ ⟨350000,1⟩) ⟨6300,1⟩ = true"),
    ("ordinary_mid_phaseout", "amountEq (housingAmount rule_ETA_254_2_I ⟨20000,1⟩ ⟨400000,1⟩) ⟨3150,1⟩ = true"),
    ("ordinary_last_eligible_dollar", "amountEq (housingAmount rule_ETA_254_2_I ⟨2249995,100⟩ ⟨449999,1⟩) ⟨63,1000⟩ = true"),
]
INTERACTIONS = []

def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
    root = ET.parse(path).getroot()
    body = root.find(".//Body")
    texts = {
        section.findtext("Label"): strip_tags(ET.tostring(section, encoding="unicode"))
        for section in body.findall("Section")
    }
    for schedule in root.iter("Schedule"):
        if schedule.findtext(".//Label") == "SCHEDULE VIII":
            texts["Sch. VIII"] = strip_tags(ET.tostring(schedule, encoding="unicode"))
            break
    return texts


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
        "-- Excise Tax Act, Division VI. Private partial draft.",
        "import CaLaw.Rules",
        "",
        "set_option Elab.async false",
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
    # Prove the same eraseDups check incrementally. A symbolic tail keeps the
    # kernel from evaluating later comparisons during an earlier step.
    lines.append("private def seen0 : List String := []")
    steps = []
    for start in range(0, len(names), 6):
        group = rules[start:start + 6]
        ids = [lean_str(row["id"]) for row in group]
        stop = start + len(group)
        seen = " :: ".join(reversed(ids)) + f" :: seen{start}"
        lines.append(f"private def seen{stop} : List String := {seen}")
        prefix = " :: ".join(ids)
        loop = "List.eraseDupsBy.loop ((· == ·) : String → String → Bool)"
        lines.append(f"private theorem scan{start} (tail : List String) : "
                     f"{loop} ({prefix} :: tail) seen{start} = {loop} tail seen{stop} := by rfl")
        steps.append(f"scan{start}")
    lines += ["theorem ids_unique : idsUnique rules = true := by",
              "  unfold idsUnique List.eraseDups List.eraseDupsBy",
              "  change ((" + loop + " (" + " :: ".join(lean_str(r["id"]) for r in rules)
              + " :: []) seen0).length == " + str(len(rules)) + ") = true"]
    for step in steps:
        lines.append(f"  rw [{step}]")
    lines.append("  rfl")
    lines += [
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
    ]
    batches = []
    for start in range(0,len(names),8):
        batch=f"validationBatch{start}"
        lines.append(f"private def {batch} : List Rule := [{', '.join(names[start:start+8])}]")
        batches.append(batch)
    for title, test, predicate in [
        ("overrides_resolve", "overridesResolve rules",
         "(fun (r : Rule) => r.overrides.all (fun o => !o.targetEncoded || rules.any (fun r2 => r2.provision == o.target)))"),
        ("def_links_resolve", "defLinksResolve definitionIds rules",
         "(fun (r : Rule) => r.defLinks.all (fun d => definitionIds.contains d))"),
    ]:
        facts = []
        for batch in batches:
            fact=title+"_"+batch
            lines.append(f"private theorem {fact} : {batch}.all {predicate} = true := by decide")
            facts.append(fact)
        lines += [f"theorem {title} : {test} = true := by",
                  f"  change ({' ++ '.join(batches)} ++ []).all {predicate} = true",
                  "  simp only [List.all_append, "+", ".join(facts)+", List.all_nil, Bool.true_and]"]
    for i, (rid, target, kind) in enumerate(combos):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(target)} .{kind} = true := by decide")
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        for rid, expression in nonzero_examples.items():
            original = f"{lean_name(rid)}.formula.getD (.lit ⟨0,1⟩)"
            if original in stmt:
                stmt = stmt.replace(original, render_expr(expression))
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    for name, stmt in INTERACTIONS:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines += ["", f"end {NAMESPACE}", ""]
    formula_names = [lean_name(r["id"]) for r in rules if r["formula"] is not None and r["id"] != "ETA-SCH8"]
    if formula_names:
        lines.append("namespace CaLaw.Rules")
        lines.append(f"export {NAMESPACE} ({' '.join(formula_names)})")
        lines.append("end CaLaw.Rules")
        lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    for record in DATA:
        record["defLinks"] = list(dict.fromkeys(record["defLinks"]))
    cache = json.load(open(CACHE, encoding="utf-8"))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    body_labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    labels = body_labels + (["Sch. VIII"] if "Sch. VIII" in texts else [])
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
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {len(COMBOS)} combination theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()
