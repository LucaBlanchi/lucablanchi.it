import { papers } from "./papers";

// List subgroups in display order and papers in reading order within each list.
const topics: Record<string, string[] | Record<string, string[]>> = {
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
  "Realization and Classification of Invariants": {
    "Sofic entropy": [
      "sofic-measure-entropy",
      "isomorphism-factor-relations-sofic-entropy-profiles",
    ],
    "Spectral multiplicities": [
      "spectral-multiplicities-ergodic-transformations",
      "weak-isomorphism-spectral-multiplicities",
    ],
    "Spectral radii of Cayley graphs": [
      "spectral-radii-cayley-graphs-fixed-degree",
      "finite-residual-spectral-fibres-cayley-graphs",
    ],
    "Percolation on Cayley graphs": [
      "percolation-phase-diagrams-cayley-graphs",
      "cayley-graphs-identical-percolation-statistics",
    ],
    "Group homology and simplicial volume": [
      "simplicial-volume-fixed-fundamental-group",
      "stable-commutator-length-simplicial-volume",
      "integral-homology-simplicial-seminorms",
      "universal-classification-complexity-in-profinite-and-homological-fibres",
    ],
    "Betti numbers and torsion": [
      "lamplighter-kernel-dimensions",
      "p-adic-betti-numbers",
      "non-normal-towers-p-adic-approximation",
      "l2-torsion-polytopes",
    ],
    "Other realization problems": [
      "mnev-universal-partition-theorem",
      "ehrhart-periods-mcmullen-indices",
      "planar-block-gluing-entropies",
      "cheeger-constants-random-walk-speeds",
      "realization-classification-fourier-spectra",
      "refinement-monoids-regular-rings",
    ],
  },
  "Knot theory": ["alexander-quandle-colorings"],
  "Simplicial volume": [
    "simplicial-volumes-projective-lens-spaces",
    "cap-products-simplicial-volume",
    "torsion-arithmetic-simplicial-volume",
    "product-inequalities-simplicial-volume",
    "simplicial-volume-products-of-surfaces",
    "weightless-integral-simplicial-volume",
    "cohomology-rings-bounded-fundamental-cycles",
    "stable-simplicial-volume-three-manifolds",
  ],
  "Topological groups": ["hilbert-fifth-problem"],
  "Group growth and stability": [
    "subgroup-growth-virtually-free-groups",
    "lef-growth-wreath-products",
    "baumslag-solitar-stability",
    "baumslag-solitar-permutation-stability-rate",
  ],
  "Algebraic reconstruction": [
    "homomorphism-counting-pushouts",
    "finite-homomorphism-tests-subgroup-profiles",
    "joint-word-distributions",
    "strong-siblings-finite-p-groups",
  ],
  "Addition chains and arithmetic complexity": {
    "Addition chains": [
      "derived-sets-addition-chain-defects",
      "unbounded-stabilization-gains",
      "addition-chain-lengths-concentration",
    ],
    "Addition–multiplication chains": [
      "squaring-and-subtraction",
      "comparing-polynomial-values",
      "rigidity-rounded-definable-functions",
      "entropy-profiles-addition-multiplication-chains",
    ],
    "Integer complexity": [
      "stabilization-integer-complexity",
      "counting-integers-bounded-defect",
    ],
  },
  "Number theory and combinatorics": [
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

export const paperTopics = Object.entries(topics).map(([title, lists]) => {
  const groups = Object.entries(Array.isArray(lists) ? { "": lists } : lists)
    .map(([heading, slugs]) => {
      const articles = slugs.map(slug => {
        const paper = remaining.get(slug);
        if (!paper) throw new Error("Unknown or duplicate paper in " + title + ": " + slug);
        remaining.delete(slug);
        return paper;
      });
      return { heading, articles };
    });
  return { title, groups };
});

// Keep new papers visible before they are assigned a topic.
if (remaining.size) paperTopics.push({
  title: "Other topics",
  groups: [{ heading: "", articles: [...remaining.values()] }],
});
