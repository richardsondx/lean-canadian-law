import base64
import copy
import json
import unittest
from unittest.mock import patch
from tools import regional_merges as m

ON="on-esa-20-2"
TOR="tor-813-12f"
OWNER=dict(login="owner",id=1,type="User")
REVIEWER=dict(login="reader",id=2,type="User")

def fixture(key,repo,layer,n,sha):
    full="richardsondx/"+repo
    path=f"{full}/pulls/{n}"
    prefix={"rules":"Claim","logic":"Lift","meaning":"Meaning","text":"Text"}[layer]
    pr=dict(number=n,merged=True,state="closed",draft=False,merged_at=f"2026-12-18T12:{n:02}:00Z",
            merge_commit_sha=sha,head={"sha":"f"*40},user=OWNER,changed_files=1,
            base=dict(ref="main",repo=dict(full_name=full,default_branch="main")),
            body=f"Regional claim: https://github.com/{m.CENTRAL}/issues/{n}")
    claim=dict(number=n,created_at="2026-12-17T00:00:00Z",state="open",user=OWNER,title=f"{prefix}: {key}")
    review=dict(id=n,submitted_at="2026-12-18T11:59:00Z",commit_id="f"*40,
                state="APPROVED",author_association="COLLABORATOR",user=REVIEWER)
    filename=m.PILOTS[key]+layer.title()+".lean" if key in m.PILOTS else f"contributions/{key}/{layer}.md"
    return {path:pr,path+"/files?per_page=100":[dict(filename=filename,status="added",additions=1)],
            path+"/reviews?per_page=100":[review],f"{m.CENTRAL}/issues/{n}":claim}

