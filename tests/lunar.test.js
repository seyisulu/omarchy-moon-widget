const assert = require("node:assert/strict")
const fs = require("node:fs")
const vm = require("node:vm")
const lunar = {}
vm.runInNewContext(fs.readFileSync("local.moon/Lunar.js", "utf8"), lunar)
for (let i = 0; i < 8; ++i)
  assert.equal(lunar.phaseIndex(i * 45), i)
assert.equal(lunar.phaseIndex(359), 0)
assert.equal(lunar.plain('<img src="x">'), '‹img src="x"›')
const full = lunar.nextEvent(Date.UTC(2026, 11, 22), 180)
assert.ok(Math.abs(full - Date.UTC(2026, 11, 24, 1, 28)) < 3600000)
for (let month = 0; month < 120; ++month) {
  const ms = Date.UTC(2026, month, 1)
  for (const target of [0, 180]) {
    const next = lunar.nextEvent(ms, target)
    assert.ok(next > ms && next - ms < 30 * lunar.day)
    assert.ok(Math.abs(lunar.wrap(lunar.angle(+next) - target + 180) - 180) < 0.001)
  }
}
