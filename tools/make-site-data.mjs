#!/usr/bin/env node
// Generates site-data.json: every number and status the public site
// (law.nshipyard.com) shows, in one file. Run by the site-data GitHub
// Action in this repo, which publishes the file to the site-data
// branch. The site reads that file at page load, so the site stays
// current with no site deploy and no commit to main.
//
// Sources: this repo's own files (results/counts.json,
// docs/rules-blocks.json, docs/judgement-queue.json), its git history
// (commits per day), and the GitHub API with the Action's own token
// (pull requests, Steward review comments, check runs, claim issues,
// and the other jurisdiction repos).
//
// Two sections exist for the Activity section on each block page:
// - claimHistory: a map from block ID to that block's claim events,
//   oldest first, each {claimant, issue, opened, closed, state, pr,
//   reason}. opened is the date the claim was filed (every entry
//   shows when the block was claimed); closed is the date the claim
//   issue closed, or null while it stands open. state is one of
//   held, completed, released, duplicate, closed; pr is the merged
//   pull request that completed the claim, else null; reason is one
//   sentence from the Steward comment that released or duplicated
//   the claim, else null. The derivation is documented above the
//   claimHistory code below.
// - judgingHistory: a map from block ID to that block's judging
//   events, oldest first, each {judge, pr, date, kind, cleared}.
//   kind is second-reading or cross-family, from the registry
//   verification's layer; judge is the GitHub login named in the
//   verification's who text, else null; pr is the merged
//   verification pull request for the block merged on the entry's
//   date (or the block's only verification pull request), else
//   null; cleared is true only on the earliest cross-family entry
//   of a block that no longer stands in the judgement queue.
// Run: node tools/make-site-data.mjs [out-path]
import { execFileSync } from "node:child_process";
import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const OWNER = "richardsondx", REPO = "lean-canadian-law";
const headers = { Accept: "application/vnd.github+json", "User-Agent": "lean-canadian-law-site-data" };
if (process.env.GITHUB_TOKEN) headers.Authorization = `Bearer ${process.env.GITHUB_TOKEN}`;
// GitHub returns an empty 204 for contributors of an empty repository,
// so get() treats 204 the same as 404: no data, not an error.
async function get(url) { const r = await fetch(url, { headers }); if (r.status === 204 || r.status === 404) return null; if (!r.ok) throw new Error(`${url} -> ${r.status}`); return r.json(); }
// Paginated form of get() for list endpoints: follows ?page= until a
// short page comes back, so a list longer than one page (100 items)
// is never silently cut to its newest page. The open-issues list
// passed 100 items on Dec 10, 2026, and every open claim older than
// that page fell out of the published data (claim #129 among them),
// so blocks with a live claim showed as unclaimed on the site.
async function getAll(url) { const out = []; for (let page = 1; ; page++) { const d = await get(`${url}&page=${page}`); if (!Array.isArray(d) || d.length === 0) break; out.push(...d); if (d.length < 100) break; } return out; }
const readJson = p => JSON.parse(readFileSync(join(root, p), "utf8"));

// --- counts (federal shape) ---
const fc = readJson("results/counts.json");
const instrumentsTotal = fc.instruments && typeof fc.instruments === "object" ? Object.values(fc.instruments).reduce((a, b) => a + b, 0) : fc.instruments;
const counts = { sections: fc.sections, subdivisions: fc.subdivisions, internalRefs: fc.internalRefs, externalRefs: fc.externalRefs, defRefs: fc.defRefs, refsChecked: fc.internalRefs + fc.externalRefs + fc.defRefs, instruments: instrumentsTotal, acts: fc.instruments?.["en-acts"] ?? null, regs: fc.instruments?.["en-regs"] ?? null, liveSections: fc.sections - (fc.tombstoneSections ?? 0), repealedSections: fc.tombstoneSections ?? null, dangling: (fc.faults?.internal ?? 0) + (fc.faults?.externalBreakdown?.notInIndex ?? 0), defFaultsLocal: fc.defRefsFamily?.scope_local?.faults ?? fc.faults?.defRefs ?? null, defFaultsFamily: fc.defRefsFamily?.scope_family?.faults ?? null, shards: fc.shards ?? null, tombstoneRefs: fc.refsToTombstones ?? null, tableUnresolved: fc.tableRefs?.unresolved ?? null };

// --- blocks registry ---
const reg = readJson("docs/rules-blocks.json");
const regBlocks = reg.blocks || reg;
const rulesCount = b => {
  try {
    const data = readJson(`results/${b.id}-rules.json`);
    const list = Array.isArray(data) ? data : data?.rules;
    if (Array.isArray(list)) return list.length;
  } catch {}
  const lead = (b.notes || "").match(/^(\d+)\s+rules/);
  if (lead) return parseInt(lead[1], 10);
  for (const v of b.verifications || []) { const m = (v.scope || "").match(/of\s+(\d+)\s+rules/); if (m) return parseInt(m[1], 10); }
  const any = (b.notes || "").match(/(\d+)\s+rules/);
  return any ? parseInt(any[1], 10) : 0;
};
const blocks = regBlocks.map(b => ({ id: b.id, title: b.title, act: b.act, status: b.status, holder: b.holder ?? null, claimedOn: b.claimedOn ?? null, landedOn: b.landedOn ?? null, updated: b.updated ?? null, verifications: b.verifications ?? [], dependsOn: b.dependsOn ?? [], rules: rulesCount(b) }));
let blocksSummary = {
  total: blocks.length,
  done: blocks.filter(b => b.status === "done").length,
  claimed: blocks.filter(b => b.status === "claimed" || b.status === "in-review").length,
  unclaimed: blocks.filter(b => b.status === "unclaimed").length,
  rulesWritten: blocks.reduce((n, b) => n + (b.rules || 0), 0),
};
// --- the home page challenge record (docs/challenge.json): a sponsor
// naming a challenge, and the standing example block, live in this
// repo so the public card updates on the next publish with no site
// deploy. A missing or malformed file publishes as no record, and the
// site keeps its baked values.
let challenge = null;
try {
  const chRaw = readJson("docs/challenge.json");
  if (chRaw && typeof chRaw.exampleBlockId === "string" && chRaw.exampleBlockId) {
    const cur = chRaw.current;
    challenge = {
      current: cur && typeof cur.title === "string" && typeof cur.sponsor === "string" && (typeof cur.blockId === "string" || cur.blockId === null)
        ? { title: cur.title, sponsor: cur.sponsor, blockId: cur.blockId } : null,
      exampleBlockId: chRaw.exampleBlockId,
    };
  }
} catch { /* no challenge file yet: the site keeps its baked record */ }

const jqRaw = readJson("docs/judgement-queue.json");
const judgementQueue = (jqRaw.items || []).map(it => ({ id: it.id, kind: it.kind || "block", title: it.title, claim: it.claim ?? null, writer: it.writer ?? null, writerGithub: /maintainer/i.test(it.writer || "") ? OWNER : (/^[A-Za-z0-9-]+$/.test((it.writer || "").trim()) ? it.writer.trim() : null), writerFamily: it.writerFamily ?? null, sinceDate: it.sinceDate ?? it.since ?? null, briefUrl: it.briefUrl }));