class Regional(unittest.TestCase):
    def setUp(self):
        self.r=m.Registry()
        self.r.reviews={key:{"text":"a"*64} for key in [ON,TOR]}
        self.repo=self.r.catalog[ON]["repo"]
        self.data=fixture(ON,self.repo,"rules",1,"b"*40)
        self.path="richardsondx/"+self.repo+"/pulls/1"

    def get(self,path,many=False):
        if "/pulls?" in path:
            return [self.data[self.path]] if path.startswith("richardsondx/"+self.repo+"/") else []
        return self.data[path]

    def test_invalid(self):
        for field,value in [("merged",False),("state","open"),("draft",True),("changed_files",2),("body","")]:
            with patch.dict(self.data[self.path],{field:value}):
                self.assertTrue(m.reconcile(self.r,self.repo,1,self.get)!="accepted")
        for field,value in [("user",OWNER),("commit_id","d"*40),("state","DISMISSED"),
                            ("author_association","NONE"),("submitted_at","2027-01-01")]:
            with patch.dict(self.data[self.path+"/reviews?per_page=100"][0],{field:value}):
                self.assertIn("independent",m.reconcile(self.r,self.repo,1,self.get))
        for field,value in [("title","Claim: "+TOR),("user",REVIEWER),("state","closed")]:
            with patch.dict(self.data[m.CENTRAL+"/issues/1"],{field:value}):
                self.assertEqual(m.reconcile(self.r,self.repo,1,self.get),"claim mismatch")
        with patch.dict(self.data[self.path]["base"],ref="fork"):
            self.assertNotEqual(m.reconcile(self.r,self.repo,1,self.get),"accepted")
        with patch.dict(self.data[self.path+"/files?per_page=100"][0],filename="README.md"):
            self.assertNotEqual(m.reconcile(self.r,self.repo,1,self.get),"accepted")
        self.assertEqual(list(self.r.reviews[ON]),["text"])

    def test_toronto(self):
        repo=self.r.catalog[TOR]["repo"]
        self.data=fixture(TOR,repo,"rules",2,"c"*40)
        self.assertIn("Prerequisite",m.reconcile(self.r,repo,2,self.get))
        for key in self.r.catalog[TOR]["requires"]:
            self.r.reviews[key]={layer:"d"*40 for layer in m.LAYERS}
        self.assertEqual(m.reconcile(self.r,repo,2,self.get),"accepted")
        self.assertIsNone(self.r.regional(TOR,"logic","another"))
        self.assertEqual(m.reconcile(self.r,repo,2,self.get),"already recorded")

    def test_write_and_conflict(self):
        before=copy.deepcopy(self.r.reviews)
        self.r.live_snapshot=("f"*40, "e"*40, before)
        writes=[]
        with (patch.object(m,"Registry",return_value=self.r),
              patch.object(m,"read_live_reviews",return_value=self.r.live_snapshot) as read):
            m.run(True,self.get,lambda path,payload:writes.append(payload))
            self.assertEqual(len(writes),1)
            self.assertEqual(writes[0]["branch"],"regional-approvals")
            saved=json.loads(base64.b64decode(writes[0]["content"]))
            self.assertEqual(saved[ON]["rules"],"b"*40)
            self.assertEqual(saved[TOR],before[TOR])
            read.return_value=("1"*40, "2"*40, saved)
            initial_snapshot=self.r.live_snapshot
            self.r.live_snapshot=read.return_value
            m.run(True,self.get,lambda path,payload:writes.append(payload))
            self.assertEqual(len(writes),1)
            self.r.live_snapshot=initial_snapshot
            self.r.reviews=copy.deepcopy(before)
            with self.assertRaises(RuntimeError):
                m.run(True,self.get,lambda *_:self.fail("overwrote another merge"))

    def test_sync_main_only_receipt_without_new_pr(self):
        raw=copy.deepcopy(self.r.reviews)
        raw[TOR]["rules"]="b"*40  # A previously recorded live-only receipt.
        self.r.live_snapshot=("f"*40, "e"*40, raw)
        key="nbc-part9-spatial-separation"
        self.r.reviews={**raw,key:{"text":"c"*40}}
        writes=[]
        with (patch.object(m,"Registry",return_value=self.r),
              patch.object(m,"read_live_reviews",return_value=self.r.live_snapshot),
              patch.object(m,"collect",return_value=None)):
            m.run(True,self.get,lambda path,payload:writes.append(payload))
            self.assertEqual(len(writes),1)
            self.assertEqual(writes[0]["sha"],"e"*40)
            saved=json.loads(base64.b64decode(writes[0]["content"]))
            self.assertEqual(saved[key],{"text":"c"*40})
            self.assertEqual(saved[TOR],raw[TOR])
            self.r.live_snapshot=("1"*40,"2"*40,saved)
            m.run(True,self.get,lambda path,payload:writes.append(payload))
            self.assertEqual(len(writes),1)


class LiveLedger(unittest.TestCase):
    def test_only_verified_additions(self):
        from tools import claim_gate as gate
        head = {"sha":"a"*40, "author":{"id":41898282},
                "commit":{"message":gate.LEDGER_MESSAGE,"verification":{"verified":True}}}
        original = {ON:{"text":"d"*64}, TOR:{"text":"f"*40}}
        ledger = {ON:{"text":"d"*64,"rules":"a"*40}}
        def read(command):
            if "/commits/" in command[-1]:
                return json.dumps(head)
            self.assertTrue(command[-1].endswith("?ref="+head["sha"]))
            return json.dumps({"sha":"e"*40,"content":base64.b64encode(json.dumps(ledger).encode()).decode()})
        with patch.object(gate.subprocess,"check_output",side_effect=read):
            snapshot = gate.read_live_reviews()
            self.assertEqual(snapshot,(head["sha"],"e"*40,ledger))
            self.assertEqual(gate.combine_reviews(original,snapshot[2]),{**ledger,TOR:original[TOR]})
            self.assertNotIn(TOR,snapshot[2])
            with patch.dict(head["author"],id=1), self.assertRaises(ValueError):
                gate.read_live_reviews()
            with patch.dict(head["commit"]["verification"],verified=False), self.assertRaises(ValueError):
                gate.read_live_reviews()
            ledger[ON]["text"]="1"*40
            with self.assertRaisesRegex(ValueError,"overwrite"):
                gate.combine_reviews(original,gate.read_live_reviews()[2])

