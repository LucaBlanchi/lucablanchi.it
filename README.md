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

## Changing the design

`src/layouts/` defines the site shell and bilingual article layout. The pages
and components in `src/pages/` and `src/components/` provide navigation, cards,
language tabs and the chess demo. Site styling lives in `public/assets/site.css`.

Life simulation has its own page, stylesheet and browser modules under
`public/life-simulation/`. Its nested `dist/` contains versioned runtime modules.
