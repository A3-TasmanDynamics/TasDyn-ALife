import { defineConfig } from "vite";
import vue from "@vitejs/plugin-vue";
import { viteSingleFile } from "vite-plugin-singlefile";
import { fileURLToPath } from "node:url";

// Each page is one HTML file with every script and style inlined: Arma
// loads it as data (ctrlWebBrowserAction "OpenDataAsURL" + loadFile), so a
// separate .js / .css file or a chunk would never be found.
//
// One page per build (vite-plugin-singlefile can't split): PAGE picks it,
// default "garage". The result lands in the mission: ui\web\<page>.html.
const page = process.env.PAGE ?? "garage";

export default defineConfig({
  plugins: [vue(), viteSingleFile()],
  build: {
    outDir: fileURLToPath(new URL("../ALife.Altis/ui/web", import.meta.url)),
    emptyOutDir: false, // other pages live there too
    target: "es2020",
    assetsInlineLimit: 100_000_000,
    cssCodeSplit: false,
    rollupOptions: {
      input: fileURLToPath(new URL(`./${page}.html`, import.meta.url)),
    },
  },
  server: { port: 5178, strictPort: true },
});