class OwnerRound(unittest.TestCase):
    def test_exact_scope(self):
        self.assertEqual(len(m.NBC_ROUND), 6)
        for (key, layer), head in m.NBC_ROUND.items():
            self.assertIn(layer, ("rules", "logic", "meaning"))
            owner = dict(id=812376)
            pr = dict(user=owner, merged_by=owner, head=dict(sha=head), merge_commit_sha="b"*40)
            files = [dict(filename=f"contributions/{key}/{layer}.md", status="added")]
            def allowed(p=pr, rows=files, reviews=(), repo=m.CENTRAL, changed=False):
                def get(url):
                    return dict(sha="c"*40 if changed and url.endswith(head) else "d"*40)
                return m.owner_round(get, repo, p, key, layer, rows, reviews)
            self.assertTrue(allowed())
            self.assertFalse(allowed(dict(pr, user=OWNER)))
            self.assertFalse(allowed(dict(pr, merged_by=None)))
            self.assertFalse(allowed(dict(pr, head=dict(sha="a"*40))))
            self.assertFalse(allowed(rows=files*2))
            self.assertFalse(allowed(changed=True))
            self.assertFalse(allowed(repo="another/repo"))
            self.assertFalse(allowed(reviews=[dict(state="CHANGES_REQUESTED")]))

class MunicipalRound(unittest.TestCase):
    def test_only_exact_owner_merges(self):
        pins = json.loads((m.Path(m.__file__).resolve().parents[1] /
                           "docs/municipal-owner-round.json").read_text())
        self.assertEqual(len(pins), 28)
        for name, head in pins.items():
            key, layer = name.split("/")
            full = m.municipal_repo(key)
            path = (m.PILOTS[key]+layer.title()+".lean" if key in m.PILOTS
                    else f"contributions/{key}/{layer}.md")
            pr = dict(head=dict(sha=head), user=dict(id=812376),
                      merged_by=dict(id=812376), merge_commit_sha="b"*40)
            files = [dict(filename=path, status="added")]
            def check(reviews=(), get=lambda url: dict(sha="a"*40)):
                return m.municipal_owner_round(get,full,pr,key,layer,files,reviews)
            self.assertTrue(check())
            self.assertFalse(check([dict(state="CHANGES_REQUESTED")]))
            self.assertFalse(check(get=lambda url: dict(sha=url.split("=")[-1])))
            files.append(files[0])
            self.assertFalse(check())
            files.pop()
            pr["merged_by"]["id"] = 1
            self.assertFalse(check())
            pr["merged_by"]["id"] = 812376
            pr["head"]["sha"] = "0"*40
            self.assertFalse(check())


class ProvincialTextOwnerRound(unittest.TestCase):
    def test_only_exact_owner_attested_text_additions(self):
        for repo, keys in m.PROVINCIAL_TEXT_OWNER_BLOCKS.items():
            for key in keys:
                full = "richardsondx/" + repo
                path = f"contributions/{key}/text.md"
                head = "a" * 40
                merge = "b" * 40
                pr = dict(number=77, user=dict(id=812376), merged_by=dict(id=812376),
                          head=dict(sha=head), merge_commit_sha=merge,
                          merged_at="2026-12-28T12:00:00Z")
                files = [dict(filename=path, status="added")]
                marker = f"Provincial owner approval: text {head}"
                comments = [dict(user=dict(id=812376), body=marker,
                                 created_at="2026-12-28T11:00:00Z",
                                 updated_at="2026-12-28T11:00:00Z")]
                def get(url, many=False):
                    if url.endswith("/issues/77/comments?per_page=100"):
                        return comments
                    return {"sha": "c" * 40 if url.endswith("?ref=" + head)
                            or url.endswith("?ref=" + merge) else "d" * 40}
                self.assertTrue(m.provincial_text_owner_round(
                    get, full, pr, key, "text", files, []))
                self.assertFalse(m.provincial_text_owner_round(
                    get, full, pr, key, "rules", files, []))
                self.assertFalse(m.provincial_text_owner_round(
                    get, full, pr, key, "text", files * 2, []))
                self.assertFalse(m.provincial_text_owner_round(
                    get, full, pr, key, "text", files,
                    [dict(state="CHANGES_REQUESTED")]))
                pr["merged_by"]["id"] = 1
                self.assertFalse(m.provincial_text_owner_round(
                    get, full, pr, key, "text", files, []))
                pr["merged_by"]["id"] = 812376
                comments.clear()
                self.assertFalse(m.provincial_text_owner_round(
                    get, full, pr, key, "text", files, []))
