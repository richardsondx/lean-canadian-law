# Verification Run — `oas-general-recovery` (Anthropic Claude Fable 5.2, Cross-Family Bilingual, 2026-12-11)

- **Block:** `oas-general-recovery` (Old Age Security Act, O-9, General provisions and repayment (s. 2 definitions and Part IV ss. 26.1-46))
- **Statement hash:** `stmt-27c1ae7e`
- **Layer:** `cross-family-judge` (Anthropic Claude Fable 5.2 judging Google Gemini drafter and same-family second reader (recorded in docs/rules-blocks.json))
- **Model:** Anthropic Claude Fable 5.2 (`claude-fable-5-2`, independent blind bilingual judge)
- **Date:** 2026-12-11
- **Source version:** laws-lois-xml 855cdfc (O-9 EN/FR pit-date 2025-10-01)
- **Raw verdicts:** `verifications/oas-general-recovery/anthropic-claude-fable-5-2-2026-12-11.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 120 of 120 (108 right on all 8 fields)
- **Fields judged:** 960 (`ok`: 948, `wrong`: 0, `missing`: 3, `contestable`: 9)
- **Anchor verification:** 0 failures (all 12 non-`ok` anchors mechanically verified as verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 68 agree, 52 diverge-shared-meaning, 0 diverge-escalate (all 120 of 120 rules checked bilingually)

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 116 | 0 | 0 | 4 |
| `actor` | 120 | 0 | 0 | 0 |
| `statement` | 119 | 0 | 0 | 1 |
| `conditions` | 117 | 0 | 0 | 3 |
| `amounts` | 120 | 0 | 0 | 0 |
| `formula` | 120 | 0 | 0 | 0 |
| `overrides` | 120 | 0 | 0 | 0 |
| `defLinks` | 116 | 0 | 3 | 1 |

## `wrong` Findings (0 fields)

None.

## `missing` Findings (3 fields)

- **`OGR-26.1B` (`26.1`) — `defLinks` (`missing`):** The rule's cut-off runs from 'the month in which the application is deemed to have been made', a quantity fixed by the deeming in the first limb of s. 26.1 (OGR-26.1A, an in-block definition-kind target). The rule consumes that deemed date without linking it (error pattern 17). Anchor: `"the month in which the application is deemed to have been made"`
- **`OGR-37-2.1` (`37(2.1)`) — `defLinks` (`missing`):** The rule sets off 'the debt', a quantity constituted by s. 37(2), (2.01) and (2.02). OGR-37-2, OGR-37-2.01 and OGR-37-2.02 are in-block definition-kind targets and none is linked (error pattern 17). Anchor: `"the amount of the debt may be deducted and retained out of the amount payable in the prescribed manner"`
- **`OGR-37-2.2` (`37(2.2)`) — `defLinks` (`missing`):** The rule certifies 'the debt', a quantity constituted by s. 37(2), (2.01) and (2.02). OGR-37-2, OGR-37-2.01 and OGR-37-2.02 are in-block definition-kind targets and none is linked (error pattern 17). Anchor: `"All or part of the debt that has not been recovered may be certified by the Minister"`

## `contestable` Findings (9 fields)

- **`OGR-28.1-4` (`28.1(4)`) — `conditions` (`contestable`):** The condition copies the ambiguous EN wording ('was incapacitated on or after January 1, 1995'). The FR text fixes the test as becoming incapable on or after that date, which is narrower. A person whose incapacity began before 1995 and continued after passes the encoded condition on its natural reading but not the FR one. Anchor: `"personnes devenues incapables"`
- **`OGR-31-4` (`31(4)`) — `kind` (`contestable`):** The provision does not take a class out of a charge or a duty; it keeps the Minister's s. 31 powers free of other authorities' death certificates. That is closer to a saving of a power (rule-shape.md: exception edge on the preserving provision, target the thing preserved) than to an exemption, and error pattern 13 warns against inventing an exempt class. Anchor: `"the Minister is not bound by the issuance or revocation of a death certificate by any other authority"`
- **`OGR-33-2` (`33(2)`) — `kind` (`contestable`):** rule-shape.md lists 'saving' as a kind that does not exist yet and says a new kind starts as a proposal, never as a silent extension inside a block; error-patterns.md does not mandate a saving kind either. The edge already follows the saving convention, so only the kind label is in doubt: a scope-of-definition provision would be carried as definition under the stated conventions. Anchor: `"does not affect its interpretation in any other provision of this Act"`
- **`OGR-37-2.3A` (`37(2.3)`) — `kind` (`contestable`):** Encoded as a duty of the Federal Court from EN 'shall be registered'. FR gives only a permission to have the certificate registered ('peut être homologué'). The mandatory character is not common to both versions and the rule does not record the divergence. Anchor: `"Le certificat peut être homologué à la Cour fédérale"`
- **`OGR-38-1` (`38(1)`) — `conditions` (`contestable`):** The FR version restricts the power to oaths, affidavits and declarations required for the application of this Act or its regulations. The encoded conditions follow EN and carry no purpose limit, so the narrower shared meaning is not recorded. Anchor: `"exigés par l’application de la présente loi ou de ses règlements"`
- **`OGR-39-1.1` (`39(1.1)`) — `defLinks` (`contestable`):** Links OGR-33-1-ADMIN from the verb 'administer the provincial benefits'. The linked term is the s. 33(1) definition of administration, which is not in this packet; the use here is the ordinary verb about provincial benefits (FR 'gestion', not 'application'). No other rule in this sitting that speaks of the administration of this Act (38(2), 44.2(2), 46, 47) carries the link, so it reads as a surplus link (pattern 19). Anchor: `"The agreement may provide for the Minister to administer the provincial benefits"`
- **`OGR-41-1` (`41(1)`) — `kind` (`contestable`):** The subsection holds two norms: the Governor in Council's power to declare the agreement in force, and the legal effect that the agreement then has the force of law in Canada. The single power rule carries the second only in its statement. Elsewhere the block splits such provisions (37(2.3) A/B, 44.2(12) A/B). Anchor: `"the agreement to which it relates has the force of law in Canada"`
- **`OGR-44-1` (`44(1)`) — `conditions` (`contestable`):** The condition lists the non-disclosure limb as a separate alternative without 'knowingly', following EN syntax. FR places non-disclosure inside the 'sciemment' limb. The narrower shared meaning of this penal provision is not recorded. Anchor: `"y compris par la non-révélation de certains faits"`
- **`OGR-44.2-11` (`44.2(11)`) — `statement` (`contestable`):** The operative part is right and the mismatch with subsection (8) is correctly noted. The added explanation that '(a) to (d)' is left over 'from prior repeal of (c)-(d)' is a legislative-history claim the text does not support: the section's history note lists only the 1997 enactment. Anchor: `"the conditions in paragraphs (8)(a) to (d) have been met"`

## Bilingual Escalations (`diverge-escalate`: 0)

None.

## Bilingual Divergences Resolved by Shared Meaning (`diverge-shared-meaning`: 52)

- **`OGR-2-ALLOWANCE` (`2`):** EN 'authorized to be paid under Part III' vs FR 'payable sous le régime de la partie III'; FR drops 'authorized' but both point to the Part III allowance. Shared meaning is clear.
- **`OGR-2-APPLICANT` (`2`):** EN 'is deemed to have applied' vs FR 'dont la demande de prestation est réputée reçue' (deemed received) and FR 'dispensée de présenter une telle demande' for the waiver limb. Different drafting, same three classes of person.
- **`OGR-2-APPLICATION` (`2`):** English-only definition ('Version anglaise seulement'); FR has no entry and writes 'demande de prestation' in full where needed. No conflict.
- **`OGR-2-COMMON-LAW-PARTNER` (`2`):** EN requires cohabitation 'for a continuous period of at least one year'; FR 'vit ... dans une relation conjugale depuis au moins un an' has no word for 'continuous' but 'depuis' carries it. Both add the death clarification.
- **`OGR-2-INCOME` (`2`):** EN 'computed in accordance with the Income Tax Act, except that' vs FR 'sous réserve de ce qui suit'; exception wording against subject-to wording, same operation (ITA income modified by paragraphs (a) to (e)).
- **`OGR-2-PRESCRIBED` (`2`):** English-only definition ('Version anglaise seulement'); FR uses 'réglementaire' / 'par règlement' directly. No conflict.
- **`OGR-2-SUPPLEMENT` (`2`):** EN 'authorized to be paid under Part II' vs FR 'prévu dans le cadre de la partie II'; same referent.
- **`OGR-26.2` (`26.2`):** EN 'invite persons to make an application for benefits under this Act' vs FR singular 'inviter une personne à présenter une demande de prestation' without 'under this Act'. Same power.
- **`OGR-27` (`27`):** EN 'a new time basis or a new content basis' vs FR 'une nouvelle base de données ou de temps'; EN 'Consumer Price Index with respect to any adjustment quarter' vs FR 'l’indice trimestriel des prix à la consommation'. Same adjustment rule.
- **`OGR-27.1-1` (`27.1(1)`):** EN 'decision or determination ... that no benefit may be paid ... or respecting the amount' vs FR 'décision de refus ou de liquidation de la prestation'; EN 'prescribed form and manner' vs FR 'selon les modalités réglementaires'. Same right, same 90 days, same extension power.
- **`OGR-27.1-1.1` (`27.1(1.1)`):** EN 'a penalty has been assessed' vs FR 'a été condamnée à verser une pénalité'; EN 'decision or determination' vs FR 'la décision ou du montant'. Same right and time limit.
- **`OGR-27.1-2` (`27.1(2)`):** EN requires notice 'in writing' to 'the person who made the request'; FR 'Sans délai, il notifie sa décision et ses motifs' is silent on writing and on the addressee. EN is the clear version and FR does not contradict it; the encoding follows EN.
- **`OGR-28-2A` (`28(2)`):** EN speaks of the income 'of an applicant or beneficiary or of the spouse or common-law partner' and refers 'the appeal on that ground'; FR speaks of 'son revenu ou celui de son époux ou conjoint de fait' (the appellant's) and says 'l’appel est ... renvoyé'. EN is the narrower and clearer text on what is referred (that ground only); the encoding follows it.
- **`OGR-28-2B` (`28(2)`):** EN 'final and binding for all purposes of the appeal to the Social Security Tribunal except in accordance with the Federal Courts Act' vs FR 'définitive et obligatoire et ne peut faire l’objet que d’un recours prévu par la Loi sur les Cours fédérales'; FR omits 'for all purposes of the appeal'. Same finality with the same two qualifications.
- **`OGR-28-3` (`28(3)`):** EN triggers on 'a decision ... made by the Social Security Tribunal in respect of a benefit' and runs 'until the later of' (a) and (b); FR allows a stay for 'la prestation qui fait l’objet d’un appel en application du présent article' until the judicial review period ends, extended if Her Majesty applies. FR has no express 'later of' but its two sentences produce the same end point.
- **`OGR-28.1-1` (`28.1(1)`):** EN requires an application 'made on behalf of a person' who was incapable of applying 'on the person’s own behalf'; FR says only 'une demande de prestation a été faite' and omits both 'on behalf' phrases. Deemed month is the same in both ('whichever is the later' / 's’il est postérieur').
- **`OGR-28.1-2` (`28.1(2)`):** EN (c)(ii) 'not more than one month after the month in which that person ceased to be so incapable' vs FR 'au cours du mois qui suit celui au cours duquel la période d’incapacité ... a cessé'. Both land on the end of the following month. Twelve months and thirty days match.
- **`OGR-28.1-3` (`28.1(3)`):** EN 'except as otherwise prescribed' vs FR 'sous réserve des règlements'; exception wording against subject-to wording, same yield to the regulations.
- **`OGR-28.1-4` (`28.1(4)`):** EN 'persons who were incapacitated on or after January 1, 1995' can be read as a state (incapacitated at any time from that date, even if onset was earlier) or as an event. FR 'personnes devenues incapables le 1er janvier 1995 ou après cette date' is unambiguous: onset on or after that date. Under Daoust the clear FR reading is the shared meaning.
- **`OGR-30-2` (`30(2)`):** EN 'shall be considered and dealt with as though it had been a joint application ... and had been received on the date of the death' vs FR 'est réputée avoir été présentée conjointement ... et reçue le jour du décès'. FR uses the deeming verb outright; same effect.
- **`OGR-31-1` (`31(1)`):** EN 'raise beyond a reasonable doubt a presumption' vs FR 'il est raisonnablement impossible de douter du décès'; EN certificate 'stating the date', FR 'la date figurant dans le certificat'. EN 'for all purposes of this Act' vs FR 'pour l’application de la présente loi'. Same power and deeming.
- **`OGR-31-2` (`31(2)`):** EN 'revoke the certificate and issue a new certificate ... shall be deemed for all purposes of this Act to have died on the date so stated' vs FR 'remplacer celui-ci par un autre où figure la nouvelle date, laquelle devient dès lors la date du présumé décès'. Same result.
- **`OGR-31-3` (`31(3)`):** EN 'shall forthwith revoke'; FR 'le ministre annule le certificat' has no word for 'forthwith'. EN is the clear text on timing; the rest matches, including the subject-to-eligibility clause.
- **`OGR-32` (`32`):** EN 'to which that person would have been entitled' vs FR 'à laquelle elle avait droit'; EN 'had the erroneous advice not been given or the administrative error not been made' vs FR 's’il n’y avait pas eu faute de l’administration'. Same duty.
- **`OGR-33-1-ADMIN` (`33(1)`):** EN lists four items: 'development, operation, evaluation and enforcement'. FR lists three: 'la conception, l’évaluation et le contrôle d’application'; 'operation' has no FR counterpart. The definition is inclusive in both ('includes' / 'Y sont assimilés'), so the gap does not narrow the term.
- **`OGR-33.1` (`33.1`):** EN (a) 'a report providing information that is available to the Minister of National Revenue'; FR 'un rapport donnant des renseignements' omits 'available to the Minister of National Revenue'. EN (c) 'Commissioner of Corrections', FR 'le commissaire'. Same three permissions and the same necessity condition.
- **`OGR-34` (`34`):** EN 'without restricting the generality of the foregoing' vs FR 'notamment'. EN (d) 'ceased to hold an office or employment, ceased to carry on a business' vs FR 'a cessé d’exercer une activité'. (i) matches: 'not exceeding two dollars' / 'qui ne peut dépasser deux dollars'. Paragraph lists otherwise match.
- **`OGR-35` (`35`):** EN 'required or permitted by this Act' vs FR 'prévues par la présente loi'; EN 'in such form as the Minister may require' vs FR 'la forme prescrite par le ministre'. Same rule.
- **`OGR-36-1A` (`36(1)`):** EN five verbs (assigned, charged, attached, anticipated, given as security) vs FR 'incessibles et insaisissables et ne peuvent être ni grevées ni données pour sûreté; il est également interdit d’en disposer par avance'. Same five bars.
- **`OGR-36-1.1` (`36(1.1)`):** EN 'exempt from seizure and execution' vs FR 'exemptes d’exécution de saisie et de saisie-arrêt', which also names garnishment. Garnishment is a form of seizure or execution, so the scope is the same.
- **`OGR-36-2` (`36(2)`):** EN 'advance or assistance or welfare payment' and 'an amount not more than the amount ... paid'; FR 'une avance ou une prestation d’aide sociale' and 'retenir ... le montant de l’avance ou du paiement' with no express 'not more than'. EN states the ceiling clearly and FR fits inside it.
- **`OGR-36-3` (`36(3)`):** EN 'an amount not exceeding the amount of the benefit' does not say which benefit; FR 'une somme non supérieure à celle de la prestation reçue' fixes it as the Veterans Affairs benefit received. The encoding takes the FR reading. EN 'on or before receiving the benefit' matches FR 'au moment du versement de la prestation ou antérieurement'.
- **`OGR-37-2.3A` (`37(2.3)`):** EN is mandatory on production ('shall be registered in the Court'); FR is permissive ('peut être homologué'). Reconcilable: the creditor may seek registration and, once the certificate is produced, the Court registers it. The duty reading rests on EN alone.
- **`OGR-37-2.3B` (`37(2.3)`):** EN: 'all proceedings may be taken' and 'same force and effect'. FR: 'toute procédure d’exécution' (enforcement proceedings only) and adds 'contre le débiteur en cause'. Shared meaning: the registered certificate is enforceable as a Federal Court judgment for the certified amount.
- **`OGR-37-2.4` (`37(2.4)`):** EN requires a certificate 'registered under subsection (2.3)' and treats it as 'a document evidencing a judgment'. FR says 'Le certificat visé au paragraphe (2.3)' and assimilates it to a judgment itself. Shared (narrower) meaning matches the encoding.
- **`OGR-37-2.5` (`37(2.5)`):** FR says costs are recoverable 'comme s’ils avaient eux-mêmes fait l’objet d’un certificat' and omits EN 'and the certificate registered under this section'. Same result.
- **`OGR-37-4` (`37(4)`):** EN bars remission where the person was 'convicted of an offence under any provision of this Act or of the Criminal Code in connection with the obtaining of the benefit payment'; FR 'condamné ... pour avoir obtenu la prestation illégalement'. Same class. Grounds (a) to (d) match.
- **`OGR-38-1` (`38(1)`):** FR limits the oaths and affidavits to those 'exigés par l’application de la présente loi ou de ses règlements'; EN has no such limit. FR 'agent de Sa Majesté' / EN 'officer or employee'. Shared (narrower) meaning carries the FR purpose limit.
- **`OGR-38-2` (`38(2)`):** EN: the Minister 'may accept' oaths administered and affidavits given by officers of other departments. FR: the Minister may 'faire prêter les serments et recevoir les affidavits ... de tout agent d’un autre ministère'. Shared meaning: the Minister may rely on oaths and affidavits taken by officers of Schedule I, IV or V bodies or provincial departments who hold commissioner powers. The encoding follows that reading.
- **`OGR-39-1` (`39(1)`):** EN: provincial benefit 'may be included with the amount of the benefit under this Act and paid on behalf of the government of that province'. FR: 'l’incorporation des deux régimes et le versement correspondant'. FR omits 'within that province'. Same agreement power, same Governor in Council approval.
- **`OGR-42-3` (`42(3)`):** FR omits 'in accordance with the rules of that House'. EN 'not later than the sixth sitting day'; FR 'dans les six jours de séance'. Same deadline.
- **`OGR-42-4` (`42(4)`):** FR says only 'le débat terminé' and omits EN 'or at the expiration of the fifth such hour' and 'without further debate or amendment'. The five-hour ceiling is in both.
- **`OGR-42-6` (`42(6)`):** FR omits 'in accordance with the rules thereof' and the fifth-hour cut-off wording. 15 sitting days and five hours are in both.
- **`OGR-42-9` (`42(9)`):** EN deems ('shall be deemed to be a sitting day'); FR states it directly ('est un jour de séance'). Same result.
- **`OGR-43` (`43`):** EN applies the new regime to 'an order made thereafter under section 41'; FR 'un décret visé à l’article 41' has no 'thereafter'. EN describes rules for a resolution of both Houses; FR 'droit d’abrogation des règlements'. Shared meaning: prospective, as the encoding states.
- **`OGR-44-1` (`44(1)`):** EN attaches 'knowingly' grammatically to the first limb only ('or makes any such application or statement that by reason of any non-disclosure of facts is false or misleading'). FR puts non-disclosure inside the knowing statement ('fait sciemment une déclaration fausse ou trompeuse — y compris par la non-révélation de certains faits'). Shared (narrower) meaning in a penal provision: knowledge covers the non-disclosure limb.
- **`OGR-44.1-3` (`44.1(3)`):** EN (b) 'five years have passed'; FR 'plus de cinq ans se sont écoulés' (more than five years). They differ only on the exact anniversary day. FR also omits 'for the act or omission' after prosecution. The encoding follows EN wording.
- **`OGR-44.2-1-DOC` (`44.2(1)`):** EN is an inclusive list ('includes moneys, securities ...'). FR is a general formula ('Tous éléments d’information, quels que soient leur forme et leur support, notamment ...') and its examples differ (adds 'facture', 'pièce justificative', 'enregistrement sonore'; omits letters and memoranda). Both are open-ended, so the meaning is shared.
- **`OGR-44.2-2` (`44.2(2)`):** EN 'all reasonable assistance' / FR 'toute l’assistance possible'; EN 'enter' / FR 'visiter'. Same inspection power, subject to subsection (3) in both.
- **`OGR-44.2-10` (`44.2(10)`):** EN counts 15 days 'after the service of the notice'; FR 'suivant la date de signification ou d’envoi' (service or sending). Shared meaning: 15 days from delivery of the notice by either method allowed in subsection (6).
- **`OGR-44.2-13` (`44.2(13)`):** EN covers interfering and also 'prevent or attempt to prevent'; FR only 'entraver l’action'. Obstruction is common to both.
- **`OGR-47` (`47`):** EN 'as soon as possible after the termination of each fiscal year'; FR 'au début de chaque exercice'. EN 'receipts and disbursements during the previous fiscal year'; FR ties 'exercice précédent' to the report on the Act's application. Same annual reporting duty.

## Not Checked

- Old Age Security Act Parts I-III (pension, GIS, allowance) and OAS Regulations
- OAS recovery tax formula in ITA s. 180.2 (outside Part IV of the Old Age Security Act)
- External statutes referenced in Part IV (DESDA, Tax Court of Canada Act, Federal Courts Act, FAA, Interpretation Act, Criminal Code, Citizenship Act, IRPA, CCRA, Statistics Act)
- No Lean files or rule encodings were modified by this verification run