// --- activity from git history ---
let activity = { total: 0, days: [] };
try {
  const out = execFileSync("git", ["-C", root, "log", "--date=short", "--pretty=%ad"], { encoding: "utf8" });
  const map = new Map();
  for (const line of out.split("\n")) { const d = line.trim(); if (d) map.set(d, (map.get(d) ?? 0) + 1); }
  const days = [...map.entries()].sort((a, b) => (a[0] < b[0] ? -1 : 1)).map(([date, commits]) => ({ date, commits }));
  activity = { total: days.reduce((n, d) => n + d.commits, 0), days };
} catch { /* shallow checkout in some runs: activity stays empty, site falls back */ }

// --- pull requests, Steward reviews, checks, claim issues ---
const stewardMark = "I'm Steward. I review pull requests";
const knownBlocks = new Set(blocks.map(b => b.id));
const blockFromText = (title, body) => {
  const text = `${title || ""} ${body || ""}`;
  for (const tok of text.match(/[a-z]{2,}(?:-[a-z0-9]+)+/g) || []) if (knownBlocks.has(tok)) return tok;
  const t = (title || "").match(/`?([a-z]{2,}(?:-[a-z0-9]+)+)`?/);
  if (t) return t[1];
  const m = (body || "").match(/Block\s*(?:id)?\s*[:#]?\s*`?([a-z]{2,}(?:-[a-z0-9]+)+)`?/i);
  return m ? m[1] : null;
};
const kindOf = title => /verification/i.test(title) ? "verification" : /rules block/i.test(title) ? "rules" : "other";
const claimFromBody = body => { const m = (body || "").match(/[Cc]laim(?:\s+issue)?\s*#(\d+)/); return m ? parseInt(m[1], 10) : null; };
// The open pull request filed under a claim issue, for the claim
// card's pull request icon: the earliest-filed open pull request
// whose body names the claim, else null. Defined once here; the
// open list itself is built below, so this only runs after it.
const openPrForClaim = n => { const ps = open.filter(p => p.claimIssue === n); return ps.length ? Math.min(...ps.map(p => p.number)) : null; };
async function checksState(sha) {
  const d = await get(`https://api.github.com/repos/${OWNER}/${REPO}/commits/${sha}/check-runs?per_page=100`);
  const runs = d?.check_runs || [];
  if (!runs.length) return "none";
  if (runs.some(r => r.status !== "completed")) return "running";
  if (runs.every(r => r.conclusion === "success")) return "green";
  return "failed";
}
// The open pull request list passed 100 items on Dec 11, 2026, so it
// goes through getAll like the open issues list below: a single page
// silently cut the published list to the newest 100 and every older
// open pull request fell off the site.
const openPrs = await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/pulls?state=open&per_page=100`);
const open = [];
for (const pr of openPrs) {
  const comments = await get(`https://api.github.com/repos/${OWNER}/${REPO}/issues/${pr.number}/comments?per_page=100`);
  const steward = (comments || []).filter(x => x.body && x.body.includes(stewardMark)).sort((a, b) => (a.created_at < b.created_at ? 1 : -1))[0];
  open.push({
    number: pr.number, title: pr.title, author: pr.user.login, avatar: pr.user.avatar_url, url: pr.html_url,
    createdAt: pr.created_at.slice(0, 10), updatedAt: pr.updated_at.slice(0, 10), draft: !!pr.draft,
    block: blockFromText(pr.title, pr.body), kind: kindOf(pr.title), awaitingDetermination: /awaiting determination/i.test(pr.title), claimIssue: claimFromBody(pr.body),
    stewardReviewed: !!steward, stewardReviewedAt: steward ? steward.created_at.slice(0, 10) : null, stewardUrl: steward ? steward.html_url : null,
    checks: await checksState(pr.head.sha),
  });
}
const closedPrs = await get(`https://api.github.com/repos/${OWNER}/${REPO}/pulls?state=closed&per_page=30`);
const mergedRecent = (closedPrs || []).filter(p => p.merged_at).slice(0, 10).map(p => ({ number: p.number, title: p.title, author: p.user.login, avatar: p.user.avatar_url, url: p.html_url, mergedAt: p.merged_at.slice(0, 10), block: blockFromText(p.title, p.body), kind: kindOf(p.title) }));
const issues = await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/issues?state=open&per_page=100`);
const claims = (issues || []).filter(i => !i.pull_request && /^Claim:/i.test(i.title)).map(i => {
  const m = i.title.match(/Claim:\s*`?([a-z0-9-]+)`?/i);
  return { number: i.number, block: m ? m[1] : null, author: i.user.login, avatar: i.user.avatar_url, createdAt: i.created_at.slice(0, 10), url: i.html_url, pr: openPrForClaim(i.number) };
}).filter(c => c.block);
// Lift claims, recognized the same way as block claims: the lift
// claim template (.github/ISSUE_TEMPLATE/lift-claim.md) files an
// issue titled "Lift: <block-id>" with the lift-claim label, so the
// title carries the block and the author is the claimant. The first
// open lift claim naming a block holds it, as with block claims.
const liftClaims = (issues || []).filter(i => !i.pull_request && /^Lift:/i.test(i.title)).map(i => {
  const m = i.title.match(/Lift:\s*`?([a-z0-9-]+)`?\s*$/i);
  return { number: i.number, block: m ? m[1] : null, author: i.user.login, avatar: i.user.avatar_url, createdAt: i.created_at.slice(0, 10), url: i.html_url };
}).filter(c => c.block && knownBlocks.has(c.block));
const liftClaimByBlock = new Map();
for (const lc of liftClaims) if (!liftClaimByBlock.has(lc.block)) liftClaimByBlock.set(lc.block, lc);
// Closed lift claims, for the lifter record below: merging a lift
// closes its claim, so the person who lifted a block is found on the
// closed claim, not the open one. Fetched with getAll like the open
// issues list; a single page would silently drop older claims.
const closedIssuesForLifts = await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/issues?state=closed&per_page=100`);
const closedLiftClaims = (closedIssuesForLifts || []).filter(i => !i.pull_request && /^Lift:/i.test(i.title)).map(i => {
  const m = i.title.match(/Lift:\s*`?([a-z0-9-]+)`?\s*$/i);
  return { number: i.number, block: m ? m[1] : null, closedAt: i.closed_at };
}).filter(c => c.block && knownBlocks.has(c.block));
// Merged pull requests, for resolving which PR closed a lift claim.
// The contributors section below fetches its own capped list; this
// derivation needs every merged PR, so it paginates with getAll.
const mergedPrsForLifts = (await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/pulls?state=closed&per_page=100`)).filter(p => p.merged_at);
// The PR that closed a lift claim: a merged PR whose body closes,
// fixes, or resolves the issue, or whose claim reference names it
// (the same claimFromBody match the open PR list uses). A pull
// request body can mention a claim for many reasons, including
// documenting a generator change (PR #876 named claim #670 as a
// fixture case), without being the PR that closed it. So when
// several merged PRs resolve to the same claim, the winner is the
// one whose merged_at sits closest to the claim's closed_at: the
// merge is what closes the claim, so the closing PR merged at the
// moment the claim closed, while later mentions merged later.
const closingPrFor = claim => {
  const matches = mergedPrsForLifts.filter(p =>
    new RegExp(`(?:Closes?|Fixes|Resolves?)\\s+#${claim.number}\\b`, "i").test(p.body || "") ||
    claimFromBody(p.body) === claim.number);
  if (!matches.length) return null;
  const closedMs = Date.parse(claim.closedAt);
  matches.sort((a, b) =>
    Math.abs(Date.parse(a.merged_at) - closedMs) - Math.abs(Date.parse(b.merged_at) - closedMs) ||
    Date.parse(a.merged_at) - Date.parse(b.merged_at));
  return matches[0];
};
// The stage overlay's note text, for the fallback below: a block
// lifted before the lift claim track opened (ita-cwb, PR #652) has
// no lift claim at all, closed or open, but its paragraph in the
// overlay note names the pull request that lifted it.
let overlayNote = "";
try { overlayNote = readJson("tools/federal-picture.json").note || ""; } catch { /* no overlay file: no fallback text */ }
// A block's paragraph in the overlay note: paragraphs begin with the
// block ID at a sentence start, so a block's paragraph runs from its
// own sentence-start mention to the next block's, or to the end.
const noteParagraphOf = blockId => {
  const starts = [];
  for (const id of knownBlocks) {
    let idx = overlayNote.indexOf(id);
    while (idx !== -1) {
      const atStart = idx === 0 || overlayNote.slice(idx - 2, idx) === ". ";
      const after = overlayNote[idx + id.length] || "";
      if (atStart && !/[a-z0-9-]/.test(after)) starts.push({ id, idx });
      idx = overlayNote.indexOf(id, idx + 1);
    }
  }
  starts.sort((a, b) => a.idx - b.idx);
  const mine = starts.find(s => s.id === blockId);
  if (!mine) return "";
  const next = starts.find(s => s.idx > mine.idx);
  return overlayNote.slice(mine.idx, next ? next.idx : undefined);
};
// Lifter per block: the author of the merged PR that closed the
// block's lift claim. When a block carries several closed lift
// claims, the one whose closing PR merged holds the record; failing
// that, the latest closed claim, with no person attached. A block
// with no closed lift claim falls back to the PR its overlay note
// paragraph names. No resolvable PR, no person: the fields stay null
// rather than guess.
const lifterByBlock = new Map();
{
  const byBlock = new Map();
  for (const c of closedLiftClaims) {
    if (!byBlock.has(c.block)) byBlock.set(c.block, []);
    byBlock.get(c.block).push(c);
  }
  for (const b of blocks) {
    const claimsForBlock = byBlock.get(b.id);
    let rec = null;
    if (claimsForBlock && claimsForBlock.length) {
      const sorted = claimsForBlock.slice().sort((a, b) => (a.closedAt < b.closedAt ? 1 : -1));
      for (const c of sorted) { const pr = closingPrFor(c); if (pr) { rec = { lifter: pr.user.login, liftPr: pr.number }; break; } }
    } else {
      const m = noteParagraphOf(b.id).match(/PR #(\d+)/);
      if (m) { const pr = mergedPrsForLifts.find(p => p.number === parseInt(m[1], 10)); if (pr) rec = { lifter: pr.user.login, liftPr: pr.number }; }
    }
    lifterByBlock.set(b.id, rec || { lifter: null, liftPr: null });
  }
}
// The summary counts a block as taken the way the site shows it: a
// block with an open claim issue or an open pull request against it
// is taken, even while the registry still calls it unclaimed.
// A block whose work is submitted reads In review: an open pull
// request that is not a draft names the block. The claim stays on the
// block, so the block stays reserved against duplicate work; only the
// state moves. Derived here from the pull request list, so no registry
// bookkeeping has to run for the state to show.
const readyBlocks = new Set();
for (const p of open) if (p.block && !p.draft) readyBlocks.add(p.block);
for (const b of blocks) if (b.status !== "done" && b.status !== "in-review" && readyBlocks.has(b.id)) b.status = "in-review";
const takenBlocks = new Set();
for (const cl of claims) if (cl.block && blocks.some(b => b.id === cl.block)) takenBlocks.add(cl.block);
for (const p of open) if (p.block) takenBlocks.add(p.block);
blocksSummary.claimed = blocks.filter(b => b.status !== "done" && (b.status === "claimed" || b.status === "in-review" || takenBlocks.has(b.id))).length;
blocksSummary.unclaimed = blocksSummary.total - blocksSummary.done - blocksSummary.claimed;

// --- federal picture (Design Plan Stage 1): the four layers the site
// shows for the federal jurisdiction, computed from results/counts.json
// and docs/rules-blocks.json, per docs/federal-picture.schema.json.
// A block's stage comes from the overlay in tools/federal-picture.json,
// never from the registry: the registry does not gain a stage field, so
// block pull requests cannot conflict with it. A block with no overlay
// entry is prose-encoded, the starting stage of every block. A block's
// lift claim state comes from the open lift claim issues above, the
// same source the block claims come from.
let stageOverlay = {};
try { stageOverlay = readJson("tools/federal-picture.json").blockStages || {}; } catch { /* no overlay file: every block is prose-encoded */ }
const stageOf = b => stageOverlay[b.id] || "prose-encoded";
const blockStages = {};
for (const b of blocks) blockStages[b.id] = stageOf(b);
// Lift state per block, for the Layer 3 cards: a block at a lifted
// stage reports lifted even if a lift claim still stands open against
// it; a block with an open lift claim reports claimed, with the
// claimant and the issue; every other block is unclaimed. A lifted
// entry also carries lifter and liftPr, the author and number of the
// merged PR that closed the block's lift claim, both null when no
// closing PR can be resolved. Every entry carries pr, the open pull
// request filed under the block's lift claim, for the card's pull
// request icon: null when no such pull request stands open (a
// lifted block's pull request has merged, and liftPr names it).
const liftedStage = s => s === "logic-lifted" || s === "bilingual-m3-verified";
const blockLiftClaims = {};
for (const b of blocks) {
  const lc = liftClaimByBlock.get(b.id) || null;
  const lifted = liftedStage(stageOf(b));
  blockLiftClaims[b.id] = {
    state: lifted ? "lifted" : lc ? "claimed" : "unclaimed",
    claimant: lc ? lc.author : null,
    issue: lc ? lc.number : null,
    pr: lc ? openPrForClaim(lc.number) : null,
    ...(lifted ? (lifterByBlock.get(b.id) || { lifter: null, liftPr: null }) : {}),
  };
}
const blocksLiftClaimed = blocks.filter(b => b.status === "done" && !liftedStage(stageOf(b)) && liftClaimByBlock.has(b.id)).length;
const stageCount = s => blocks.filter(b => stageOf(b) === s).length;
const proofCount = layer => blocks.reduce((n, b) => n + (b.verifications || []).filter(v => v.layer === layer).length, 0);
const federalPicture = {
  schemaVersion: 1,
  generatedFrom: { counts: "results/counts.json", registry: "docs/rules-blocks.json" },
  layers: {
    structural: {
      sections: fc.sections,
      tablesResolved: (fc.tableRefs?.total ?? 0) - (fc.tableRefs?.unresolved ?? 0),
      tablesTotal: fc.tableRefs?.total ?? 0,
      // A definition is closed when the term is defined somewhere in
      // its Act family, the F2 family scope in results/counts.json.
      definitionsClosed: fc.defRefs - (fc.defRefsFamily?.scope_family?.faults ?? fc.faults?.defRefs ?? 0),
      definitionsTotal: fc.defRefs,
      duplicatesFederal: fc.faults?.duplicates ?? 0,
      danglingRefs: (fc.faults?.internal ?? 0) + (fc.faults?.externalBreakdown?.notInIndex ?? 0),
      refsToTombstones: fc.refsToTombstones ?? 0,
    },
    coverage: { blocksDone: blocksSummary.done, blocksTotal: blocksSummary.total },
    lifting: {
      blocksLifted: stageCount("logic-lifted") + stageCount("bilingual-m3-verified"),
      blocksLiftClaimed,
      bilingualVerified: stageCount("bilingual-m3-verified"),
    },
    coherence: {
      // Proofs on record in the registry under the M3 layers. No
      // verification carries one of these layers yet, so both counts
      // are 0 until the first M3 run lands.
      crossRegimeProofs: proofCount("m3-cross-regime"),
      bilingualProofs: proofCount("bilingual-m3"),
      // Populated from live finding issues with a method recorded in
      // the finding template (plan rule 5).
      findings: [],
    },
  },
  blockStages,
  blockLiftClaims,
};
const submissions = { counts: { open: open.length, unreviewed: open.filter(p => !p.stewardReviewed).length, reviewed: open.filter(p => p.stewardReviewed).length, mergedRecent: mergedRecent.length, openClaims: claims.length }, open, mergedRecent, claims };

// --- claim history, for the Activity section on each block page ---
// One entry per claim issue per block, oldest first, so a change of
// hands has a clear record: who claimed the block, when, and how the
// claim ended. The derivation is mechanical, in this order:
// (1) An open claim issue is a claim that stands: state held, with
//     closed, pr, and reason all null.
// (2) A closed claim issue first looks for a Steward ruling on the
//     issue itself: a comment by the repo owner carrying one of the
//     tight ruling forms below, latest first, duplicate tested
//     before released. A Steward ruling on the issue is the
//     authority for released and duplicate claims, so this step
//     runs before the closing pull request step: a pull request
//     body can reference a claim for many reasons (a registry
//     update, a history change) without completing it, and claims
//     #129 and #26 were first published as completed that way, by
//     pull requests #869 and #877 naming them, though both claims
//     were released on their issues. The ruling forms are tight on
//     purpose: the loose word tests this step replaces read a
//     waitlist sentence about a possible future release as a
//     release ruling (claims #605 and #650). The duplicate forms
//     are "closed as the duplicate", "is the duplicate",
//     "duplicate of #N", and "this claim cannot stand" (the
//     Dec 11, 2026 duplicate closures ruled a later claim dead in
//     those words when an earlier claim already held its block).
//     The release forms are "this claim is released", "releasing
//     this claim", "claim releases on", "release the claims that
//     have no code", and "released under the 48". A comment counts
//     as a ruling comment when its author is the repo owner and it
//     carries a ruling form, or carries the Steward mark (both
//     forms on the record, "I'm Steward." and "I am Steward.",
//     count; the mark alone assigns no state, and requiring the
//     first form lost claim #152, whose ruling comment opens with
//     the second). The first comment carrying a ruling form
//     decides, and reason is the single sentence of that comment
//     containing the matched form, trimmed and capped at 200
//     characters, taken from the record only.
// (3) With no ruling, the issue looks for its closing pull
//     request: a merged pull request whose body closes, fixes, or
//     resolves the issue, or whose claim reference names it (the
//     closingPrFor match the lift record uses), with merged_at on
//     the issue's closing date. Found, the state is completed and
//     pr is that pull request's number.
// (4) A closed claim with neither a ruling nor a closing pull
//     request is state closed, with pr and reason null. (Claim
//     #649 stands here: its claimant closed it with no comment on
//     the issue, so no ruling exists for any scan to find.)
// Closed claim issues come from the paginated closed-issues list
// the lifter record already fetched (closedIssuesForLifts); the
// block is parsed with the same title match the open claims use,
// and claims for names outside the registry (the jurisdiction
// claims, like "Claim: lean-yukon-law") never enter. The merged
// pull request list is mergedPrsForLifts, the same paginated list;
// the capped contributors list further down stays untouched.
const stewardClaimMarks = ["I'm Steward.", "I am Steward."];
const duplicateRulings = [/closed as (?:the |a )?duplicate/i, /is the duplicate/i, /duplicate of #\d+/i, /this claim cannot stand/i];
const releaseRulings = [/this claim is released/i, /releasing this claim/i, /claim releases on/i, /release the claims that have no code/i, /released under the 48/i];
const closedClaimIssues = (closedIssuesForLifts || []).filter(i => !i.pull_request && /^Claim:/i.test(i.title)).map(i => {
  const m = i.title.match(/Claim:\s*`?([a-z0-9-]+)`?/i);
  return { number: i.number, block: m ? m[1] : null, author: i.user.login, createdAt: i.created_at.slice(0, 10), closedAt: i.closed_at ? i.closed_at.slice(0, 10) : null };
}).filter(c => c.block && knownBlocks.has(c.block));
const claimHistory = {};
for (const b of blocks) claimHistory[b.id] = [];
for (const c of claims) {
  if (claimHistory[c.block]) claimHistory[c.block].push({ claimant: c.author, issue: c.number, opened: c.createdAt, closed: null, state: "held", pr: null, reason: null });
}
for (const c of closedClaimIssues) {
  let state = "closed", pr = null, reason = null;
  const comments = await get(`https://api.github.com/repos/${OWNER}/${REPO}/issues/${c.number}/comments?per_page=100`) || [];
  const rulingComments = comments.filter(x => x.user && x.user.login === OWNER && x.body &&
    (stewardClaimMarks.some(m => x.body.includes(m)) || duplicateRulings.some(p => p.test(x.body)) || releaseRulings.some(p => p.test(x.body))))
    .sort((a, b) => (a.created_at < b.created_at ? 1 : -1));
  for (const cm of rulingComments) {
    let kw = null;
    for (const p of duplicateRulings) if (p.test(cm.body)) { state = "duplicate"; kw = p; break; }
    if (!kw) for (const p of releaseRulings) if (p.test(cm.body)) { state = "released"; kw = p; break; }
    if (!kw) continue;
    const sentence = cm.body.split(/(?<=[.!?])\s+/).find(s => kw.test(s)) || "";
    reason = sentence.trim().slice(0, 200) || null;
    break;
  }
  if (state === "closed") {
    const closer = closingPrFor(c);
    if (closer && closer.merged_at.slice(0, 10) === c.closedAt) { state = "completed"; pr = closer.number; }
  }
  claimHistory[c.block].push({ claimant: c.author, issue: c.number, opened: c.createdAt, closed: c.closedAt, state, pr, reason });
}
for (const b of blocks) claimHistory[b.id].sort((a, b) => (a.opened < b.opened ? -1 : a.opened > b.opened ? 1 : a.issue - b.issue));

// --- judging history, for the same Activity section: who judged
// each block, from the registry verifications the blocks payload
// already carries. The raw verification text names the judge in
// prose and carries no pull request or cleared flag, so the site
// cannot render a judging line from it; this list derives one.
// Only the two judging layers count: second-reading and
// cross-family-judge (the registry's other layers are
// adjudications and pipeline passes, not judgings). judge is the
// GitHub login the who text names, as "@login" or as the
// contributed run's runner, else null. pr is the merged
// verification pull request for the block merged on the entry's
// date, else the block's only verification pull request, else
// null. cleared follows the judgement queue's own rule (a block
// stands on the queue while no cross-family verification is
// recorded): the earliest cross-family entry of a block that no
// longer stands on the queue is the one that cleared it, and no
// other entry clears.
const judgementIds = new Set(judgementQueue.map(it => it.id));
const judgingHistory = {};
for (const b of blocks) {
  const judged = (b.verifications || []).filter(v => v.layer === "second-reading" || v.layer === "cross-family-judge");
  const firstCross = judged.filter(v => v.layer === "cross-family-judge" && v.date).map(v => v.date).sort()[0] || null;
  const entries = judged.map(v => {
    const kind = v.layer === "cross-family-judge" ? "cross-family" : "second-reading";
    const who = v.who || "";
    const at = who.match(/@([A-Za-z0-9-]+)/);
    const runner = who.match(/contributed run,?\s*(?:by\s+)?@?([A-Za-z0-9-]+)/i);
    const cands = mergedPrsForLifts.filter(p => blockFromText(p.title, p.body) === b.id && kindOf(p.title) === "verification");
    const exact = v.date ? cands.filter(p => p.merged_at.slice(0, 10) === v.date).sort((a, b) => a.number - b.number) : [];
    return {
      judge: at ? at[1] : runner ? runner[1] : null,
      pr: exact.length ? exact[0].number : cands.length === 1 ? cands[0].number : null,
      date: v.date ?? null,
      kind,
      cleared: kind === "cross-family" && v.date === firstCross && !judgementIds.has(b.id),
    };
  });
  entries.sort((a, b) => ((a.date || "") < (b.date || "") ? -1 : (a.date || "") > (b.date || "") ? 1 : 0));
  judgingHistory[b.id] = entries;
}

// --- contributors with work waiting (landed work is recorded on the site) ---
const byAuthor = new Map();
const getW = (author, avatar) => { if (!byAuthor.has(author)) byAuthor.set(author, { author, avatar, claims: [], registryClaims: [], prs: [], blocks: [], reviewed: 0 }); return byAuthor.get(author); };
for (const pr of open) { if (pr.author.endsWith("[bot]")) continue; const w = getW(pr.author, pr.avatar); w.prs.push(pr.number); if (pr.stewardReviewed) w.reviewed++; if (pr.block && !w.blocks.includes(pr.block)) w.blocks.push(pr.block); }
for (const cl of claims) { if (cl.author.endsWith("[bot]")) continue; const w = getW(cl.author, `https://github.com/${cl.author}.png?size=64`); w.claims.push(cl.number); if (cl.block && !w.blocks.includes(cl.block)) w.blocks.push(cl.block); }
for (const b of blocks) {
  if (b.status !== "claimed" && b.status !== "in-review") continue;
  const u = (b.holder || "").replace(/\s*\([^)]*\)\s*$/, "").trim();
  if (!/^[A-Za-z0-9-]+$/.test(u) || u === OWNER) continue;
  const w = getW(u, `https://github.com/${u}.png?size=64`);
  if (!w.registryClaims.includes(b.id)) w.registryClaims.push(b.id);
  if (!w.blocks.includes(b.id)) w.blocks.push(b.id);
}
const waitingContributors = [...byAuthor.values()].sort((a, b) => (b.prs.length + b.claims.length + b.registryClaims.length) - (a.prs.length + a.claims.length + a.registryClaims.length));

// --- jurisdictions ---
const JUR = [["federal", REPO], ["ontario", "lean-ontario-law"], ["alberta", "lean-alberta-law"], ["british-columbia", "lean-british-columbia-law"], ["quebec", "lean-quebec-law"], ["manitoba", "lean-manitoba-law"], ["saskatchewan", "lean-saskatchewan-law"], ["nova-scotia", "lean-nova-scotia-law"], ["new-brunswick", "lean-new-brunswick-law"], ["newfoundland-and-labrador", "lean-newfoundland-law"], ["prince-edward-island", "lean-pei-law"], ["yukon", "lean-yukon-law"], ["northwest-territories", "lean-northwest-territories-law"], ["nunavut", "lean-nunavut-law"]];
const jurisdictions = [];
const learned = [];
const learnedFrom = (slug, j) => { if (!j) return; const total = j.instruments && typeof j.instruments === 'object' ? Object.values(j.instruments).reduce((a,b)=>a+b,0) : j.instruments; const faults = [{ key: 'internalUnmatched', count: j.faults?.internal ?? 0 }, { key: 'defUnmatched', count: j.faults?.defRefs ?? 0 }, { key: 'duplicates', count: j.faults?.duplicates ?? 0 }, { key: 'divergences', count: j.divergences ?? 0 }]; if (slug === 'federal') { faults.push({ key: 'dangling', count: (j.faults?.internal ?? 0) + (j.faults?.externalBreakdown?.notInIndex ?? 0) }, { key: 'defLocal', count: j.defRefsFamily?.scope_local?.faults ?? j.faults?.defRefs ?? 0 }, { key: 'defFamily', count: j.defRefsFamily?.scope_family?.faults ?? 0 }, { key: 'tombstoneRefs', count: j.refsToTombstones ?? 0 }, { key: 'tableUnresolved', count: j.tableRefs?.unresolved ?? 0 }); } learned.push({ slug, sections: j.sections ?? null, subdivisions: j.subdivisions ?? null, refsChecked: (j.internalRefs ?? 0) + (j.externalRefs ?? 0) + (j.defRefs ?? 0), instruments: total ?? null, faults, externalUnresolved: j.faults?.externalBreakdown?.notInIndex ?? null }); };

// A provincial repo may carry results/status.json, written by its own
// build run at close-out: build state, Lean and Lake versions, shard
// count and build result, verifier and judge verdicts, updated-at.
// Done requires that file, complete with both verdicts recorded: a
// repo that has pushed counts but no complete status file is still
// building, and reads In progress. (A counts file lands early now,
// as units push during the build, so counts alone prove nothing.)
// The federal repo is the exception: it carries no status file, and
// its counts file still decides. Key spellings are read tolerantly
// (camelCase or snake_case), because each province's run writes the
// file.
const statusFileOf = (j) => {
  if (!j || typeof j !== "object") return null;
  const pick = (...keys) => { for (const k of keys) if (j[k] != null) return j[k]; return null; };
  const buildState = pick("buildState", "build_state", "state", "status");
  const verifierVerdict = pick("verifierVerdict", "verifier_verdict", "verifier");
  const judgeVerdict = pick("judgeVerdict", "judge_verdict", "judge");
  const complete = typeof buildState === "string" && /^(complete|completed|done|finished)$/i.test(buildState.trim());
  return {
    buildState: buildState ?? null,
    complete: complete && verifierVerdict != null && judgeVerdict != null,
    verifierVerdict: verifierVerdict ?? null,
    judgeVerdict: judgeVerdict ?? null,
    leanVersion: pick("leanVersion", "lean_version", "lean"),
    lakeVersion: pick("lakeVersion", "lake_version", "lake"),
    shards: pick("shards", "shardCount", "shard_count"),
    buildResult: pick("buildResult", "build_result"),
    claimIssue: pick("claimIssue", "claim_issue", "claim"),
    updatedAt: pick("updatedAt", "updated_at", "updated"),
  };
};

// Licence-gated jurisdictions: a licence or copyright gate stops the
// build before it starts, so these never read as Not started or
// Claimed, whatever repos or claim issues exist. The site shows the
// "Permission needed" label with the reason below, on the grid and on
// the jurisdiction page. One entry per gated jurisdiction, with the
// reason in both languages.
const LICENCE_GATED = {
  "quebec": { reasonEn: "Permission needed. LegisQuebec says authorization from Publications du Quebec, plus royalties, is needed to reproduce Quebec law, and downloading it to process with AI needs authorization too. Quebec law will not be built until that changes.", reasonFr: "Autorisation requise. LégisQuébec dit qu'il faut une autorisation de Publications du Québec, plus des redevances, pour reproduire le droit du Québec, et que son téléchargement pour un traitement par IA exige aussi une autorisation. Le droit du Québec ne sera pas construit tant que cela ne change pas." },
  "prince-edward-island": { reasonEn: "Permission needed. The province's open government licence does not say the legislation PDFs are covered, and its copyright policy allows covered material to be reproduced only unmodified, so a derived corpus cannot be shown to be permitted. A claim was opened, recorded, and closed at this gate.", reasonFr: "Autorisation requise. La licence de gouvernement ouvert de la province ne dit pas que les PDF des lois sont couverts, et sa politique de droit d'auteur permet de reproduire le matériel couvert seulement sans modification, alors on ne peut pas montrer qu'un corpus dérivé est permis. Une réservation a été ouverte, consignée et fermée à cette étape." },
  "newfoundland-and-labrador": { reasonEn: "Permission needed. The House of Assembly copyright statement allows excerpts and citations for research, and requires express written approval for commercial use. It does not permit publishing a public corpus of derived statutory structure. A claim stands open, with the finding posted.", reasonFr: "Autorisation requise. L'énoncé de droit d'auteur de la Chambre d'assemblée permet les extraits et les citations pour la recherche et exige une approbation écrite expresse pour un usage commercial. Il ne permet pas de publier un corpus public de structure législative dérivée. Une réservation reste ouverte, et le constat est publié." },
};

for (const [slug, repo] of JUR) {
  const gated = LICENCE_GATED[slug];
  if (gated) { jurisdictions.push({ slug, status: "Permission needed", repoUrl: null, counts: null, createdAt: null, pushedAt: null, reasonEn: gated.reasonEn, reasonFr: gated.reasonFr, people: [] }); continue; }
  const meta = await get(`https://api.github.com/repos/${OWNER}/${repo}`);
  const claimIssue = (issues || []).find(i => new RegExp(`^Claim:\\s*${repo}\\b`, "i").test(i.title || ""));
  const claimant = claimIssue ? { login: claimIssue.user.login, avatar: claimIssue.user.avatar_url } : null;
  if (!meta) {
    // No repo yet. An open claim issue naming the repo (Claim:
    // lean-manitoba-law) means the build is claimed, with the claimant.
    jurisdictions.push({ slug, status: claimant ? "Claimed" : "Not started", repoUrl: null, counts: null, createdAt: null, pushedAt: null, claimedBy: claimant, people: claimant ? [claimant] : [] });
    continue;
  }
  const f = await get(`https://api.github.com/repos/${OWNER}/${repo}/contents/results/counts.json`);
  let c = null;
  if (f?.content) { const j = JSON.parse(Buffer.from(f.content, "base64").toString("utf8")); c = { sections: j.sections ?? null, subdivisions: j.subdivisions ?? null, refsChecked: (j.internalRefs ?? 0) + (j.externalRefs ?? 0) + (j.defRefs ?? 0), faultsInternal: j.faults?.internal ?? null, duplicates: j.faults?.duplicates ?? null, divergences: j.divergences ?? null }; }
  const sf = await get(`https://api.github.com/repos/${OWNER}/${repo}/contents/results/status.json`);
  let statusFile = null;
  if (sf?.content) { try { statusFile = statusFileOf(JSON.parse(Buffer.from(sf.content, "base64").toString("utf8"))); } catch { statusFile = null; } }
  const contribs = await get(`https://api.github.com/repos/${OWNER}/${repo}/contributors?per_page=30`);
  const people = Array.isArray(contribs) ? contribs.filter(x => !/\[bot\]$/i.test(x.login)).map(x => ({ login: x.login, avatar: x.avatar_url })) : [];
  if (claimant && !people.some(x => x.login === claimant.login)) people.unshift(claimant);
  jurisdictions.push({ slug, status: statusFile ? (statusFile.complete ? "Done" : "In progress") : (slug === "federal" && c ? "Done" : "In progress"), repoUrl: meta.html_url, counts: c, createdAt: meta.created_at.slice(0, 10), pushedAt: meta.pushed_at.slice(0, 10), claimedBy: claimant, people, statusFile });
  if (f?.content) learnedFrom(slug, JSON.parse(Buffer.from(f.content, "base64").toString("utf8")));
}


// --- agents live now, from the registry: claimed blocks, heartbeat
// counts stay 0 until a run reports in through the registry ---
const holderUser = h => {
  const t = (h || "").replace(/\s*\([^)]*\)\s*$/, "").trim();
  if (/maintainer/i.test(h || "")) return OWNER;
  return /^[A-Za-z0-9-]+$/.test(t) ? t : null;
};
const agentsLive = { totalAgentsOnItNow: 0, entries: blocks.filter(b => b.status === "claimed" || b.status === "in-review").map(b => ({ blockId: b.id, title: b.title, holder: b.holder, status: b.status, claimedOn: b.claimedOn, heartbeat: null, agentsOnItNow: 0, note: "Taken, on the project's list of blocks. No agent has reported in, so this block shows as taken, not working now." })) };

// --- just finished: events built from registry dates, newest first ---
const finishedEvents = [];
for (const b of regBlocks) {
  const actor = holderUser(b.holder);
  if (!actor) continue;
  const title = b.title;
  if (b.claimedOn || b.status === "claimed" || b.status === "in-review" || b.status === "done") finishedEvents.push({ date: b.claimedOn ?? null, blockId: b.id, github: actor, en: `Took on the ${title} block.`, fr: `A pris le bloc ${title}.` });
  if (b.landedOn) finishedEvents.push({ date: b.landedOn, blockId: b.id, github: actor, en: `The ${title} block landed and is marked done.`, fr: `Le bloc ${title} est arrivé et est marqué terminé.` });
  for (const v of b.verifications || []) if (v.date) finishedEvents.push({ date: v.date, blockId: b.id, github: actor, en: `A check of the ${title} block was written down.`, fr: `Une vérification du bloc ${title} a été consignée.` });
}
finishedEvents.sort((a, b) => (a.date === b.date ? 0 : a.date ? (b.date ? (a.date < b.date ? 1 : -1) : -1) : 1));


// --- contributors: landed work from merged PRs, in-flight work from
// open PRs and claim issues, one entry per person ---
const allClosed = await get(`https://api.github.com/repos/${OWNER}/${REPO}/pulls?state=closed&per_page=100`) || [];
const allMerged = allClosed.filter(p => p.merged_at);
const rulesByBlock = new Map(blocks.map(b => [b.id, b.rules]));
const people = new Map();
const person = (login, avatar) => {
  if (!people.has(login)) people.set(login, { login, avatar: avatar || `https://github.com/${login}.png`, landed: { mergedPrs: [], blocksWritten: [], checksRun: [], rulesWritten: 0 }, waiting: { claims: [], openPrs: [] } });
  return people.get(login);
};
for (const p of allMerged) {
  if (/\[bot\]$/.test(p.user.login)) continue;
  const block = blockFromText(p.title, p.body);
  const kind = kindOf(p.title);
  const w = person(p.user.login, p.user.avatar_url);
  w.landed.mergedPrs.push({ number: p.number, title: p.title, block, kind, mergedAt: p.merged_at.slice(0, 10), url: p.html_url });
  if (kind === "rules" && block) { w.landed.blocksWritten.push(block); w.landed.rulesWritten += rulesByBlock.get(block) || 0; }
  if (kind === "verification" && block) w.landed.checksRun.push(block);
}
for (const c of claims) { if (/\[bot\]$/.test(c.author)) continue; const w = person(c.author, c.avatar); w.waiting.claims.push(c); }
for (const p of submissions.open) { if (/\[bot\]$/.test(p.author)) continue; const w = person(p.author, p.avatar); w.waiting.openPrs.push({ number: p.number, title: p.title, block: p.block, kind: p.kind, draft: p.draft, stewardReviewed: p.stewardReviewed, checks: p.checks, url: p.url }); }
for (const b of regBlocks) {
  const u = holderUser(b.holder);
  if (u && u !== OWNER && (b.status === "claimed" || b.status === "in-review")) { const w = person(u, null); if (!w.waiting.claims.some(c => c.block === b.id) && !w.waiting.openPrs.some(p => p.block === b.id)) w.waiting.claims.push({ number: null, block: b.id, author: u, createdAt: b.claimedOn, url: `https://github.com/${REPO}` }); }
}
// Registry credit: a block that stands done in the registry counts as
// written by its holder, even when it landed before work arrived by
// pull request (the two pilot blocks). The holder mapping matches the
// site's: the text before any parenthesis, with "project maintainers"
// meaning the repo owner. A block a merged pull request already
// credited is not counted twice.
const holderLogin = holder => { if (!holder) return null; const base = holder.replace(/\s*\([^)]*\)\s*$/, "").trim(); if (base === "project maintainers") return OWNER; if (/^[A-Za-z0-9-]+$/.test(base)) return base; return null; };
for (const b of blocks) {
  if (b.status !== "done") continue;
  const login = holderLogin(b.holder);
  if (!login) continue;
  const w = person(login, null);
  if (!w.landed.blocksWritten.includes(b.id)) { w.landed.blocksWritten.push(b.id); w.landed.rulesWritten += b.rules || 0; w.landed.registryBlocks = [...(w.landed.registryBlocks || []), { id: b.id, title: b.title, rules: b.rules ?? null }]; }
}