class OntarioRound(unittest.TestCase):
    def test_pins_are_unique_and_paths_resolve(self):
        pins = m.ontario_pins()
        self.assertEqual(len(pins), 31)
        self.assertEqual(len({p["number"] for p in pins}), 31)
        registry = m.Registry()
        for p in pins:
            files = [dict(filename=p["path"], status="added", additions=1)]
            self.assertEqual(m.artifact(registry, "lean-ontario-law", files),
                             (p["key"], p["layer"]))

    def test_waiver_requires_exact_revision_and_unchanged_blob(self):
        pin = m.ontario_pins()[0]
        owner = dict(id=812376)
        pr = dict(number=pin["number"], user=owner, merged_by=owner,
                  head=dict(sha=pin["head"]), merge_commit_sha="a"*40,
                  body=f"Regional claim: https://github.com/{m.CENTRAL}/issues/{pin['claim']}")
        files = [dict(filename=pin["path"], status="added")]
        def allowed(p=pr, f=files, reviews=(), repo="richardsondx/lean-ontario-law",
                    changed=False):
            def get(path):
                return dict(sha="b"*40 if changed and path.endswith(pin["head"]) else "c"*40)
            return m.ontario_round(get, repo, p, pin["key"], pin["layer"], f, reviews)
        self.assertTrue(allowed())
        self.assertFalse(allowed(dict(pr, head=dict(sha="d"*40))))
        self.assertFalse(allowed(dict(pr, merged_by=None)))
        self.assertFalse(allowed(f=files*2))
        self.assertFalse(allowed(repo=m.CENTRAL))
        self.assertFalse(allowed(changed=True))
        self.assertFalse(allowed(reviews=[dict(state="CHANGES_REQUESTED")]))

    def test_bot_rejection_recovery_is_pinned_and_layer_specific(self):
        pin = next(p for p in m.ontario_pins() if p["number"] == 9)
        pr = dict(number=pin["number"], head=dict(sha=pin["head"]))
        claim = dict(number=pin["claim"], closed_by=dict(login="github-actions[bot]"),
                     state_reason="not_planned")
        comment = dict(user=dict(login="github-actions[bot]"),
                       body=f"Claim unavailable. Prerequisite · Complete text for {pin['key']}.")
        def allowed(c=claim, p=pr, comments=(comment,)):
            return m.ontario_rejected_claim(lambda *_: comments, "richardsondx/lean-ontario-law",
                                           p, pin["key"], pin["layer"], c)
        self.assertTrue(allowed())
        self.assertFalse(allowed(dict(claim, number=999)))
        self.assertFalse(allowed(dict(claim, closed_by=dict(login="someone"))))
        self.assertFalse(allowed(dict(claim, state_reason="completed")))
        self.assertFalse(allowed(p=dict(pr, head=dict(sha="a"*40))))
        self.assertFalse(allowed(comments=[dict(comment, body="Claim unavailable.")]))
        self.assertFalse(allowed(comments=[dict(comment, user=dict(login="someone"))]))

class CollectionOrder(unittest.TestCase):
    def test_retries_prerequisites_after_progress(self):
        rows = [dict(merged_at="1", number=1, body="Regional claim: https://github.com/richardsondx/lean-canadian-law/issues/1"),
                dict(merged_at="2", number=2, body="Regional claim: https://github.com/richardsondx/lean-canadian-law/issues/2")]
        accepted = []
        def reconcile(registry, repo, number, get):
            if number == 1 and 2 not in accepted:
                return "Prerequisite · Complete text."
            accepted.append(number)
            return "accepted"
        with patch.object(m, "reconcile", side_effect=reconcile):
            m.collect(None, ["lean-ontario-law"], lambda *_: rows)
        self.assertEqual(accepted, [2, 1])

