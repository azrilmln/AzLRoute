const test = require("node:test");
const assert = require("node:assert/strict");
const { verifyRuntime } = require("../../scripts/release/channel.cjs");
const pins = require("../../scripts/release/windows-runtime.json");

test("a clean Windows install requires every pinned runtime part", () => {
  const assets = Object.entries(pins).map(([name, sha]) => ({
    name,
    digest: "sha256:" + sha,
    state: "uploaded",
  }));
  for (const pack of ["core", "browser", "tunnel", "compiler", "inference", "editor"]) {
    assert.ok(pins[pack + ".tar.xz.001"]);
  }
  const release = { tag_name: "runtime-3.8.56-x64", draft: false, assets };
  assert.doesNotThrow(() => verifyRuntime(release));
  for (const invalid of [
    null,
    { ...release, draft: true },
    { ...release, assets: assets.slice(1) },
    { ...release, assets: [...assets.slice(1), { ...assets[0], digest: "sha256:incorrect" }] },
  ]) {
    assert.throws(() => verifyRuntime(invalid), /runtime/i);
  }
});
