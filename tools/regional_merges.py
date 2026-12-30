"""Reconcile regional PRs using trusted GitHub reads. Dry run unless --apply."""
import argparse
import base64
import hashlib
import json
import os
import re
import subprocess
from pathlib import Path

if __package__:
    from .claim_gate import Registry, LAYERS, parse, LEDGER_BRANCH, LEDGER_MESSAGE, read_live_reviews
else:
    from claim_gate import Registry, LAYERS, parse, LEDGER_BRANCH, LEDGER_MESSAGE, read_live_reviews

CENTRAL = "richardsondx/lean-canadian-law"
LEDGER = "docs/regional-reviews.json"
PILOTS = {"on-esa-20-2": "OnLaw/ESA20", "tor-813-12f": "TorontoLaw/Ch813F"}
CLAIM = re.compile(r"^Regional claim: https://github\.com/richardsondx/lean-canadian-law/issues/([1-9][0-9]*)[ \t]*\r?$", re.M)
SHA = re.compile("[a-f0-9]{40}")

def read(path, many=False):
    cmd = ["gh", "api", "repos/"+path]
    if many:
        cmd += ["--paginate", "--slurp"]
    env = os.environ.copy()
    token = env.pop("REGIONAL_READ_TOKEN", "")
    if token and not path.startswith(CENTRAL+"/"):
        env["GH_TOKEN"] = token
    result = json.loads(subprocess.check_output(cmd,env=env))
    return [item for page in result for item in page] if many else result

def destination(task, sources):
    # Independent Markdown reviews can live centrally until a city has a repo.
    if task["review"] and task["repo"] not in sources:
        return "lean-canadian-law"
    return task["repo"]

def artifact(registry, repo, files):
    sources = json.loads((Path(__file__).resolve().parents[1] / "docs/regional-sources.json").read_text())
    # Only the reviewed diff can specify the task, never the event or PR title.
    expected = {}
    for key, task in registry.catalog.items():
        if destination(task,sources) != repo:
            continue
        for layer in LAYERS:
            if key in PILOTS:
                path = PILOTS[key]+layer.title()+".lean"
            else:
                ext = "md" if layer=="text" or task["review"] else "lean"
                path = f"contributions/{key}/{layer}.{ext}"
            expected[path] = (key,layer)
    # Ontario uses OnLaw Rules modules and Markdown for Logic and Meaning.
    if repo == "lean-ontario-law":
        for pin in ontario_pins():
            expected[pin["path"]] = (pin["key"], pin["layer"])
    rows = [f for f in files if f["filename"] in expected]
    if len(rows)==1 and rows[0]["status"] in ("added","modified") and rows[0]["additions"]>0:
        return expected[rows[0]["filename"]]

def ontario_pins():
    path = Path(__file__).resolve().parents[1] / "docs/ontario-review-round.json"
    return json.loads(path.read_text())


