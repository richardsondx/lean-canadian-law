# GST/HST rebate calculations

[RebateCalculations.lean](../CaLaw/RebateCalculations.lean) supplements
the [494 recorded rules](../results/eta-rebates-rules.json). It leaves
their generated Lean and JSON unchanged. The 216 local conditions in
[the lift table](../tools/lifts/eta-rebates.tsv) select branches. Neither
a passing condition nor a calculated value establishes entitlement on its own.

The identifiers ETA-252.2-GATE, ETA-256.2-7 and ETA-259-5.1-F-II
check the positive filing requirements in the corresponding "unless"
clauses. ETA-263.1 checks whether the bankruptcy hold still applies when
the compliance facts are known. A caller should interpret each gate in
the direction of its recorded rule.

## Calling the calculations

Pass complete facts to the corresponding local gate. The lift uses whole
cents for fields ending in Cents. The calculation functions take rational
dollars, so 123 cents becomes ⟨123, 100⟩. Use a fraction of one for rates
and shares. No rounding policy is assumed.

The calculation functions return none for undefined divisors. An ineligible
housing branch contributes zero. The checked evaluator requires exactly one
binding for every variable in a formula. It deliberately rejects a missing
input even if another factor would make the product zero.

| Recorded provisions | Functions | Facts still supplied by the caller |
| --- | --- | --- |
| 123, 257 | basicContent, publicSectorLimit | Valuations, recoveries and exemptions. The recomputation for 257 must omit both B and K throughout, including before provincial entry. |
| 253 | annual, partner | Applicable rates, eligible ITA deduction, reimbursements and hypothetical partnership credit |
| 254, 254.1, 255, 256 | housing, netBuildingPrice | Non-price eligibility on each track, eligible tax paid, rent and option allocations, rate mix |
| 256.2 | rental, site | Qualifying units, floor areas in common units, relevant FMV and same-person same-property relief. The before and after flags refer to the 2008 amendment. |
| 256.3–256.77 | transitional | Rule ID, consideration, federal tax, valuation and any earlier entitlements. For a multi-unit builder use the all-purchaser total. |
| 259 | noncreditable, provincialRate, components, publicBody, overlap, additional259, facilityAdjustment | Individual tax items, province, body type, prescribed override, intended use and valuations |
| 261.01 | pension, provincialPension, allocation, recoveryRate, employerDeduction | Contribution records, employee counts, joint elections, qualifying employer and fiscal-year tax data |
| 261.3, 261.31 | netProvincial, seriesTotal, fundsNet | Tax jurisdiction, comparison tax class, use shares and relevant hypothetical provincial tax |

For the 42 transitional records with variable quotients, the supplement
evaluates the division before multiplying by the base. That preserves the
undefined zero-base case. The signed difference is retained on builder
routes. Use publicBodyFederalOnly for the section 259 entitlement
calculated without provincial tax where required. A missing entitlement
input is distinct from an established value of zero.

## Verification and remaining scope

Run `python3 tests/test_rebate_calculations.py` to compare the 216 keys
and 42 transitional branches with the recorded rules, including the
divisor, historical rate and offset. Run `lake build CaLaw.RebateCalculations`
followed by `lake env lean tests/RebateCalculations.lean` for the Lean
examples.

For a faster local check after building CaLaw.Rules, run
`lake env python3 tests/check_rebate_examples.py`. This extracts the 41
referenced rule declarations unchanged and sends them with the supplement
and the 59 examples to Lean. It skips the full generated module's validation
theorems. The full build remains a separate check.

The source comparison is against the repository snapshot. Its rule JSON
matches the SHA-256 in the [December 19 review](../verifications/eta-rebates/openai-codex-gpt-6-2026-12-19.md).
That review left 763 accounting and 72 comparator flags unadjudicated.
They are not confirmed defects. This supplement does not adjudicate them. No new bilingual
reading or independent legal review has been completed here. Complete
dates and legal classifications remain inputs. The local Boolean record
cannot diagnose inconsistent facts. Its defaults must not stand in for
unknown facts. A caller must pass amounts consistent with the gate inputs.
There is no automatic chain from a source transaction through every
eligibility and calculation dependency.

The prescribed government-funding computation under SOR/91-37 section 3,
allocating each item to the correct class and activity under section 259(4.1),
section 256.2(10) interest accrual, hypothetical income-tax or input-credit
determinations, and source-level classification of exemptions, recoveries
and commercial use still require separate work. The module computes
ratios and sums from supplied evidence and does not independently determine
the underlying legal classifications. The original formula inventory and
stage are unchanged.
