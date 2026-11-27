import { spawnSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import dotenv from "dotenv";
import { runCarton } from "./run-carton.mjs";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const rootDir = path.resolve(__dirname, "..");

const envPath = path.join(rootDir, ".env");
const exampleEnvPath = path.join(rootDir, ".env.example");
if (fs.existsSync(envPath)) {
  dotenv.config({ path: envPath, quiet: true });
} else if (fs.existsSync(exampleEnvPath)) {
  dotenv.config({ path: exampleEnvPath, quiet: true });
}

const port = Number(process.env.PORT || 5000);

const runSync = (command, args) => {
  const result = spawnSync(command, args, {
    cwd: rootDir,
    stdio: "inherit",
    shell: process.platform === "win32",
  });
  if (result.status !== 0) {
    process.exit(result.status ?? 1);
  }
};

runSync("node", ["scripts/sync-env.mjs"]);
runSync("npx", [
  "@tailwindcss/cli",
  "-i",
  "Styles/global.css",
  "-o",
  "static/assets/tailwind.css",
  "--minify",
]);
fs.mkdirSync(path.join(rootDir, "Sources", "App", "Resources", "assets"), { recursive: true });
fs.copyFileSync(
  path.join(rootDir, "static", "assets", "tailwind.css"),
  path.join(rootDir, "Sources", "App", "Resources", "assets", "tailwind.css")
);
fs.copyFileSync(
  path.join(rootDir, "static", "favicon.svg"),
  path.join(rootDir, "Sources", "App", "Resources", "favicon.svg")
);

console.log(`🔍 Đang khởi chạy preview trên port ${port}...`);
runCarton({
  rootDir,
  port,
  args: ["dev", "--port", String(port), "--host", "0.0.0.0", "--custom-index-page", "static/index.html"],
});