def ontario_round(get, full, pr, key, layer, files, reviews):
    """Recognize only the recorded owner-waived Ontario Steward reviews."""
    if (full != "richardsondx/lean-ontario-law" or pr["user"]["id"] != 812376
            or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    pin = next((p for p in ontario_pins() if p["key"] == key and p["layer"] == layer
                and p["number"] == pr["number"] and p["head"] == pr["head"]["sha"]), None)
    if (not pin or files[0]["filename"] != pin["path"]
            or CLAIM.findall(pr.get("body") or "") != [str(pin["claim"])]):
        return False
    if pin.get("authorization"):
        # The ESA Rules exception was expressly authorized after merge.
        # Its scope is fixed to this PR, head, path, owner and layer.
        def blob(ref):
            return get(f"{full}/contents/{pin['path']}?ref={ref}")["sha"]
        return blob(pr["head"]["sha"]) == blob(pr["merge_commit_sha"])
    comments = get(f"{full}/issues/{pr['number']}/comments?per_page=100", True)
    comment = next((c for c in comments if c["id"] == pin["comment"]), None)
    if (not comment or (comment.get("user") or {}).get("id") != 812376
            or not comment.get("created_at") or not comment.get("updated_at")
            or comment["updated_at"] > pr["merged_at"]
            or hashlib.sha256(comment["body"].encode()).hexdigest() != pin["commentSha256"]):
        return False
    body = comment["body"].replace("\\r", "").replace("\\n", "\n")
    if (pr["head"]["sha"][:7] not in body or "PASS" not in body
            or not re.search(r"waiv|skip the separate|skip the independent", body, re.I)):
        return False
    def blob(ref):
        return get(f"{full}/contents/{pin['path']}?ref={ref}")["sha"]
    return blob(pr["head"]["sha"]) == blob(pr["merge_commit_sha"])


def ontario_rejected_claim(get, full, pr, key, layer, claim):
    """Recover only a pinned claim rejected by the bot for a prerequisite."""
    if (full != "richardsondx/lean-ontario-law"
            or (claim.get("closed_by") or {}).get("login") != "github-actions[bot]"
            or claim.get("state_reason") != "not_planned"):
        return False
    pin = next((p for p in ontario_pins() if p["key"] == key and p["layer"] == layer
                and p["number"] == pr["number"] and p["head"] == pr["head"]["sha"]
                and p["claim"] == claim["number"]), None)
    if not pin or layer not in LAYERS or layer == "text":
        return False
    # The bot may have reported an earlier missing layer before the
    # immediately preceding one was reached.
    prefixes = [f"Claim unavailable. Prerequisite · Complete {prior} for {key}."
                for prior in LAYERS[:LAYERS.index(layer)]]
    comments = get(f"{CENTRAL}/issues/{claim['number']}/comments?per_page=100", True)
    return any((c.get("user") or {}).get("login") == "github-actions[bot]"
               and any((c.get("body") or "").startswith(prefix) for prefix in prefixes)
               for c in comments)


def independent(reviews, pr, holder):
    decisions = {}
    for review in sorted(reviews,key=lambda r:r["id"]):
        user = review["user"]
        if (not user or user["id"]==pr["user"]["id"] or user["type"]!="User"
                or user["login"].lower()==(holder or "").lower()
                or review["author_association"] not in ("OWNER","MEMBER","COLLABORATOR")
                or not review.get("submitted_at") or review["submitted_at"]>pr["merged_at"]):
            continue
        if review["state"] in ("APPROVED","CHANGES_REQUESTED","DISMISSED"):
            decisions[user["id"]]=review
    return (not any(r["state"]=="CHANGES_REQUESTED" for r in decisions.values())
            and any(r["state"]=="APPROVED" and r["commit_id"]==pr["head"]["sha"]
                    for r in decisions.values()))

# Owner-authorized exception for the audited NBC 2020 source review round.
# See docs/nbc-review-round.md. No future revision inherits this decision.
NBC_ROUND = {
    ("nbc-part3-fire-protection", "rules"): "d70a5230c839a56354a258563553f7ad6d596d1f",
    ("nbc-part3-fire-protection", "logic"): "a1d22367738ecaf679d18a4d8faaaaf18e2eb47f",
    ("nbc-part3-fire-protection", "meaning"): "6921334500bd076cdc876a59afefec8ffc4a65e7",
    ("nbc-part9-spatial-separation", "rules"): "dfa6ec748791d73a8a9adc55b2ab16e0ef82924c",
    ("nbc-part9-spatial-separation", "logic"): "51397f32e91ef4c3b73aa5b1f0c7220a764cd7a0",
    ("nbc-part9-spatial-separation", "meaning"): "633c51e090d68df11f1385bac6e129ecf3a8d469",
}

def owner_round(get, full, pr, key, layer, files, reviews):
    pinned = NBC_ROUND.get((key, layer))
    if (not pinned or full != CENTRAL or pr["head"]["sha"] != pinned
            or pr["user"]["id"] != 812376 or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = f"contributions/{key}/{layer}.md"
    if files[0]["filename"] != path:
        return False
    def blob(ref):
        return get(f"{CENTRAL}/contents/{path}?ref={ref}")["sha"]
    return blob(pinned) == blob(pr["merge_commit_sha"])


# Owner-authorized exception for the Toronto municipal review round.
# See docs/toronto-review-round.md. The project owner waived the separate
# GitHub approver requirement for his own Toronto drafts on Dec 23, 2026.
# Each entry pins one exact PR head. No future revision inherits a pin.
TORONTO_ROUND = {
    ("tor-obc-part3-inherited", "text"): "5cf51a704ed0bd78ffd2e20244271a62ba20f88c",
    ("tor-obc-part9-spatial-separation", "text"): "2c763017a4771148b1a0be7b5a75e436a20b1008",
    ("tor-obc-part3-inherited", "rules"): "1efe1ad45784cdb94735a8c2f6a382910e10ce34",
    ("tor-obc-part9-spatial-separation", "rules"): "c460accdbfeba3e28a8e76c5a4323211d4fe6e59",
    ("tor-obc-part3-inherited", "logic"): "7be28367f97b7c1d8449d23f21e10b4b7863235f",
    ("tor-obc-part9-spatial-separation", "logic"): "0b6707a42e7fd0a90703624e4b635e7cd07661c7",
    ("tor-obc-part3-inherited", "meaning"): "5e09b1b1c0d42dbc58b8b01f579c6c9e36356cc9",
    ("tor-obc-part9-spatial-separation", "meaning"): "12d9ac6c3d69678711bf5f02cfb0b466218d76f3",
    ("tor-zoning-height-setbacks", "text"): "5152264384d9c40c887e5648a84d97f380755b4b",
    ("tor-zoning-height-setbacks", "rules"): "b325ae04c13963e88e6447efe6289d8ae21f18a2",
    ("tor-zoning-height-setbacks", "logic"): "ba8b91a394f5179e73b4493c88ef4e271483b877",
    ("tor-zoning-height-setbacks", "meaning"): "e03bfe12ed0bc8bb1be073ac9d1be1abe52a8dc7",
    ("tor-trees-ch813", "text"): "fa5f76ec94076e88e67e41afb101cefca822307b",
    ("tor-trees-ch813", "rules"): "b22785ace1bd412815a5b06e2b72554130e78183",
    ("tor-trees-ch813", "logic"): "6495acd9f9dbf1255ff85cec1e9200f723b92236",
    ("tor-trees-ch813", "meaning"): "e913877f254dba0d5a7620aeb7fcdd2ee6bd1aff",
    ("tor-green-roof-ch492", "text"): "6e4b64bceb5c4a242643d00d356255256378b8a3",
}

def toronto_round(get, full, pr, key, layer, files, reviews):
    """Check the owner's exact-revision attestation for a Toronto receipt."""
    pinned = TORONTO_ROUND.get((key, layer))
    if (not pinned or full not in (CENTRAL, "richardsondx/lean-toronto-law")
            or pr["head"]["sha"] != pinned
            or pr["user"]["id"] != 812376 or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = f"contributions/{key}/{layer}.md"
    if files[0]["filename"] != path:
        return False
    def blob(ref):
        return get(f"{full}/contents/{path}?ref={ref}")["sha"]
    return blob(pinned) == blob(pr["merge_commit_sha"])

def municipal_repo(key):
    if key.startswith(("ott-", "van-")):
        return CENTRAL
    if key.startswith("tor-"):
        return "richardsondx/lean-toronto-law"
    if key.startswith("cal-"):
        return "richardsondx/lean-calgary-law"
    if key.startswith("edm-"):
        return "richardsondx/lean-alberta-municipal-law"
    return None

def municipal_owner_round(get, full, pr, key, layer, files, reviews):
    """Owner waiver for exact, scoped municipal revisions in the manifest."""
    manifest = Path(__file__).resolve().parents[1] / "docs/municipal-owner-round.json"
    pinned = json.loads(manifest.read_text()).get(f"{key}/{layer}")
    repo = municipal_repo(key)
    if (not pinned or full != repo or pr["head"]["sha"] != pinned
            or pr["user"]["id"] != 812376 or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = (PILOTS[key] + layer.title() + ".lean" if key in PILOTS
            else f"contributions/{key}/{layer}.md")
    if files[0]["filename"] != path:
        return False
    def blob(ref):
        return get(f"{full}/contents/{path}?ref={ref}")["sha"]
    return blob(pinned) == blob(pr["merge_commit_sha"])

if __package__:
    from .manitoba_owner_review import approved as manitoba_owner_round
else:
    from manitoba_owner_review import approved as manitoba_owner_round


def chapter_363_owner_round(get, full, pr, key, layer, files, reviews):
    """Check the owner's exact-revision attestation for each Chapter 363 receipt."""
    if (full != "richardsondx/lean-toronto-law" or key != "tor-ch363-building-permits"
            or layer not in LAYERS or pr["user"]["id"] != 812376
            or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = f"contributions/{key}/{layer}.md"
    if files[0]["filename"] != path:
        return False
    head = pr["head"]["sha"]
    marker = f"Chapter 363 owner approval: {layer} {head}"
    comments = get(f"{full}/issues/{pr['number']}/comments?per_page=100", True)
    if not any(
        (c.get("user") or {}).get("id") == 812376
        and marker in (c.get("body") or "").splitlines()
        and c.get("created_at") and c.get("updated_at")
        and c["created_at"] <= pr["merged_at"] and c["updated_at"] <= pr["merged_at"]
        for c in comments
    ):
        return False
    def blob(ref):
        return get(f"{full}/contents/{path}?ref={ref}")["sha"]
    return blob(head) == blob(pr["merge_commit_sha"])


# The owner explicitly waived a separate approver for his Nova Scotia work.
# Each revision still requires a fresh, authenticated owner attestation.
NOVA_OWNER_KEYS = frozenset({
    "ns-case1-alexander-graham-bell-day-act", "ns-r-s-c-45",
    "ns-r-s-c-212", "ns-2021-c-22", "ns-r-s-c-305",
    "ns-r-s-c-353", "ns-n-s-reg-197-2019",
})

def nova_owner_round(get, full, pr, key, layer, files, reviews):
    if (full != "richardsondx/lean-nova-scotia-law"
            or key not in NOVA_OWNER_KEYS or layer not in LAYERS
            or pr["user"]["id"] != 812376
            or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = f"contributions/{key}/{layer}." + ("md" if layer == "text" else "lean")
    if files[0]["filename"] != path:
        return False
    head = pr["head"]["sha"]
    marker = f"Nova Scotia owner approval: {key} {layer} {head}"
    comments = get(f"{full}/issues/{pr['number']}/comments?per_page=100", True)
    if not any(
        (c.get("user") or {}).get("id") == 812376
        and marker in (c.get("body") or "").splitlines()
        and c.get("created_at") and c.get("updated_at")
        and c["created_at"] <= pr["merged_at"] and c["updated_at"] <= pr["merged_at"]
        for c in comments
    ):
        return False
    def blob(ref):
        return get(f"{full}/contents/{path}?ref={ref}")["sha"]
    return blob(head) == blob(pr["merge_commit_sha"])


# The owner explicitly waived a separate reviewer for these Saskatchewan blocks.
# Each merged revision still requires the owner's own exact-head attestation.
SASKATCHEWAN_OWNER_BLOCKS = frozenset({
    "sk-s-10-2", "sk-i-2-01-reg-5", "sk-p-37-1-reg-16",
    "sk-t-20-2-reg-1", "sk-f-8-001-reg-27",
})

# The project owner waived a separate approver for the verified Alberta and
# British Columbia Text submissions listed here. The exception is exact-head,
# one-file, and owner-attested; normal claim and layer sequencing still apply.
PROVINCIAL_TEXT_OWNER_BLOCKS = {
    "lean-alberta-law": frozenset({"ab-building-nbc-2023"}),
    "lean-british-columbia-law": frozenset({
        "bc-96103", "bc-25024", "bc-96117", "bc-96311", "bc-96337",
        "bc-105-2022", "bc-264-84", "bc-133-2016", "bc-248-2024",
        "bc-249-2024", "bc-133-2023", "bc-357-2005",
        "bc-building-code-2024",
    }),
}

# Exact owner-authorized BC Building Code layer revisions. Each artifact must
# carry a matching, timestamped owner attestation and preserve normal sequencing.
PROVINCIAL_LAYER_OWNER_HEADS = {
    ("lean-alberta-law", "ab-building-nbc-2023", "rules"): "e283bd34a4bc475c8d122516250462344d84df2c",
    ("lean-alberta-law", "ab-building-nbc-2023", "logic"): "0a7af70553038366a28170e10beaabde9bffd8fd",
    ("lean-alberta-law", "ab-building-nbc-2023", "meaning"): "80579c29b2f9b585831e31cd74c6db5bfda8114e",
    ("lean-british-columbia-law", "bc-building-code-2024", "rules"): "a353a110d83ddafc30f4ea9fc0132248c4e39c28",
    ("lean-british-columbia-law", "bc-building-code-2024", "logic"): "5bb274b1574a9748122a2b068e0979de5f0bd750",
    ("lean-british-columbia-law", "bc-building-code-2024", "meaning"): "c404198e17dd1196992406e0129929ee74a0364f",
}

def provincial_layer_owner_round(get, full, pr, key, layer, files, reviews):
    """Accept only a pinned provincial layer with exact owner attestation."""
    repo = full.removeprefix("richardsondx/")
    pinned = PROVINCIAL_LAYER_OWNER_HEADS.get((repo, key, layer))
    if (not pinned or pr["head"]["sha"] != pinned or pr["user"]["id"] != 812376
            or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] not in ("added", "modified")
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = f"contributions/{key}/{layer}.md"
    if files[0]["filename"] != path:
        return False
    marker = f"Provincial owner approval: {layer} {pinned}"
    comments = get(f"{full}/issues/{pr['number']}/comments?per_page=100", True)
    if not any(
        (c.get("user") or {}).get("id") == 812376
        and marker in (c.get("body") or "").splitlines()
        and c.get("created_at") and c.get("updated_at")
        and c["created_at"] <= pr["merged_at"] and c["updated_at"] <= pr["merged_at"]
        for c in comments
    ):
        return False
    def blob(ref):
        return get(f"{full}/contents/{path}?ref={ref}")["sha"]
    return blob(pinned) == blob(pr["merge_commit_sha"])

def provincial_text_owner_round(get, full, pr, key, layer, files, reviews):
    """Accept only the owner's exact-head attestation for the scoped Text set."""
    repo = full.removeprefix("richardsondx/")
    if (repo not in PROVINCIAL_TEXT_OWNER_BLOCKS
            or key not in PROVINCIAL_TEXT_OWNER_BLOCKS[repo] or layer != "text"
            or pr["user"]["id"] != 812376
            or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = f"contributions/{key}/text.md"
    if files[0]["filename"] != path:
        return False
    head = pr["head"]["sha"]
    marker = f"Provincial owner approval: text {head}"
    comments = get(f"{full}/issues/{pr['number']}/comments?per_page=100", True)
    if not any(
        (c.get("user") or {}).get("id") == 812376
        and marker in (c.get("body") or "").splitlines()
        and c.get("created_at") and c.get("updated_at")
        and c["created_at"] <= pr["merged_at"] and c["updated_at"] <= pr["merged_at"]
        for c in comments
    ):
        return False
    def blob(ref):
        return get(f"{full}/contents/{path}?ref={ref}")["sha"]
    return blob(head) == blob(pr["merge_commit_sha"])

def saskatchewan_owner_round(get, full, pr, key, layer, files, reviews):
    """Accept only an owner-attested final revision of a listed Saskatchewan block."""
    if (full != "richardsondx/lean-saskatchewan-law"
            or key not in SASKATCHEWAN_OWNER_BLOCKS or layer not in LAYERS
            or pr["user"]["id"] != 812376 or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] == "CHANGES_REQUESTED" for r in reviews)):
        return False
    path = f"contributions/{key}/{layer}.{'md' if layer == 'text' else 'lean'}"
    if files[0]["filename"] != path:
        return False
    head = pr["head"]["sha"]
    marker = f"Saskatchewan owner approval: {layer} {head}"
    comments = get(f"{full}/issues/{pr['number']}/comments?per_page=100", True)
    if not any(
        (c.get("user") or {}).get("id") == 812376
        and marker in (c.get("body") or "").splitlines()
        and c.get("created_at") and c.get("updated_at")
        and c["created_at"] <= pr["merged_at"] and c["updated_at"] <= pr["merged_at"]
        for c in comments
    ):
        return False
    def blob(ref):
        return get(f"{full}/contents/{path}?ref={ref}")["sha"]
    return blob(head) == blob(pr["merge_commit_sha"])
def nb_model_round(get, full, pr, key, layer, files, reviews):
    """Owner-authorized, exact-head New Brunswick model review exception."""
    import hashlib
    if (full != "richardsondx/lean-new-brunswick-law"
            or layer not in LAYERS or pr["user"]["id"] != 812376
            or (pr.get("merged_by") or {}).get("id") != 812376
            or len(files) != 1 or files[0]["status"] != "added"
            or any(r["state"] in ("CHANGES_REQUESTED", "DISMISSED") for r in reviews)):
        return False
    root = Path(__file__).resolve().parents[1]
    policy = json.loads((root / "docs/nb-model-round.json").read_text())
    entry = policy.get(key, {}).get(layer)
    if not entry or pr["head"]["sha"] != entry:
        return False
    report = json.loads((root / "docs/nb-model-review-evidence" / (key + ".json")).read_text())
    if (report["block"] != key or report["requested_model"] not in ("google/gemini-2.5-flash-lite", "google/gemini-3.1-flash-lite")
            or report["returned_model"] != report["requested_model"]
            or report["review"][layer]["verdict"] != "PASS"):
        return False
    ext = "md" if layer == "text" else "lean"
    if files[0]["filename"] != f"contributions/{key}/{layer}.{ext}":
        return False
    # Bind the reviewed artifact and all preceding layers to the merged tree.
    for previous in LAYERS[:LAYERS.index(layer) + 1]:
        suffix = "md" if previous == "text" else "lean"
        path = f"contributions/{key}/{previous}.{suffix}"
        def content(ref):
            row = get(f"{full}/contents/{path}?ref={ref}")
            if row["type"] != "file" or row["encoding"] != "base64":
                raise ValueError("Expected a regular reviewed file")
            return base64.b64decode(row["content"])
        merged = content(pr["merge_commit_sha"])
        if hashlib.sha256(merged).hexdigest() != report["draft_sha256"][f"{previous}.{suffix}"]:
            return False
        if previous == layer and content(pr["head"]["sha"]) != merged:
            return False
    return True


def reconcile(registry, repo, number, get=read):
    full = "richardsondx/"+repo
    path = f"{full}/pulls/{number}"
    pr = get(path)
    if (pr["number"]!=number or not pr.get("merged") or not pr.get("merged_at")
            or pr["state"]!="closed" or pr["draft"] or pr["base"]["repo"]["full_name"]!=full
            or pr["base"]["ref"]!=pr["base"]["repo"]["default_branch"]
            or not SHA.fullmatch(pr.get("merge_commit_sha") or "")
            or not SHA.fullmatch(pr["head"]["sha"])):
        return "not a verified merge"
    sha = pr["merge_commit_sha"]
    if any(sha in entries.values() for entries in registry.reviews.values()):
        return "already recorded"
    refs = CLAIM.findall(pr["body"] or "")
    if len(refs)!=1:
        return "missing or ambiguous claim"
    files = get(path+"/files?per_page=100",True)
    target = artifact(registry,repo,files)
    if not target or len(files)!=pr["changed_files"]:
        return "missing or ambiguous evidence"
    key, layer = target
    claim = get(f"{CENTRAL}/issues/{refs[0]}")
    if ("pull_request" in claim or claim["number"]!=int(refs[0])
            or parse(claim["title"])!=(layer,key) or claim["user"]["id"]!=pr["user"]["id"]
            or claim["created_at"]>pr["merged_at"]
            or (claim["state"]!="open" and claim.get("state_reason")!="completed"
                and not ontario_rejected_claim(get, full, pr, key, layer, claim))):
        return "claim mismatch"
    review = claim["title"].lower().startswith("review:")
    task = registry.catalog[key]
    if review and not task["review"]:
        return "invalid review track"
    reason = registry.regional(key,layer,claim["user"]["login"].lower(),review)
    reviews = get(path+"/reviews?per_page=100",True)
    # The Toronto owner round relaxes only the separate-reviewer blockers:
    # the holder check and the reserved-draft check. Prerequisite and
    # sequence reasons from regional() still block acceptance.
    toronto_pinned = (toronto_round(get, full, pr, key, layer, files, reviews)
                      and reason in (None,
                                     "The draft needs an independent reviewer.",
                                     "This draft is already reserved, complete or inherited. Use the independent review track."))
    provincial_text_pinned = (
        provincial_text_owner_round(get, full, pr, key, layer, files, reviews)
        and reason in (None, "The draft needs an independent reviewer.")
    )
    provincial_layer_pinned = (
        provincial_layer_owner_round(get, full, pr, key, layer, files, reviews)
        and reason in (None, "The draft needs an independent reviewer.")
    )
    ontario_pinned = ontario_round(get, full, pr, key, layer, files, reviews)
    # A historical waiver can remove the owner/reviewer restriction only.
    # All sequence and prerequisite checks still run.
    if ontario_pinned:
        reason = registry.regional(key, layer, "")
    if reason and not toronto_pinned and not provincial_text_pinned and not provincial_layer_pinned:
        return reason
    if independent(reviews,pr,task.get("holder")):
        pass
    elif ontario_pinned:
        print(f"Owner-waived Ontario Steward review {key}/{layer} at {pr['head']['sha']}")
    elif toronto_pinned:
        print(f"Owner exception for agent-reviewed Toronto source artifact {key}/{layer} at {pr['head']['sha']}")
    elif provincial_text_pinned or provincial_layer_pinned:
        print(f"Provincial owner waiver {key}/{layer} at {pr['head']['sha']}")
    elif municipal_owner_round(get, full, pr, key, layer, files, reviews):
        print(f"Municipal owner waiver {key}/{layer} at {pr['head']['sha']}")
    elif owner_round(get, full, pr, key, layer, files, reviews):
        print(f"Owner exception for agent-reviewed NBC source artifact {key}/{layer} at {pr['head']['sha']}")
    elif manitoba_owner_round(get, full, pr, key, layer, files, reviews):
        print(f"Owner-authorized Manitoba model reviews for {key}/{layer} at {pr['head']['sha']}")
    elif saskatchewan_owner_round(get, full, pr, key, layer, files, reviews):
        print(f"Owner waiver for Saskatchewan {key}/{layer} at {pr['head']['sha']}")
    elif nb_model_round(get, full, pr, key, layer, files, reviews):
        print(f"Owner-authorized OpenRouter review for {key}/{layer} at {pr['head']['sha']}")
    elif chapter_363_owner_round(get, full, pr, key, layer, files, reviews):
        print(f"Owner approval for agent-reviewed Chapter 363 source artifact {layer} at {pr['head']['sha']}")
    elif nova_owner_round(get, full, pr, key, layer, files, reviews):
        print(f"Owner waiver for Nova Scotia {key}/{layer} at {pr['head']['sha']}")
    else:
        if __package__:
            from .steward_text import approved
        else:
            from steward_text import approved
        if layer != "text" or not approved(get,pr,files,int(refs[0]),reviews):
            return "no independent approval of final revision"
    registry.reviews.setdefault(key,{})[layer] = sha
    return "accepted"

def collect(registry, repos, get=read):
    pending = []
    unavailable = set()
    for repo in repos:
        path = f"richardsondx/{repo}/pulls?state=closed&sort=updated&direction=desc&per_page=100"
        try:
            rows = get(path,True)
        except subprocess.CalledProcessError:
            unavailable.add(repo)
            continue
        for pr in rows:
            if pr.get("merged_at") and CLAIM.search(pr["body"] or ""):
                pending.append((pr["merged_at"],repo,int(pr["number"])))
    # Historical merges can arrive out of layer order. Retry only prerequisite
    # failures after a pass advances the ledger, and stop at a fixed point.
    pending.sort()
    while pending:
        deferred = []
        advanced = False
        for item in pending:
            _, repo, n = item
            try:
                result = reconcile(registry, repo, n, get)
            except subprocess.CalledProcessError:
                unavailable.add(repo)
                continue
            print(f"{repo}#{n} {result}")
            if result == "accepted":
                advanced = True
            elif result.startswith("Prerequisite"):
                deferred.append(item)
        if not advanced:
            break
        pending = deferred
    if unavailable:
        print("::warning::Approval scan incomplete, retrying next run for "+", ".join(sorted(unavailable)))

def run(apply=False, get=read, put=None):
    registry = Registry()
    snapshot = registry.live_snapshot
    if apply and snapshot is None:
        raise RuntimeError("Apply requires an authenticated live ledger snapshot")
    before = snapshot[2] if snapshot else json.loads(json.dumps(registry.reviews))
    sources = json.loads((Path(__file__).resolve().parents[1] / "docs/regional-sources.json").read_text())
    if not set(sources) <= {task["repo"] for task in registry.catalog.values()}:
        raise ValueError("Unregistered regional repository")
    collect(registry,sources+["lean-canadian-law"],get)
    if before == registry.reviews:
        return
    output = (json.dumps(registry.reviews,indent=2,sort_keys=True)+"\n").encode()
    if not apply:
        print(output.decode())
        return
    # Optimistic concurrency. Never replace concurrent approvals or edit a claim.
    path = CENTRAL+"/contents/"+LEDGER
    if read_live_reviews() != snapshot:
        raise RuntimeError("Ledger changed. Retry from updated main.")
    payload = dict(branch=LEDGER_BRANCH,sha=snapshot[1],message=LEDGER_MESSAGE,
                   content=base64.b64encode(output).decode())
    if put is None:
        subprocess.run(["gh","api","repos/"+path,"-X","PUT","--input","-"],
                       input=json.dumps(payload).encode(),stdout=subprocess.DEVNULL,check=True)
    else:
        put(path,payload)
    if os.getenv("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a") as handle:
            print("updated=true", file=handle)

if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply",action="store_true")
    args = parser.parse_args()
    if args.apply:
        os.environ["REGIONAL_LIVE_LEDGER"] = "1"
    run(args.apply)
