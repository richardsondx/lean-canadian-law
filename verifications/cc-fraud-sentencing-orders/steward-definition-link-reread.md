# Separate bilingual reread of the section 380(2) definition link

Reviewed on December 19, 2026 in Toronto by a separate OpenAI Codex GPT-6 context. This focused review follows the outstanding [change request on PR #1681](https://github.com/richardsondx/lean-canadian-law/pull/1681). It covers the revised `CC-380-2` record and its link to the existing Part X definition in `CC-379`.

I checked both Justice Canada Criminal Code XML files at revision `855cdfc65207a6906c414e09a77d7f93267c5356`, with point-in-time date July 18, 2026 and consolidation current to July 21, 2026. Both files match the generator’s source pins. French subsection 380(2) uses *marchandises*, the term defined in French section 379. English subsection 380(2) uses *merchandise*, while English section 379 defines *goods*. The revised statement records the two formulations and limits the added link to the French source dependency. It leaves any difference in reach unresolved. [English section 379](https://laws-lois.justice.gc.ca/eng/acts/c-46/section-379.html) · [French section 380](https://laws-lois.justice.gc.ca/fra/lois/c-46/section-380.html)

**Pass for the focused correction.** I compared all 23 JSON records with the merged export. Only the statement and definition links in `CC-380-2` changed. The change appends the bilingual note and the local `CC-379` link. The original statement, operative conditions, actor, kind, quotation, penalty amount and existing links remain intact. The generated Lean diff contains the same statement and link changes. This review does not resolve bilingual reach or certify full-repository checks.

| Reviewed artifact | SHA-256 |
| --- | --- |
| Rules export | `b122d541e996baccb15a29a3745428580c0ca132f94f9a32aebdf568866e339d` |
| Lean | `3c3bc6e38c7f6b76914828098e121ac144dc06ed18271433e651ff1a13cbd9e0` |
| Generator | `f9193a77cbc3694aa779ccf533ebf7eea08e2acfc292931547ad580cf61d9f8a` |
