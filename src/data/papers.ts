import { resolve } from "node:path";
import { NodeCompiler } from "@myriaddreamin/typst-ts-node-compiler";
import template from "../layouts/paper.typ?raw";

export const aiNotice = "These articles are written partly or entirely by AI. In many cases, AI is the only reviewer. The arguments may contain serious errors, the exposition may be confusing, and the language and conclusions may be grandiose or overly optimistic.";

interface PaperInfo {
  title: string;
  abstract: string;
  date: string;
}

const sources = import.meta.glob<string>("../content/ai-math/*.typ", {
  eager: true,
  query: "?raw",
  import: "default",
});

function compilePaper(path: string, source: string) {
  const slug = path.split("/").pop()!.slice(0, -4);
  if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(slug)) {
    throw new Error(`Use a lower-case, hyphen-separated filename for ${path}`);
  }
  const compiler = NodeCompiler.create({ workspace: resolve("src/content/ai-math") });
  const input = {
    mainFileContent: template + "\n" + source,
    inputs: { notice: aiNotice },
  };
  const result = compiler.compile(input);
  const doc = result.result;
  if (!doc) {
    result.printErrors();
    throw new Error(`Could not typeset ${path}`);
  }
  const entries = compiler.query(doc, { selector: "<paper-info>", field: "value" });
  const info: PaperInfo = entries[0];
  if (entries.length !== 1 || !info.title || !info.abstract || !/^\d{4}-\d{2}-\d{2}$/.test(info.date)) {
    throw new Error(`Expected one paper with title, abstract and ISO date in ${path}`);
  }
  const htmlResult = compiler.tryHtml({
    ...input,
    inputs: { ...input.inputs, format: "html" },
  });
  const htmlDocument = htmlResult.result;
  if (!htmlDocument) {
    htmlResult.printErrors();
    throw new Error(`Could not render HTML for ${path}`);
  }
  return {
    ...info,
    slug,
    href: `/ai-math/${slug}.html`,
    pdfHref: `/ai-math/${slug}.pdf`,
    html: htmlDocument.body(),
    pdf: compiler.pdf(doc),
  };
}

export const papers = Object.entries(sources)
  .map(([path, source]) => compilePaper(path, source))
  .sort((a, b) => b.date.localeCompare(a.date) || a.slug.localeCompare(b.slug));
