import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const migrationsDir = path.join(root, "supabase", "migrations");
const srcDir = path.join(root, "src");
const failures = [];
const warnings = [];

function read(relativePath) {
  return fs.readFileSync(path.join(root, relativePath), "utf8");
}

function walk(directory) {
  return fs.readdirSync(directory, { withFileTypes: true }).flatMap((entry) => {
    const entryPath = path.join(directory, entry.name);
    return entry.isDirectory() ? walk(entryPath) : [entryPath];
  });
}

const migrationFiles = fs
  .readdirSync(migrationsDir)
  .filter((name) => name.endsWith(".sql"))
  .sort();
const migrationSql = migrationFiles.map((name) => read(path.join("supabase", "migrations", name))).join("\n");

const tables = [...migrationSql.matchAll(/create table public\.([a-z0-9_]+)/gi)].map((match) => match[1]);
for (const table of new Set(tables)) {
  const rlsPattern = new RegExp(`alter\\s+table\\s+public\\.${table}\\s+enable\\s+row\\s+level\\s+security`, "i");
  if (!rlsPattern.test(migrationSql)) failures.push(`${table}: RLS enable statement missing`);
}

const countrySeed = read("supabase/migrations/0003_countries_seed.sql");
const seededCountries = new Set(
  [...countrySeed.matchAll(/\('([A-Z]{2})',\s*'([A-Z]{3})',/g)].map((match) => match[1])
);
if (seededCountries.size < 195) {
  failures.push(`countries: expected at least 195 seeded countries, found ${seededCountries.size}`);
}

const priorityCodes = [
  "KP", "CN", "IN", "NP", "PK", "AF", "IR", "IQ", "SY", "YE",
  "SD", "SO", "NG", "MM", "LA", "VN", "ID", "BD", "TR", "MY",
  "PH", "TH", "KH", "LK", "TZ", "ET", "UG", "CD", "EG", "RU",
];
const priorityUpdates = migrationSql.match(/where code in \(([\s\S]*?)\)/gi)?.join(" ") ?? "";
const seededPriorityCodes = countrySeed
  .split("\n")
  .filter((line) => line.includes("true, 'published'"))
  .map((line) => line.match(/\(\s*'([A-Z]{2})',/)?.[1])
  .filter(Boolean);
const prioritySource = `${seededPriorityCodes.join(" ")}\n${priorityUpdates}`;
const missingPriorityCodes = priorityCodes.filter(
  (code) => !new RegExp(`\\b${code}\\b`).test(prioritySource)
);
if (missingPriorityCodes.length > 0) {
  failures.push(`priority countries: missing ${missingPriorityCodes.join(", ")}`);
}

for (const file of walk(srcDir)) {
  if (!/\.(ts|tsx|js|jsx)$/.test(file)) continue;
  const source = fs.readFileSync(file, "utf8");
  if (source.includes('"use client"') || source.includes("'use client'")) {
    if (/SUPABASE_SERVICE_ROLE_KEY|createAdminClient|createBuildClient/.test(source)) {
      failures.push(`client boundary exposes admin Supabase code: ${path.relative(root, file)}`);
    }
  }
}

const serviceWorkerPath = path.join(root, "public", "sw.js");
if (!fs.existsSync(serviceWorkerPath)) {
  warnings.push("public/sw.js is not present in a clean checkout until the PWA asset is generated");
} else {
  const serviceWorker = fs.readFileSync(serviceWorkerPath, "utf8");
  if (!serviceWorker.includes("CACHEABLE_NAVIGATION_PATH")) {
    failures.push("service worker navigation cache must use an explicit route allowlist");
  }
  if (!serviceWorker.includes("CACHEABLE_ASSET_DESTINATIONS")) {
    failures.push("service worker asset cache must exclude data and RSC responses");
  }
  if (/request\.url\.includes\(["']\/dashboard/.test(serviceWorker)) {
    failures.push("service worker must not rely on a dashboard-only cache denylist");
  }
}

const nextConfig = read("next.config.ts");
for (const requiredHeader of [
  "X-Content-Type-Options",
  "X-Frame-Options",
  "Referrer-Policy",
  "no-cache, no-store, must-revalidate",
]) {
  if (!nextConfig.includes(requiredHeader)) {
    failures.push(`next.config.ts: required security header missing: ${requiredHeader}`);
  }
}
if (!fs.existsSync(path.join(root, ".github", "workflows", "quality.yml"))) failures.push("CI workflow missing");

console.log(`Phase 5 audit: ${migrationFiles.length} migrations, ${seededCountries.size} country seeds`);
if (warnings.length) warnings.forEach((warning) => console.warn(`WARN: ${warning}`));
if (failures.length) {
  failures.forEach((failure) => console.error(`FAIL: ${failure}`));
  process.exitCode = 1;
} else {
  console.log("Phase 5 static checks passed");
}
