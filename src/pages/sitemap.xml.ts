import { drafts } from "../data/drafts";
import { absoluteUrl, site } from "../data/site";

import { papers } from "../data/papers";

const entries = [
  ["/", "1.0"],
  ["/ai-math.html", "0.8"],
  ...papers.map((paper) => [paper.href, "0.75"]),
  ["/drafts.html", "0.8"],
  ["/life-simulation.html", "0.7"],
  ...drafts.map((draft) => [draft.href, "0.75"]),
];

export function GET() {
  const xml = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${entries
    .map(
      ([path, priority]) => `  <url>
    <loc>${escapeXml(absoluteUrl(path))}</loc>
    <lastmod>${site.updatedDate}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>${priority}</priority>
  </url>`
    )
    .join("\n")}\n</urlset>\n`;

  return new Response(xml, {
    headers: {
      "Content-Type": "application/xml; charset=utf-8",
    },
  });
}

function escapeXml(value: string) {
  return value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&apos;");
}
