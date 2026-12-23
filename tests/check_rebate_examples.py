"""Fast local supplement check, independent of the full block's validation suite.

Requires a current CaLaw.Rules olean. It checks only the declarations the
supplement uses and cannot replace the full CaLaw.Rules.EtaRebates build.
"""
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def without_import(path, module):
    header, body = (ROOT / path).read_text().split("\n", 1)
    if header != "import " + module:
        raise ValueError(f"Unexpected imports in {path}")
    return body


def main():
    definitions = (ROOT / "CaLaw/Rules/EtaRebates.lean").read_text()
    supplement = without_import("CaLaw/RebateCalculations.lean", "CaLaw.Rules.EtaRebates")
    examples = without_import("tests/RebateCalculations.lean", "CaLaw.RebateCalculations")
    names = sorted(set(re.findall(r"\brule_ETA_\w+", supplement + examples)))
    chunks = ["import CaLaw.Rules", "namespace CaLaw.Rules.EtaRebates", "open CaLaw.Rules"]
    for name in names:
        start = definitions.index(f"def {name} : Rule :=")
        chunks.append(definitions[start:definitions.index("\n\n", start)])
    chunks.extend(["end CaLaw.Rules.EtaRebates", supplement, examples])
    subprocess.run(["lean", "--stdin"], cwd=ROOT, input="\n".join(chunks),
                   text=True, check=True)
    print(f"Checked {len(names)} selected rule declarations and "
          f"{examples.count('example :')} examples")


if __name__ == "__main__":
    main()
