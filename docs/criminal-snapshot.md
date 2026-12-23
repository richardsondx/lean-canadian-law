# Query a Criminal Code condition on the pinned date

Import `CaLaw.Rules.CriminalSnapshot` to query one rule with the facts for its block.
The date selects the consolidation. Both Justice C-46 XML files have a point-in-time
date of July 18, 2026. The July 21 current-to date does not establish a second
version. Other dates return `.unsupportedDate`, including dates earlier than
the snapshot. No historical interval is inferred.

```lean
import CaLaw.Rules.CriminalSnapshot
open CaLaw.Rules.CriminalSnapshot

#eval query ⟨2026, 7, 18⟩ "CC-731.1-1" (.discharge { now := 9, probationOrderAt := some 10 })
#eval query ⟨2026, 7, 18⟩ "CC-731.1-1" (.discharge { now := 10, probationOrderAt := some 10 })
```

The first condition holds. The second fails because the two instants are equal.
Use the same time scale for both instants. These are relative case facts,
separate from the date used to select the source text.

| Facts constructor | Block | Conditional records |
| --- | --- | ---: |
| identity | cc-identity-personation | 17 |
| commissions | cc-secret-commissions-related-offences | 25 |
| theft | cc-special-theft-rules | 20 |
| trademarks | cc-trademarks-wreck | 21 |
| forgery | cc-forgery-documents | 49 |
| discharge | cc-sentencing-dispositions-discharge | 17 |

An ID outside the selected block returns `.unknownRule`. A record without a
typed gate returns `.noTypedCondition`. Supply established facts for one case.
An `.evaluated false` result can reflect missing facts. Evaluate exceptions and
overrides separately. Each block's verification directory records its assumptions.

The drafts and second readings used separate OpenAI Codex GPT-6 agents from
the same model family. The local stage records typed coverage. Upstream review,
French equivalence and M3 verification remain open.

Run `lake build CaLaw.Rules.CriminalSnapshot` to check the six modules and
the date and dispatch examples.
