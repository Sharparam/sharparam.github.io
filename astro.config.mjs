import { defineConfig } from "astro/config";

import mdx from "@astrojs/mdx";
import sitemap from "@astrojs/sitemap";

import ctpLatte from "@catppuccin/vscode/themes/latte.json";
import ctpFrappe from "@catppuccin/vscode/themes/frappe.json";

const integrations = [mdx(), sitemap()];

// https://astro.build/config
export default defineConfig({
  site: "https://sharparam.com",
  integrations: integrations,
  // Astro 7 defaults to "jsx", which strips whitespace between text and inline
  // elements (e.g. "work at <a>GitHub</a>" -> "work atGitHub") in .astro prose.
  compressHTML: true,
  build: {
    inlineStylesheets: "never",
  },
  markdown: {
    syntaxHighlight: "shiki",
    shikiConfig: {
      themes: {
        light: ctpLatte,
        dark: ctpFrappe,
      },
    },
  },
});
