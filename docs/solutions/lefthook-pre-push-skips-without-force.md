# `lefthook run pre-push` reports "test (skip)" and exits 0

**Problem:** running `lefthook run pre-push` by hand in a clean worktree prints `test (skip) no matching push files` and exits 0. It looks like a pass, but `sh test.sh` never ran.
**Cause:** the test command only runs when lefthook sees push files. A manual run in a clean tree has none, so it skips.
**Fix:** to run the pre-push checks by hand, use `lefthook run pre-push --force` and read the output for `test ❯` and `tests passed`. Or run `sh test.sh` directly. Don't count a bare `lefthook run pre-push` with exit 0 as evidence.
**Seen in:** #6, PR #8 (verify station ran the bare command, then `--force`).
