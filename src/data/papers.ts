import { createHash } from "node:crypto";
import { existsSync, readFileSync } from "node:fs";
import { resolve } from "node:path";
import records from "./publications.json";

interface Publication {
  lean?: { project: string; commit: string; reviewedAbstractSha256?: string };
  hexagon?: string;
  palomar?: string;
}

const publications: Record<string, Publication> = records;

const warning = "The arguments may contain serious errors, the exposition may be confusing, and the language and conclusions may be grandiose or overly optimistic.";
export const aiNotice = `These articles are written partly or entirely by AI. In many cases, AI is the only reviewer. ${warning}`;
export const articleNotice = `This article was written partly or entirely by AI and may have been reviewed only by AI. ${warning}`;

interface PaperInfo {
  title: string;
  abstract: string;
  abstractHtml: string;
  html: string;
  sourceHash: string;
  builderHash: string;
  pdfHash: string;
  date: string;
  formalization: string | null;
  leanScope: string | null;
}

const sources = import.meta.glob<string>("../content/ai-math/*.tex", {
  eager: true,
  query: "?raw",
  import: "default",
});

// The builder writes JSON last. Track it so Vite reloads after the PDF is ready.
const outputs = import.meta.glob<PaperInfo>("../generated/ai-math/*.json", {
  eager: true,
  import: "default",
});

const hash = (value: string | Buffer) => createHash("sha256").update(value).digest("hex");
const builderHash = hash(readFileSync("scripts/papers.py"));

function loadPaper(path: string, source: string) {
  const slug = path.split("/").pop()!.slice(0, -4);
  if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(slug)) {
    throw new Error(`Use a lower-case, hyphen-separated filename for ${path}`);
  }
  const info = outputs[`../generated/ai-math/${slug}.json`];
  const pdf = readFileSync(resolve("src/generated/ai-math", slug + ".pdf"));
  if (!info || info.sourceHash !== hash(source) || info.builderHash !== builderHash || info.pdfHash !== hash(pdf)) {
    throw new Error(`Stale paper outputs for ${slug}. Run npm run paper:build`);
  }
  const leanHref = `/ai-math/checks/${slug}-lean.zip`;
  const archive = resolve("public", leanHref.slice(1));
  const hasLean = existsSync(archive);
  const { lean, hexagon, palomar } = publications[slug] ?? {};
  if (hasLean !== Boolean(lean)) throw new Error("Missing Lean release or archive for " + slug);
  if (lean) {
    const zip = readFileSync(archive);
    // git archive records its full source commit in the ZIP comment.
    const expected = hash(zip) + "  " + slug + "-lean.zip";
    if (zip.subarray(-40).toString() !== lean.commit ||
        readFileSync(archive + ".sha256", "utf8").trim() !== expected) {
      throw new Error("Stale Lean supplement for " + slug + ". Run npm run paper:lean");
    }
  }
  if ((hexagon && !hexagon.startsWith("https://hexagonmath.org/abs/")) ||
      (palomar && !palomar.startsWith("https://palomar-registry.org/"))) {
    throw new Error("Expected public publication URLs for " + slug);
  }
  if (hasLean !== Boolean(info.formalization) ||
      (hasLean && (!info.leanScope?.trim() || !["full", "partial", "selected"].includes(info.formalization ?? "")))) {
    throw new Error(`Lean verification requires both a supplement and explicit coverage in ${path}`);
  }
  return {
    ...info,
    hexagon,
    palomar,
    leanSource: lean && `https://github.com/LucaBlanchi/lean-formalizations/tree/${lean.commit}/${lean.project}`,
    leanHref: hasLean ? leanHref : null,
    slug,
    href: `/ai-math/${slug}.html`,
    pdfHref: `/ai-math/${slug}.pdf`,
    pdf,
  };
}

export const papers = Object.entries(sources)
  .map(([path, source]) => loadPaper(path, source))
  .sort((a, b) => b.date.localeCompare(a.date) || a.slug.localeCompare(b.slug));

for (const slug of Object.keys(publications)) {
  if (!papers.some(paper => paper.slug === slug)) throw new Error("Unknown publication " + slug);
}
