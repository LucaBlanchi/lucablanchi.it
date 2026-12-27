import { papers } from "./papers";

// List each topic in reading order, starting with the introductory paper.
// The index displays it bottom-up so revisions never move an article.
const topics: Record<string, string[]> = {
  "Random polynomials and Galois theory": [
    "irreducibility-random-littlewood-polynomials",
    "biased-random-binary-polynomials",
    "irreducibility-independent-integer-coefficients",
    "galois-groups-simultaneous-perturbations",
    "number-fields-random-polynomials",
    "simple-ramification-random-polynomials",
    "galois-groups-projective-root-symmetries",
  ],
  "Integer matrices": [
    "prescribed-characteristic-polynomial",
    "reducible-integer-matrices",
  ],
  "Quantum queries and proof complexity": [
    "quantum-query-bounds",
    "quantum-adaptivity-parallelism",
    "quantum-parity-composition",
    "weakly-unbounded-quantum-queries",
    "radical-rule-polynomial-calculus",
    "amplifying-products-block-encoded-unitaries",
    "amortized-quantum-query-complexity",
    "quantum-direct-product-xor-exponents",
  ],
  "Realization of Mathematical Invariants": [
    "mnev-universal-partition-theorem",
    "lamplighter-kernel-dimensions",
    "p-adic-betti-numbers",
    "non-normal-towers-p-adic-approximation",
    "l2-torsion-polytopes",
    "simplicial-volume-fixed-fundamental-group",
    "stable-commutator-length-simplicial-volume",
    "integral-homology-simplicial-seminorms",
    "cheeger-constants-random-walk-speeds",
    "planar-block-gluing-entropies",
    "sofic-measure-entropy",
    "isomorphism-factor-relations-sofic-entropy-profiles",
    "spectral-multiplicities-ergodic-transformations",
    "weak-isomorphism-spectral-multiplicities",
    "ehrhart-periods-mcmullen-indices",
  ],
  "Knot theory": ["alexander-quandle-colorings"],
  "Simplicial volume": [
    "simplicial-volumes-projective-lens-spaces",
    "cap-products-simplicial-volume",
    "torsion-arithmetic-simplicial-volume",
    "product-inequalities-simplicial-volume",
    "weightless-integral-simplicial-volume",
    "cohomology-rings-bounded-fundamental-cycles",
    "stable-simplicial-volume-three-manifolds",
  ],
  "Topological groups": ["hilbert-fifth-problem"],
  "Group growth and stability": [
    "subgroup-growth-virtually-free-groups",
    "lef-growth-wreath-products",
    "baumslag-solitar-stability",
  ],
  "Algebraic reconstruction": [
    "homomorphism-counting-pushouts",
    "finite-homomorphism-tests-subgroup-profiles",
    "joint-word-distributions",
    "strong-siblings-finite-p-groups",
    "universal-classification-complexity-in-profinite-and-homological-fibres",
  ],
  "Number theory and combinatorics": [
    "derived-sets-addition-chain-defects",
    "unbounded-stabilization-gains",
    "squaring-and-subtraction",
    "largest-classes-tropical-matrix-identities",
    "mahler-measures-monomial-specialization",
    "ordered-factorizations",
    "critical-moments-ordered-factorizations",
    "green-tao-relative-removal",
  ],
  "Numerical analysis": [
    "optimal-gaussian-kernel-quadrature",
    "kronecker-spectral-edges",
    "manova-random-subframes",
    "log-determinant-random-subframes",
  ],
  "Complex analysis": ["uniformization-theorem"],
  "Differential geometry": ["nash-isometric-embedding-theorem"],
  "Spectral theory": [
    "dirichlet-eigenvalues",
    "transverse-dirichlet-bounds",
    "eccentric-annuli",
    "narrow-passages",
  ],
  "Information theory": ["countable-catalysts"],
};

const remaining = new Map(papers.map(paper => [paper.slug, paper]));

export const paperTopics = Object.entries(topics).map(([title, slugs]) => {
  const articles: typeof papers = [];
  for (const slug of slugs) {
    const paper = remaining.get(slug);
    if (!paper) throw new Error("Unknown or duplicate paper in " + title + ": " + slug);
    articles.push(paper);
    remaining.delete(slug);
  }
  return { title, articles: articles.reverse() };
});

// Keep new papers visible before they are assigned a topic.
if (remaining.size) paperTopics.push({ title: "Other topics", articles: [...remaining.values()] });
