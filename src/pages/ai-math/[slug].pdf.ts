import { papers } from "../../data/papers";
import type { GetStaticPaths, InferGetStaticPropsType } from "astro";

export const getStaticPaths = (() =>
  papers.flatMap((paper) => {
    const slugs = paper.slug === "simple-ramification-random-polynomials"
      ? [paper.slug, "galois-groups-random-binary-polynomials"]
      : [paper.slug];
    return slugs.map((slug) => ({ params: { slug }, props: { paper } }));
  })
) satisfies GetStaticPaths;

export function GET({ props }: { props: InferGetStaticPropsType<typeof getStaticPaths> }) {
  return new Response(new Uint8Array(props.paper.pdf), {
    headers: { "Content-Type": "application/pdf" },
  });
}
