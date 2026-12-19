#!/usr/bin/env node
// Generates docs/judgement-queue.json from docs/rules-blocks.json.
// An item is a done block awaiting a cross-family judgement.
// Writer families are copied from the registry when recorded.
// Deterministic: same registry in, same queue out. Run from repo root:
//   node tools/make-judgement-queue.mjs
import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const registry = JSON.parse(readFileSync(join(root, "docs/rules-blocks.json"), "utf8"));
const blocks = Array.isArray(registry) ? registry : registry.blocks;

function writerFamilyOf(block) {
  return block.writerFamily || block.modelFamily || null;
}

function hasCrossFamilyVerification(block) {
  const fam = writerFamilyOf(block);
  return (block.verifications || []).some(
    (v) => {
      const isCrossFamily =
        v?.layer === "cross-family-judge" ||
        (fam && v?.modelFamily && v.modelFamily !== fam && v.crossFamily === true);
      return isCrossFamily && v?.clearsJudgementQueue !== false;
    }
  );
}

const items = blocks
  .filter((b) => b.status === "done" && !hasCrossFamilyVerification(b))
  .map((b) => ({
    id: b.id,
    kind: "block",
    title: b.title,
    act: b.act,
    writer: b.holder,
    writerFamily: writerFamilyOf(b),
    since: b.updated || null,
    briefUrl: `https://law.nshipyard.com/b/${b.id}/agent.txt`,
  }));

const out = {
  generatedFrom: "docs/rules-blocks.json",
  generator: "tools/make-judgement-queue.mjs",
  rule:
    "A block is on the queue while its status is done and no cross-family verification that clears the queue is recorded. An explicit clearsJudgementQueue: false leaves the block queued for adjudication. Writer and writerFamily are copied as recorded; null family means not recorded.",
  items,
};

writeFileSync(join(root, "docs/judgement-queue.json"), JSON.stringify(out, null, 2) + "\n");
console.log(`Wrote docs/judgement-queue.json with ${items.length} item(s): ${items.map((i) => i.id).join(", ")}`);
