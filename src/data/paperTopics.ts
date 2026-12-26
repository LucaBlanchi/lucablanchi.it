import { papers } from "./papers";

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
    "amortized-quantum-query-complexity",
    "quantum-direct-product-xor-exponents",
    "amplifying-products-block-encoded-unitaries",
    "quantum-adaptivity-parallelism",
    "quantum-parity-composition",
    "weakly-unbounded-quantum-queries",
    "radical-rule-polynomial-calculus",
  ],
  "Realization of Mathematical Invariants": [
    "mnev-universal-partition-theorem",
    "lamplighter-kernel-dimensions",
    "ehrhart-periods-mcmullen-indices",
    "spectral-multiplicities-ergodic-transformations",
    "cheeger-constants-random-walk-speeds",
    "sofic-measure-entropy",
    "planar-block-gluing-entropies",
    "l2-torsion-polytopes",
    "non-normal-towers-p-adic-approximation",
    "p-adic-betti-numbers",
    "simplicial-volume-fixed-fundamental-group",
    "stable-commutator-length-simplicial-volume",
  ],
  "Knot theory": ["alexander-quandle-colorings"],
  "Simplicial volume": [
    "product-inequalities-simplicial-volume",
    "cap-products-simplicial-volume",
    "simplicial-volumes-projective-lens-spaces",
    "weightless-integral-simplicial-volume",
    "cohomology-rings-bounded-fundamental-cycles",
    "stable-simplicial-volume-three-manifolds",
    "torsion-arithmetic-simplicial-volume",
  ],
  "Topological groups": ["hilbert-fifth-problem"],
  "Group growth and stability": [
    "baumslag-solitar-stability",
    "lef-growth-wreath-products",
    "subgroup-growth-virtually-free-groups",
  ],
  "Algebraic reconstruction": [
    "finite-homomorphism-tests-subgroup-profiles",
    "homomorphism-counting-pushouts",
    "joint-word-distributions",
    "strong-siblings-finite-p-groups",
  ],
  "Number theory and combinatorics": [
    "mahler-measures-monomial-specialization",
    "ordered-factorizations",
    "critical-moments-ordered-factorizations",
    "green-tao-relative-removal",
    "derived-sets-addition-chain-defects",
    "unbounded-stabilization-gains",
    "squaring-and-subtraction",
    "largest-classes-tropical-matrix-identities",
  ],
  "Numerical analysis": ["kronecker-spectral-edges", "optimal-gaussian-kernel-quadrature"],
  "Complex analysis": ["uniformization-theorem"],
  "Differential geometry": ["nash-isometric-embedding-theorem"],
  "Spectral theory": ["narrow-passages", "eccentric-annuli", "transverse-dirichlet-bounds", "dirichlet-eigenvalues"],
  "Information theory": ["countable-catalysts"],
};

// Keep new papers visible before they are assigned a topic.
const groups = new Map<string, typeof papers>();
for (const title of Object.keys(topics)) groups.set(title, []);
groups.set("Other topics", []);

for (const paper of papers) {
  const title = Object.keys(topics).find(key => topics[key].includes(paper.slug));
  groups.get(title ?? "Other topics")!.push(paper);
}

// Read from general estimates to computations, finiteness and finite covers.
const volumeOrder = topics["Simplicial volume"];
groups.get("Simplicial volume")!.sort((a, b) => volumeOrder.indexOf(a.slug) - volumeOrder.indexOf(b.slug));

export const paperTopics = Array.from(groups, ([title, articles]) => ({ title, articles }))
  .filter(topic => topic.articles.length);
