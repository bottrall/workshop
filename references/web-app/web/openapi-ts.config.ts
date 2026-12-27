import { defineConfig } from "@hey-api/openapi-ts";

export default defineConfig({
  input: "../api/tmp/openapi.json",
  output: { path: process.env.CLIENT_DIR ?? "src/api", entryFile: false },
  plugins: [
    "@hey-api/client-fetch",
    "@hey-api/typescript",
    "valibot",
    "@tanstack/react-query",
    { name: "@hey-api/sdk", validator: { response: "valibot" } },
    "msw",
  ],
});
