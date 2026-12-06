// Runs test-app's tests against the packed addon installed by pnpm, like a new
// Ember 7 app: no @glimmer/tracking of its own, so an import the addon
// declares as a dependency resolves to its own copy, not ember-source's. npm
// with --legacy-peer-deps hoists the app's copy instead, which hides that.
import { execFileSync } from "node:child_process"
import { cp, mkdtemp, readFile, rm, writeFile } from "node:fs/promises"
import { tmpdir } from "node:os"
import { basename, join, resolve } from "node:path"

const tarball = resolve("artifacts/ember-ui-sdk.tgz")
const app = await mkdtemp(join(tmpdir(), "ember-ui-sdk-pnpm-"))
const skipped = new Set(["node_modules", "dist", "tmp", "package-lock.json"])

try {
  await cp("test-app", app, {
    recursive: true,
    filter: (source) => !skipped.has(basename(source)),
  })
  const manifest = JSON.parse(await readFile(join(app, "package.json"), "utf8"))
  delete manifest.devDependencies["@glimmer/tracking"]
  manifest.devDependencies["ember-ui-sdk"] = `file:${tarball}`
  await writeFile(join(app, "package.json"), JSON.stringify(manifest, null, 2))

  const run = (...args) =>
    execFileSync("pnpm", args, { cwd: app, stdio: "inherit" })
  run("install", "--ignore-workspace", "--no-frozen-lockfile")
  run("test")
} finally {
  await rm(app, { recursive: true, force: true })
}
