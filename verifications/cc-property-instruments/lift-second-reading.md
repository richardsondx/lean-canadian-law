# Property instruments logic lift

A separate OpenAI Codex GPT-6 reader checked all 26 mappings against the English and French Criminal Code pinned at `855cdfc65207a6906c414e09a77d7f93267c5356`. Drafting and reading used the same model family. The reader found no remaining predicate blocker within the supplied-fact scope.

| Accepted rule | Lean condition |
| --- | --- |
| `CC-351-1` | `entryInstrument` |
| `CC-351-1-a` | `penalty .entryInstrument .indictment` |
| `CC-351-1-b` | `penalty .entryInstrument .summaryConviction` |
| `CC-351-2` | `disguise` |
| `CC-351-2-a` | `penalty .disguise .indictment` |
| `CC-351-2-b` | `penalty .disguise .summaryConviction` |
| `CC-352` | `deviceInstrument` |
| `CC-352-a` | `penalty .deviceInstrument .indictment` |
| `CC-352-b` | `penalty .deviceInstrument .summaryConviction` |
| `CC-353-1-a` | `unlicensedMasterKeySale` |
| `CC-353-1-b` | `unlicensedMasterKeyAcquisition` |
| `CC-353-1-IND` | `penalty .masterKey .indictment` |
| `CC-353-1-SUM` | `penalty .masterKey .summaryConviction` |
| `CC-353-1.1` | `policeMasterKeyPossession` |
| `CC-353-2` | `licenceIssue` |
| `CC-353-2.1` | `prescribedLicenceFee` |
| `CC-353-3-a` | `transactionRecord` |
| `CC-353-3-b` | `inspection` |
| `CC-353-4` | `sellerDutyFailure` |
| `CC-353-5-KEY` | `section353Definition` |
| `CC-353-5-LICENCE` | `section353Definition` |
| `CC-353.1-1` | `vehicleIdentifierOffence` |
| `CC-353.1-2` | `vehicleIdentifierDefinition` |
| `CC-353.1-3` | `legitimateVehicleWork` |
| `CC-353.1-4-a` | `penalty .vehicleIdentifier .indictment` |
| `CC-353.1-4-b` | `penalty .vehicleIdentifier .summaryConviction` |

Section 352 retains the separately supplied past-intention finding for the English reading. The French wording is evaluated through its used or presently intended alternatives. Harmonizing the difference remains external. The section 353(1.1) readings keep actual duty-purpose possession and duty-purpose authorization distinct. The chief is the chief of the officer’s own force. The exemption concerns possession. Sale, offers, advertising and purchase remain separate.

The supplied licence is issued by the Attorney General of the same province and covers the act being considered, including any applicable inclusive authorization. A missing licence determination withholds an unlicensed match. Seller-duty failure records an actual breach. The section-scope predicates locate the inclusive master-key and licence definitions and the vehicle identification number definition. Classification, available excuses, legitimate purpose, established offences and prosecution election are supplied facts. A modification is not automatically a legitimate purpose.

The generated export preserves the accepted 26 records and 48 prose conditions. Kernel examples exercise both directions of the language-sensitive police-purpose attachment, licences, seller duties, classification scope, maintenance, and mode-specific penalty premises.
