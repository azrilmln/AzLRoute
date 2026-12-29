const { test } = require("node:test");
const assert = require("node:assert/strict");
const { compare } = require("../../scripts/release/channel.cjs");
test("release gates reject unstable and unsafe versions", () => {
  for (const bad of ["../tag", "latest", "02.19.0", "3.10.0-beta", "3.0.0+extra"])
    assert.throws(() => compare(bad, "3.8.56"));
  assert.ok(compare("3.10.1", "3.9.9") > 0);
  assert.ok(compare("3.8.56", "3.8.57") < 0);
  assert.equal(compare("3.8.56", "3.8.56"), 0);
});
