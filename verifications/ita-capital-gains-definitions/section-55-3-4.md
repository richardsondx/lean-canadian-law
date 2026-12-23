# Section 55 and the specified shareholder test

The two language versions produce different results for the same facts under the literal readings below. No governing interpretation is selected. This keeps the [cross-family escalation](gemini-4-neon-2026-12-15.md) open.

## Source check

The June 18, 2026 point-in-time Justice XML for I-3.3 supplies these identifiers. The checker reads the operative Text node and ignores marginal notes.

| Provision | English lims:id | French lims:id |
|---|---|---|
| 248(1), specified shareholder | 318253 | 309386 |
| 55(3.3) | 286010 | 278937 |
| 55(3.4) | 286012 | 278939 |

In English, subsection (3.4) excludes a specified class in the issuer limb and ends before the related-corporation limb. Subsection (3.3) narrows the latter to a related corporation with a significant direct or indirect interest in issued shares of the issuer. The substitutions commute.

In French, subsection (3.4) reaches through the related-corporation limb and replaces *ou* with *et*. Replacing that span first removes the literal target of (3.3). Applying (3.3) first instead appends the significant-interest restriction, leaving the original wider target intact. The suffix then survives the wider substitution. The source check verifies these string operations. Text replacement order alone cannot establish the interpretation a court would adopt.

| Purpose | 55(3.3) | 55(3.4) |
|---|---|---|
| Qualified person under 55(1) | No | Yes |
| 55(3.1)(b)(i) | Yes | Yes |
| 55(3.2)(h) for 55(3.1)(b)(iii) | Yes | Yes |
| Other use of 55(3.2)(h) | Yes | No |
| Other purposes | No | No |

## What Lean establishes

[The comparison module](../../CaLaw/ItaSpecifiedShareholder.lean) returns three results for a year of observations. English uses disjunction. The two literal French readings use conjunction when (3.4) applies, with or without the restriction when the two provisions overlap.

* For the qualified-person purpose, 10 of 100 shares of a non-excluded issuer class and no qualifying related stake produce true in English and false under both literal French readings.
* For the vendor test, add a 10-of-100 stake in a related corporation without a significant interest in the issuer. English yields true. Literal French yields false if (3.3) survives and true if its target was removed.
* With the same (3.3) restriction, the Lean theorem proves disagreement exactly when one ownership limb holds at an observation where (3.4) applies. The annual evaluation does not combine holdings at different times.

These are ownership tests only. Supply complete observations for the year, including applicable ownership attribution, relatedness, class status and findings about significant interests. An empty list means no qualifying holdings. The model treats the related limb as existential and applies the specified-class exclusion to the issuer limb. It does not determine how *et* should be construed, whether a broader exclusion applies, or whether a separate personal-services deeming rule independently establishes status.

The TSV gates for ITA-55-3.3 and ITA-55-3.4 answer the scope question. The comparison module handles the disputed consequence separately. The original JSON, its override links and other cross-family findings remain subject to review.

## Reproduce

From the repository root, run the following with the pinned English and French files available.

```sh
python3 tests/check_ita_55_substitutions.py src-data/laws-lois-xml
lean CaLaw/ItaSpecifiedShareholder.lean
```
