# Notice deadlines after termination of a remediation agreement

The typed gate for Criminal Code subsection 715.39(3) follows the two timing phrases in the pinned English and French XML at revision `855cdfc65207a6906c414e09a77d7f93267c5356`. When the limitation period expires first, the notice must precede expiry. The one-year branch includes the supplied last permissible anniversary time. The French text applies the expiry branch only if that period ends first, so coincident endpoints use the anniversary branch in this evaluator.

The caller supplies the computed anniversary, the observation time, and any applicable expiry and notice instants in one chronology. A known finite limitation expiry and a confirmed absence of limitation expiry are mutually exclusive. Leave both findings false when the expiry is unknown. Confirmed absence of notice and actual notice are mutually exclusive. Actual notice is notice under subsection (2) given at or before the observation time. The evaluator begins with an established subsection (1) termination order and known deadlines. It does not compute statutory extensions or resolve contested time-of-day facts. Ten kernel examples exercise notice at and before expiry, observation before expiry, notice and observation at the anniversary, no notice after the anniversary, coincident endpoints, and the difference between no limitation expiry and unknown expiry.

A separate same-family reader confirmed the finite-limit branches and identified the need to distinguish an inapplicable limitation period from missing evidence.

The separate reader rechecked the new branch and its three examples, including the coincident endpoints and the distinction between known absence and missing evidence.
