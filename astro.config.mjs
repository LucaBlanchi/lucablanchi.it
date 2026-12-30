import { appendFileSync, readdirSync, rmSync, statSync } from "node:fs";
import { join } from "node:path";
import { fileURLToPath } from "node:url";
import { unified } from "@astrojs/markdown-remark";
import { defineConfig } from "astro/config";

export default defineConfig({
  integrations: [{
    name: "prepare-verification-files",
    hooks: {
      "astro:build:done": ({ dir }) => {
        // Astro copies ignored files from public/ too. Only clean the build output.
        const checks = fileURLToPath(new URL("ai-math/checks/", dir));
        // Pages caps individual assets at 25 MiB. Keep large archives in the
        // repository and serve the exact revision used by this deployment.
        const commit = process.env.CF_PAGES_COMMIT_SHA;
        if (commit && /^[a-f0-9]{40}$/.test(commit)) {
          for (const name of readdirSync(checks)) {
            const file = join(checks, name);
            if (!name.endsWith("-proof.zip") || statSync(file).size <= 25 * 1024 ** 2) continue;
            const path = "/ai-math/checks/" + name;
            const url = "https://raw.githubusercontent.com/LucaBlanchi/lucablanchi.it/" + commit + "/public" + path;
            appendFileSync(new URL("_redirects", dir), "\n" + path + " " + url + " 302\n");
            rmSync(file);
          }
        }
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
