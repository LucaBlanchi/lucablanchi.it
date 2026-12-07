import { papers } from "../../data/papers";
import type { GetStaticPaths, InferGetStaticPropsType } from "astro";

export const getStaticPaths = (() =>
  papers.map((paper) => ({ params: { slug: paper.slug }, props: { paper } }))
) satisfies GetStaticPaths;

export function GET({ props }: { props: InferGetStaticPropsType<typeof getStaticPaths> }) {
  return new Response(new Uint8Array(props.paper.pdf), {
    headers: { "Content-Type": "application/pdf" },
  });
}
