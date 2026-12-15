import { readdirSync, rmSync } from "node:fs";
import { join } from "node:path";
import { fileURLToPath } from "node:url";
import { unified } from "@astrojs/markdown-remark";
import { defineConfig } from "astro/config";

export default defineConfig({
  integrations: [{
    name: "exclude-python-cache",
    hooks: {
      "astro:build:done": ({ dir }) => {
        // Astro copies ignored files from public/ too. Only clean the build output.
        const checks = fileURLToPath(new URL("ai-math/checks/", dir));
        for (const entry of readdirSync(checks, { recursive: true, withFileTypes: true })) {
          if (entry.isDirectory() && entry.name === "__pycache__") {
            rmSync(join(entry.parentPath, entry.name), { recursive: true, force: true });
          }
        }
      },
    },
  }],
  markdown: { processor: unified({ smartypants: false }) },
  trailingSlash: "ignore",
  build: {
    format: "file"
  }
});
