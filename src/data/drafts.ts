type LocalizedText = Record<"en" | "it", string>;

interface DraftMetadata {
  title: LocalizedText;
  description: LocalizedText;
  dateTime: string;
  aiAssisted?: boolean;
}

export interface Draft extends DraftMetadata {
  slug: string;
  href: string;
}

const metadata = import.meta.glob<DraftMetadata>("../content/drafts/*/meta.json", {
  eager: true,
  import: "default",
});

export const drafts: Draft[] = Object.entries(metadata).map(([path, data]) => {
  const slug = path.split("/").at(-2)!;
  return { ...data, slug, href: `/drafts/${slug}.html` };
}).sort((a, b) => b.dateTime.localeCompare(a.dateTime));

export function formatDraftDate(dateTime: string, locale: keyof LocalizedText = "en") {
  return new Intl.DateTimeFormat(locale === "it" ? "it-IT" : "en-US", {
    day: "numeric",
    month: "long",
    year: "numeric"
  }).format(new Date(`${dateTime}T00:00:00`));
}
