import { papers } from "../../data/papers";
import type { GetStaticPaths, InferGetStaticPropsType } from "astro";

const aliases: Record<string, string> = {
  "simple-ramification-random-polynomials": "galois-groups-random-binary-polynomials",
  "cohomology-rings-bounded-fundamental-cycles": "degree-one-domination-integral-simplicial-volume",
  "stable-simplicial-volume-three-manifolds": "weightless-simplicial-volume-towers",
};

export const getStaticPaths = (() =>
  papers.flatMap((paper) => {
    const alias = aliases[paper.slug];
    const slugs = alias ? [paper.slug, alias] : [paper.slug];
    return slugs.map((slug) => ({ params: { slug }, props: { paper } }));
  })
) satisfies GetStaticPaths;

export function GET({ props }: { props: InferGetStaticPropsType<typeof getStaticPaths> }) {
  return new Response(new Uint8Array(props.paper.pdf), {
    headers: { "Content-Type": "application/pdf" },
  });
}
