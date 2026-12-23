# Criminal Code ss. 406–415 condition lift

All 21 conditional rules have a `trademarkWreckCond`. Removing that key
recovers the previous JSON exactly. The generator checks both source pins
and every English quote. Regenerate with `python3 tools/rules_cc-trademarks-wreck.py`
and check with `lake build CaLaw.Rules.CcTrademarksWreck`.

Use `evalTrademarkWreck` with established facts about one incident.
Supply consistent facts for the same goods, actor, instrument or wreck.
Missing required facts prevent a match. A negative result does not
determine innocence. Forgery under s. 406 and commission or conviction
for a predicate offence are independent inputs where required.

- Section 409(1) tests the instrument conditions. Use `instrumentWithoutSaving`
  to also account for the good-faith saving from conviction in s. 409(2).
- Section 412(2) tests conviction and connection of the thing to the offence.
  Use `defaultForfeiture` to take a contrary court order into account.
- Section 414 requires an explicit finding of no contrary evidence.
- Section 415(b) takes a single `unreportedFor` duration in whole seconds
  from receipt until the first report to the receiver of wreck, or through
  the observation time if no report has been made. Exactly 172800 seconds
  remains within the window. The first second beyond it triggers the time
  condition. Section 415(d) calls for a separate reasonable-time finding.

The generated checks cover every rule with a positive case and a missing
element, plus the deadline boundary, saving and contrary court order.
These checks do not establish bilingual equivalence or historical validity.
