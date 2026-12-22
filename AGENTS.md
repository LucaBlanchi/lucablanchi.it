# AI Math

Apply these rules to research articles. Bilingual drafts stay in Markdown.

- Edit the single standalone pdfLaTeX source under src/content/ai-math. Never edit generated JSON/PDF, old submission folders or pinned proof snapshots as live manuscripts. Use the existing slug for revisions.
- Write concise English. State the problem, hypotheses, quantitative result and key idea in the abstract. Explain the closest prior result and the exact advance early. Cite specific theorems where a proof depends on them. Keep proof details needed to check the claim. Omit revision history, internal review notes and generic aspirations.
- Use standard field terminology, AMS theorem environments, labels, references and citations for new work. Follow the examples in README. The HTML renderer supports the shared AMS numbering conventions. Test any new environment or notation in both formats. Keep macros out of the abstract and use the same metadata everywhere.
- Check authorship, MSC codes, tags, AI systems and human review status against the facts for this paper. No private information in source comments. Keep website controls and verification badges out of the PDF.
- For Lean, start directly in the sibling lean-formalizations repository under the paper slug following its AGENTS.md. Pin the verified revision and document the correspondence, omissions and proof differences. A changed statement requires a new coverage check. Do not copy a verification badge to a new paper.
- For released Lean projects pin the full source commit in src/data/publications.json and use npm run paper:lean. Reproduce the archive with --check. Publish only verified public record links. Preserve historical proof links as provenance.
- Run the commands in README. Inspect PDF and HTML, compare formulas, links, citations, statement numbers and downloadable files. Include regenerated outputs with the source. For a submission, extract and rebuild the ZIP separately, confirm the platform's current rules, and obtain paper-specific permission for external actions. Preparing files does not authorize submission.
- Never cite the personal website in manuscripts or ancillary files. Use permanent scholarly references and the README’s `\suppfile` convention for HTML-only download links. Check that related Hexagon identifiers belong to the intended works.
