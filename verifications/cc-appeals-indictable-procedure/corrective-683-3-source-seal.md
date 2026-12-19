# Steward source-only criteria for the two §683(3) proof gates

December 17, 2026 Toronto. Independent OpenAI Codex GPT-6 source review. This record was completed from the paired pinned C-46 provisions and official consolidated counterparts before inspection of the proposed proof changes. It provides proof acceptance criteria. The project handles the separate layer and provenance judgment.

Justice Canada pin `855cdfc65207a6906c414e09a77d7f93267c5356`, point in time July 18, 2026 and currency July 21. English SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; French SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`. Section 683(3) has paired in-force start October 1, 2008, English node 130061 and French node 126666. [English statute](https://laws-lois.justice.gc.ca/eng/acts/C-46/section-683.html?txthl=cross-examine) · [French statute](https://laws-lois.justice.gc.ca/fra/lois/C-46/section-683.html?txthl=mati%C3%A8re+civile)

## Civil-appellate exercise

In proceedings in the court of appeal, the court can exercise a power available to it in civil appeals that §683(1) does not mention. The proceeding/actor scope, civil availability and absence from subsection (1) are separate factual inputs. With all true, the authority is discretionary and does not depend on necessity to enforce an order or sentence. If the power is mentioned in subsection (1), §683(3)'s civil route is unavailable; prospective availability under subsection (1) remains a separate inquiry. If the power is unavailable in civil appeals or the proceeding is outside the court's scope, this gate fails. Reserve whether any particular provincial or court-specific power is available in civil appeals.

## Necessary enforcement process

The court may independently issue process where that process is necessary to enforce its order or sentence. With necessity and proper order/sentence established, this route does not require a showing that the process is a civil-appellate power or absent from §683(1). If process is unnecessary or serves some other end, this issuance gate fails. The actor is the court of appeal; the relevant order or sentence is of that court. Section 683(4) separately grants nationwide execution to process issued under §683. Issuance and geographical execution are two legal effects.

## Discriminating cases and shared boundaries

| Stipulated case | Expected civil-power result | Expected process result |
| --- | --- | --- |
| Power available in civil appeals and unmentioned in §683(1), during a proceeding before the court of appeal; no enforcement process shown necessary | Available | Unavailable on necessity |
| Process necessary to enforce that court's order or sentence; no civil counterpart shown | No civil-power authority established | Available |
| Power mentioned in §683(1), civil source also available; distinct process necessary to enforce that court's sentence | No separate §683(3) civil route | Available |
| Civil route unavailable and proposed process unnecessary | Unavailable | Unavailable |
| Mere civil-law availability with no proceeding in the court of appeal, and proposed process for another body’s order | Unavailable | Unavailable |

The costs prohibition is a third distinct outcome and attaches to both appellant and respondent, on hearing/determination and on preliminary or incidental proceedings. It subsists regardless of which permission is exercised; an independent scope judgment is required for persons or costs outside the statutory categories. Section 822(1) excludes the entire subsection from its specific import of §§683–689 on §813 appeals. The exception covers both powers and the costs prohibition; any separately enacted summary-appeal authority requires its own source. [Official §822](https://laws-lois.justice.gc.ca/eng/acts/C-46/section-822.html?txthl=accordance+with+section)

For proof compatibility, bind each gate to its own actual current RuleData identifier and public structured proof binding. Assert either the input tuple or legal effect per gate. The first and second cases must distinguish an accidental cross-gate predicate and a proof about the obsolete combined ID. Check whether any aggregate property or dependency assertion assumed one joint gate, and preserve the separate costs proof. This does not re-adjudicate other §683 provisions or the separate finding disposition.
