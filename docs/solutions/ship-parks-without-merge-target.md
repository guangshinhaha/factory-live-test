# Factory ship parks the PR: "CLAUDE.md on main has no factory-merge-target line"

**Problem:** the factory's ship step ends with `PR #N is ready and waits for you to merge it.` and no merge, even when review and verify pass.
**Cause:** the ship step doesn't know where merges go. `CLAUDE.md` on `main` has no `factory-merge-target` line, so it stops for a person.
**Fix:** before a run reaches ship, add the `factory-merge-target` line to `CLAUDE.md` on `main`, using the format the factory docs give. Until then, expect every ready PR here to park and be merged by hand.
**Seen in:** #6, PR #8 (ship parked after verify returned PASS+NOTES).
