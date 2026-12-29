# lucablanchi.it

Static Astro site. Use Node.js 22.12.0 or newer (`nvm use` selects the project version).

    npm ci
    npm run dev

`npm run build` generates the site in `dist/`. Use `npm run preview` to serve that build.

## Writing a draft

Each folder in `src/content/drafts/` is one article. Its name sets the public URL
(`/drafts/<folder>.html`).

- `meta.json` contains the English and Italian titles and summaries, the publication
  date (`dateTime`, YYYY-MM-DD), and optionally `aiAssisted: true`.
- `en.md` and `it.md` contain the article in each language. Start headings at level two.
  Markdown also accepts semantic HTML for equations with subscripts, superscripts,
  and explicit line breaks.

Copy an existing folder to add a draft. The article page, chronological listing,
sitemap and full text index pick it up at build time.

## Writing an AI Math paper

Write one self-contained English pdfLaTeX file at
`src/content/ai-math/<slug>.tex`. The filename is the permanent URL slug.
Start from `irreducibility-random-littlewood-polynomials.tex` for a numbered
paper or `largest-classes-tropical-matrix-identities.tex` for a short note.
See AGENTS.md for editorial and verification checks.

Use `amsart`, a literal title, author, explicit manuscript date, MSC2020 codes,
keywords, a factual AI disclosure in `\thanks`, an abstract without custom
macros and an inline bibliography. The public comments at the top hold the
site date (ISO), subject and optional space-separated cross-list. Keep the
site date unchanged for editorial changes. Only include lean and scope fields
for papers with corresponding proof archives. Keep private notes outside TeX.

    npm run paper:build
    npm run paper:check
    npm run build
    npm run paper:hexagon -- quantum-query-bounds

Building papers requires Python 3.10+, Pandoc 3.14 and pdfLaTeX (TeX Live
with AMS, Latin Modern and hyperref). Use PATH or local .tools/pandoc and
.tools/TinyTeX/bin/<platform>/pdflatex. Run from a trusted checkout.
The builder skips unchanged papers. Pass slugs to select specific papers.
Use `python3 scripts/papers.py rebuild <slug>` after changing local tools.

Commit the TeX and both generated files in src/generated/ai-math together.
These files let Astro deploy with Node alone. Astro checks source, generator
and PDF hashes. Rebuild before restarting dev after paper edits. Delete both
outputs when removing a paper.

The local export in .review/hexagon/<slug>/ contains source.zip with main.tex,
the site PDF and editorial-metadata.json. Only the source ZIP is the upload
artifact. Check classifications, version, roles and disclosures separately.
There is no network submission or automatic attestation.

## Python supplements

Keep papers independent of the personal website. Cite other papers using
permanent records (Hexagon, DOI or arXiv). Build, check and export reject
personal site references in manuscripts and ancillary files.

Declare `\newcommand{\suppfile}[2]{#2}` once before `\begin{document}`.
Use e.g. `\suppfile{verify_lens.py}{\texttt{anc/verify\_lens.py}}`.
The PDF prints the label, and the HTML renderer adds the download link.
The first argument is a path relative to the checks directory. Keep files under
`public/ai-math/checks/`. The site offers a single script directly. For a
package, use a dedicated directory and link `<slug>-proof.zip` from the paper.
The build generates this ZIP from the linked files, the optional README.md
and, when requested, SHA256SUMS. Run `npm run paper:build` even after changes
to scripts alone. `npm run paper:check` checks links and package freshness.

The Hexagon source ZIP includes the linked Python files and JSON, CSV or TSV
data together under `anc/`. A .json.gz witness is unpacked as .json. The
standalone ZIP, README and checksums stay on the site. Include run instructions
in the paper and test the commands from a fresh extraction of each archive.

## Lean supplements and public records

Set `% lean: full` for the main results, `partial` for a substantive part
and `selected` for individual lemmas or auxiliary arguments. Only the first
two show badges. For all three, describe the exact statements, assumptions
and omissions in `% scope:`. All three include the download and GitHub link.

Use src/data/publications.json for published Hexagon and Palomar record URLs.
Omit pending records and never include private submission URLs. The optional
lean entry names a project and a full commit from LucaBlanchi/lean-formalizations.
Pin a reviewed commit with the corresponding paper snapshot. If the paper cites
a sibling manuscript through a relative link, include its project as companion.

    npm run paper:lean
    npm run paper:lean -- --check
    npm run build

The first command regenerates the ZIPs and SHA-256 files from Git objects.
The second compares them without writing. Append a slug to select one release
or use --repo PATH for an alternate checkout. Neither reads uncommitted proof
files. Astro checks the embedded Git commit and checksum without needing the
sibling repository. Commit the manifest, ZIP and checksum together. The
historical ZIPs remain available through earlier commits. To revise a paper
with a Lean badge, check statement coverage before updating its snapshot.
For a reviewed abstract-only edit, an existing release can retain its original
snapshot. Set `lean.reviewedAbstractSha256` to the SHA-256 of the current
bytes between the abstract delimiters, including whitespace. The archive
check still requires every byte outside the abstract to match. Remove the
field when refreshing the snapshot.

## Changing the design

`src/layouts/` defines the site shell and bilingual article layout. The pages
and components in `src/pages/` and `src/components/` provide navigation, cards,
language tabs and the chess demo. Site styling lives in `public/assets/site.css`.

Life simulation has its own page, stylesheet and browser modules under
`public/life-simulation/`. Its nested `dist/` contains versioned runtime modules.
