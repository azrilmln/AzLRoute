const fs = require("node:fs");
const crypto = require("node:crypto");
const { execFileSync } = require("node:child_process");
const repo = "azrilmln/AzLRoute";
const launcher = "1.3.5";
const baseline = "3.8.56";
const stable = /^(0|[1-9]\d{0,7})\.(0|[1-9]\d{0,7})\.(0|[1-9]\d{0,7})$/;
const files = ["azlway.exe", "azlway.cjs", "azlroute-update.json", "install.sh", "install.cmd"];
function compare(a, b) {
  if (!stable.test(a) || !stable.test(b)) throw Error("Unstable version");
  const v = b.split(".").map(Number);
  for (const [i, p] of a.split(".").entries()) if (+p !== v[i]) return +p - v[i];
  return 0;
}
function gh(...args) {
  return execFileSync("gh", args, {
    encoding: "utf8",
    stdio: ["ignore", "pipe", "inherit"],
  }).trim();
}
function digest(file) {
  return crypto.createHash("sha256").update(fs.readFileSync(file)).digest("hex");
}
function verify(folder) {
  const hashes = require("./launcher.json");
  for (const file of files) {
    if (digest(folder + "/" + file) !== hashes[file])
      throw Error("Unexpected release file " + file);
  }
}
async function latest() {
  const res = await fetch("https://registry.npmjs.org/omniroute/latest", {
    redirect: "error",
    signal: AbortSignal.timeout(30000),
  });
  if (!res.ok) throw Error("No registry metadata");
  const pkg = await res.json();
  if (pkg.name !== "omniroute" || !stable.test(pkg.version) || compare(pkg.version, baseline) < 0)
    throw Error("Unexpected upstream release");
  return pkg.version;
}
function verifyRuntime(release) {
  if (
    release?.tag_name !== "runtime-3.8.56-x64" ||
    release.draft !== false ||
    !Array.isArray(release.assets)
  )
    throw Error("Windows runtime release is not published");
  const pins = require("./windows-runtime.json");
  const assets = new Map(release.assets.map((asset) => [asset.name, asset]));
  for (const [name, sha] of Object.entries(pins)) {
    const asset = assets.get(name);
    if (asset?.state !== "uploaded" || asset.digest !== "sha256:" + sha)
      throw Error("Windows runtime missing or corrupt: " + name);
  }
}
function current() {
  const release = JSON.parse(gh("api", "repos/" + repo + "/releases/latest"));
  if (
    !release.tag_name.startsWith("v" + launcher + "-engine.") &&
    release.tag_name !== "v" + launcher
  )
    throw Error("Launcher changed. Review the release policy.");
  const meta = JSON.parse(
    gh("release", "download", release.tag_name, "--repo", repo, "-p", "engine.json", "-O", "-")
  );
  if (meta.launcher !== launcher || !stable.test(meta.engine))
    throw Error("Invalid channel metadata");
  return meta.engine;
}
async function run(op) {
  if (op === "verify") return verify("dist");
  verifyRuntime(JSON.parse(gh("api", "repos/" + repo + "/releases/tags/runtime-3.8.56-x64")));
  const engine = await latest();
  const previous = current();
  if (op === "discover") {
    fs.appendFileSync(
      process.env.GITHUB_OUTPUT,
      "engine=" + engine + "\nupgrade=" + (compare(engine, previous) > 0) + "\n"
    );
    return;
  }
  if (op !== "publish" || engine !== process.env.CANDIDATE || compare(engine, previous) <= 0)
    throw Error("Candidate changed");
  if (gh("api", "repos/" + repo + "/commits/main", "--jq", ".sha") !== process.env.GITHUB_SHA)
    throw Error("Stale workflow");
  verify("dist");
  const tag = "v" + launcher + "-engine." + engine;
  const args = ["--repo", repo];
  fs.writeFileSync("dist/engine.json", JSON.stringify({ launcher, engine }) + "\n");
  const list = files.concat("engine.json");
  fs.writeFileSync(
    "dist/SHA256SUMS.txt",
    list.map((file) => digest("dist/" + file) + "  " + file + "\n").join("")
  );
  gh(
    "release",
    "create",
    tag,
    ...args,
    "--target",
    process.env.GITHUB_SHA,
    "--draft",
    "--title",
    "AzLRoute Full " + launcher + " · Engine " + engine,
    "--notes",
    "Stable engine verified on Windows, Linux and macOS. The signed launcher remains at " +
      launcher +
      ". Reopen the app to use the prepared update.",
    ...list.concat("SHA256SUMS.txt").map((f) => "dist/" + f)
  );
  gh("release", "edit", tag, ...args, "--draft=false", "--latest");
}
if (require.main === module)
  run(process.argv[2]).catch((err) => {
    console.error(err.message);
    process.exitCode = 1;
  });
module.exports = { compare, verify, verifyRuntime };