class SaskatchewanOwnerRound(unittest.TestCase):
    def test_owner_attestation(self):
        owner = dict(id=812376)
        head = "a" * 40
        pr = dict(user=owner, merged_by=owner, head=dict(sha=head),
                  merge_commit_sha="b" * 40, number=1, merged_at="2026-12-23T12:00:00Z")
        key, layer = "sk-s-10-2", "rules"
        files = [dict(filename=f"contributions/{key}/{layer}.lean", status="added")]
        comment = dict(user=owner, body=f"Saskatchewan owner approval: {layer} {head}",
                       created_at="2026-12-23T11:00:00Z", updated_at="2026-12-23T11:00:00Z")
        def allowed(p=pr, rows=files, comments=None, repo="richardsondx/lean-saskatchewan-law",
                    block=key, reviews=(), changed=False):
            def get(path, many=False):
                if many:
                    return [comment] if comments is None else comments
                return dict(sha="c" if changed and path.endswith(head) else "d")
            return m.saskatchewan_owner_round(get, repo, p, block, layer, rows, reviews)
        self.assertTrue(allowed())
        self.assertFalse(allowed(p=dict(pr, user=dict(id=1))))
        self.assertFalse(allowed(p=dict(pr, merged_by=None)))
        self.assertFalse(allowed(rows=files * 2))
        self.assertFalse(allowed(comments=[]))
        self.assertFalse(allowed(comments=[dict(comment, user=dict(id=1))]))
        self.assertFalse(allowed(comments=[dict(comment, updated_at="2026-12-24")]))
        self.assertFalse(allowed(repo=m.CENTRAL))
        self.assertFalse(allowed(block="sk-other"))
        self.assertFalse(allowed(changed=True))
        self.assertFalse(allowed(reviews=[dict(state="CHANGES_REQUESTED")]))

class ProvincialLayerOwnerRound(unittest.TestCase):
    def test_only_pinned_exact_owner_attested_layers(self):
        self.assertEqual({(repo, key, layer) for repo, key, layer
                          in m.PROVINCIAL_LAYER_OWNER_HEADS
                          if repo == "lean-alberta-law"}, {
            ("lean-alberta-law", "ab-building-nbc-2023", "rules"),
            ("lean-alberta-law", "ab-building-nbc-2023", "logic"),
            ("lean-alberta-law", "ab-building-nbc-2023", "meaning"),
        })
        for (repo, key, layer), head in m.PROVINCIAL_LAYER_OWNER_HEADS.items():
            full = "richardsondx/" + repo
            path = f"contributions/{key}/{layer}.md"
            merge = "b" * 40
            pr = dict(number=77, user=dict(id=812376), merged_by=dict(id=812376),
                      head=dict(sha=head), merge_commit_sha=merge,
                      merged_at="2026-12-30T04:00:00Z")
            files = [dict(filename=path, status="added")]
            marker = f"Provincial owner approval: {layer} {head}"
            comments = [dict(user=dict(id=812376), body=marker,
                             created_at="2026-12-30T03:00:00Z",
                             updated_at="2026-12-30T03:00:00Z")]
            def get(url, many=False):
                if url.endswith("/issues/77/comments?per_page=100"):
                    return comments
                return {"sha": "c" * 40}
            self.assertTrue(m.provincial_layer_owner_round(
                get, full, pr, key, layer, files, []))
            self.assertFalse(m.provincial_layer_owner_round(
                get, full, pr, key, layer, files * 2, []))
            self.assertFalse(m.provincial_layer_owner_round(
                get, full, pr, key, layer, files,
                [dict(state="CHANGES_REQUESTED")]))
            pr["head"]["sha"] = "0" * 40
            self.assertFalse(m.provincial_layer_owner_round(
                get, full, pr, key, layer, files, []))
            pr["head"]["sha"] = head
            pr["merged_by"]["id"] = 1
            self.assertFalse(m.provincial_layer_owner_round(
                get, full, pr, key, layer, files, []))