const contributors = [...people.values()].sort((a, b) => a.login.localeCompare(b.login));

// --- findings, from the Finding issues: open waits for validation,
// closed with a merged fix pull request naming the same code is fixed ---
const closedIssues = await get(`https://api.github.com/repos/${OWNER}/${REPO}/issues?state=closed&per_page=100`) || [];
const sectionOf = (body, name) => {
  const heading = name.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  const parts = (body || "").split(new RegExp(`^## ${heading}\\s*$`, "m"));
  return parts[1]?.split(/^## /m)[0].trim() ?? "";
};
const bulletsOf = txt => txt.split("\n").filter(l => l.startsWith("- ")).map(l => l.slice(2).trim());
const JUR_BY_REPO = { "lean-canadian-law": "Federal", "lean-ontario-law": "Ontario", "lean-alberta-law": "Alberta", "lean-british-columbia-law": "British Columbia", "lean-quebec-law": "Quebec", "lean-manitoba-law": "Manitoba", "lean-saskatchewan-law": "Saskatchewan", "lean-nova-scotia-law": "Nova Scotia", "lean-new-brunswick-law": "New Brunswick", "lean-newfoundland-law": "Newfoundland and Labrador", "lean-pei-law": "Prince Edward Island", "lean-yukon-law": "Yukon", "lean-northwest-territories-law": "Northwest Territories", "lean-nunavut-law": "Nunavut" };
const findings = [];
for (const i of [...(issues || []), ...closedIssues]) {
  if (i.pull_request) continue;
  if (!/^Finding:\s/.test(i.title || "")) continue;
  const rest = i.title.replace(/^Finding:\s+/, "");
  const idM = rest.match(/^([A-Z]{2,}-\d+-\d+|\S+\s+D\d+)\b/);
  const id = idM ? idM[1] : rest.split(" ")[0];
  const claimTxt = sectionOf(i.body, "Claim").split("\n")[0].trim() || rest;
  const locTxt = sectionOf(i.body, "Locations");
  const repoFull = (locTxt.match(/Repo:\s*(\S+)/) || [])[1] || `${OWNER}/${REPO}`;
  const repo = repoFull.split("/")[1] || repoFull;
  const sampleBullets = bulletsOf(sectionOf(i.body, "Sample"));
  const sizeM = (sampleBullets[0] || "").match(/Items checked:\s*(\d+)/);
  const methodBullets = bulletsOf(sectionOf(i.body, "Method"));
  const sourceTxt = (methodBullets[0] || "").replace(/^Official source checked against:\s*/, "");
  let status = "awaiting-validation", fixedBy = null, fixDate = null, fixUrl = null;
  if (i.state === "closed") {
    const fix = allMerged.find(pr => new RegExp(`\\b${id.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}\\b`).test(pr.title || ""));
    if (fix) { status = "fixed"; fixedBy = fix.user.login; fixDate = fix.merged_at.slice(0, 10); fixUrl = fix.html_url; }
    else status = "confirmed";
  }
  const foundByLine = bulletsOf(sectionOf(i.body, "How it was found (Design Plan v2, rule 5)"))
    .find(line => /^Found by:/i.test(line));
  const foundBy = foundByLine?.match(/^Found by:\s*`?(lean-decide|m2|m3|audit)`?(?:\s|$)/i)?.[1].toLowerCase();
  if (i.state === "open" && foundBy) {
    federalPicture.layers.coherence.findings.push({ title: i.title, foundBy, href: i.html_url });
  }
  findings.push({ id, claim: { en: claimTxt, fr: claimTxt }, repo, repoUrl: `https://github.com/${repoFull}`, jurisdiction: JUR_BY_REPO[repo] || "Federal", reporterGithub: i.user.login, sampleSize: sizeM ? Number(sizeM[1]) : null, sample: { en: sampleBullets.join(" "), fr: sampleBullets.join(" ") }, status, filedOn: i.created_at.slice(0, 10), issueUrl: i.html_url, source: { en: sourceTxt, fr: sourceTxt }, fixedBy, fixDate, fixUrl, determinationBy: null });
}
findings.sort((a, b) => a.filedOn < b.filedOn ? -1 : 1);

// --- challenges: the sponsor-named work lists, derived from the
// registry, the picture stages, and the claims list on every run.
// Nothing here is copied by hand. The only hand-kept input is
// docs/sponsor-challenges.json, the sponsor entries; an entry closes
// itself when its work completes (a write block reaches done, or a
// lift block leaves the prose-encoded stage).
let sponsorEntries = [];
try { const f = readJson("docs/sponsor-challenges.json"); if (Array.isArray(f)) sponsorEntries = f; } catch { /* no sponsor file yet: no named challenges */ }
const claimByBlock = new Map();
for (const cl of claims) if (cl.block && !claimByBlock.has(cl.block)) claimByBlock.set(cl.block, cl);
const chHolderLogin = h => { const m = (h || "").match(/\(([A-Za-z0-9-]+)\)/); return m ? m[1] : holderLogin(h); };
const chBlockUrl = id => `https://law.nshipyard.com/b/${id}/`;
const chAgentUrl = id => `https://law.nshipyard.com/b/${id}/agent.txt`;
const sponsorNamed = sponsorEntries.map(e => {
  const b = blocks.find(x => x.id === e.blockId);
  let status = e.status || "active";
  if (b && e.kind === "write" && b.status === "done") status = "done";
  if (b && e.kind === "lift" && (blockStages[e.blockId] || "prose-encoded") !== "prose-encoded") status = "done";
  return { ...e, status, title: b ? b.title : e.blockId, act: b ? b.act : "", percentComplete: status === "done" ? 100 : 0, blockUrl: chBlockUrl(e.blockId), agentUrl: chAgentUrl(e.blockId) };
});
const activeNamed = sponsorNamed.filter(e => e.status === "active");
const currentChallenge = activeNamed.length ? activeNamed.slice().sort((a, b) => (a.namedOn < b.namedOn ? -1 : 1))[0] : null;
const activeSponsorFor = (blockId, kind) => sponsorNamed.find(e => e.blockId === blockId && e.kind === kind && e.status === "active") || null;
const byActTitle = (a, b) => a.act < b.act ? -1 : a.act > b.act ? 1 : (a.title < b.title ? -1 : a.title > b.title ? 1 : 0);
const writeChallenges = blocks.filter(b => b.status !== "done").map(b => {
  const cl = claimByBlock.get(b.id);
  const claimed = b.status === "claimed" || b.status === "in-review" || !!cl;
  return {
    blockId: b.id, title: b.title, act: b.act,
    status: claimed ? "claimed" : "unclaimed",
    holder: chHolderLogin(b.holder) ? "@" + chHolderLogin(b.holder) : cl ? "@" + cl.author : null,
    rules: b.rules ?? 0, percentComplete: 0,
    agentUrl: chAgentUrl(b.id), blockUrl: chBlockUrl(b.id),
  };
}).filter(w => !activeSponsorFor(w.blockId, "write")).sort((a, b) => (a.status === "unclaimed" ? 0 : 1) - (b.status === "unclaimed" ? 0 : 1) || byActTitle(a, b));
const LIFT_FIRST = ["pilot-ita", "pilot-cc", "ita-cwb"];
const liftChallenges = blocks.filter(b => b.status === "done" && (blockStages[b.id] || "prose-encoded") === "prose-encoded" && !activeSponsorFor(b.id, "lift")).map(b => ({
  blockId: b.id, title: b.title, act: b.act, status: "ready", rules: b.rules ?? 0,
  liftingStage: blockStages[b.id] || "prose-encoded", rulesWritten: true, percentComplete: 0,
  agentUrl: chAgentUrl(b.id), blockUrl: chBlockUrl(b.id),
})).sort((a, b) => {
  const ia = LIFT_FIRST.indexOf(a.blockId), ib = LIFT_FIRST.indexOf(b.blockId);
  if (ia !== -1 || ib !== -1) return (ia === -1 ? 99 : ia) - (ib === -1 ? 99 : ib);
  return byActTitle(a, b);
}).map((e, i) => ({ ...e, order: i + 1 }));
const completedChallenges = [
  ...blocks.filter(b => b.status === "done").map(b => {
    const sp = sponsorNamed.find(e => e.blockId === b.id && e.kind === "write");
    return { blockId: b.id, title: b.title, act: b.act, kind: "write", finishedOn: b.landedOn || null, sponsor: sp ? sp.sponsor : null, percentComplete: 100, blockUrl: chBlockUrl(b.id) };
  }),
  ...blocks.filter(b => (blockStages[b.id] || "prose-encoded") !== "prose-encoded").map(b => {
    const sp = sponsorNamed.find(e => e.blockId === b.id && e.kind === "lift");
    return { blockId: b.id, title: b.title, act: b.act, kind: "lift", finishedOn: null, sponsor: sp ? sp.sponsor : null, percentComplete: 100, blockUrl: chBlockUrl(b.id) };
  }),
].sort((a, b) => (b.finishedOn || "") < (a.finishedOn || "") ? -1 : (b.finishedOn || "") > (a.finishedOn || "") ? 1 : byActTitle(a, b));
const challenges = {
  schemaVersion: 1,
  sponsorNamed,
  current: currentChallenge,
  write: writeChallenges,
  lift: liftChallenges,
  completed: completedChallenges,
  counts: {
    writeAvailable: writeChallenges.length,
    writeUnclaimed: writeChallenges.filter(w => w.status === "unclaimed").length,
    liftReady: liftChallenges.length,
    sponsorNamed: sponsorNamed.length,
    completed: completedChallenges.length,
  },
};
const data = { note: "Generated by tools/make-site-data.mjs in richardsondx/lean-canadian-law, published to the site-data branch. The site reads this file at page load and falls back to its baked in values if the read fails.", generatedAt: new Date().toISOString(), counts, blocksSummary, blocks, judgementQueue, challenge, activity, submissions, waitingContributors, jurisdictions, agentsLive, finishedEvents, learned, contributors, findings, federalPicture, challenges, claimHistory, judgingHistory };
const outPath = process.argv[2] || join(root, "site-data.json");
writeFileSync(outPath, JSON.stringify(data, null, 2) + "\n");
console.log(`Wrote ${outPath}: ${open.length} open PRs, ${claims.length} claims, blocks ${blocksSummary.done}/${blocksSummary.total} done, ${activity.total} commits`);
