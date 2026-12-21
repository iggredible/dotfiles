# Bug

Something is wrong and must be corrected.

1. Reproduce it first, on the real app, the way `verify.md` describes. Save the failing output as the `before` evidence.
2. If it does not reproduce, tighten the conditions or add logging. Do not guess. After three failed attempts, stop and report what you tried.
3. Find the cause. List the candidate causes and rule each out with a run. Check the git history for when the behavior changed.
4. If a cheap test can capture the bug, write it, confirm it fails, and commit it before the fix.
5. Make the smallest fix at the cause. Ship nothing that only "might help". Revert any change that a disproved hypothesis motivated.
6. Done means the original reproduction now passes with the same steps. Save that as the `after` evidence.
