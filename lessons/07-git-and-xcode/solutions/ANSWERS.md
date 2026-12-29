# Answers

**Quick check**

1. Merge joins two histories with a merge commit. Rebase replays your commits on top of another branch, giving new commit ids. Don't rebase commits that others already use.
2. `git revert`. It adds a new commit that undoes the old one, so nobody's history changes.
3. Target: what gets built. Configuration: with which settings. Scheme: which targets and configuration are used for each action.
4. A breakpoint with a Log Message or Debugger Command action and "Automatically continue" on.

**Git exercise 2**

```sh
git reflog                  # find the id before the reset
git reset --hard <sha>      # or: git switch -c rescued <sha>
```

**Git exercise 3**

```sh
git bisect start
git bisect bad              # the current commit is broken
git bisect good <sha>       # this old one worked
# test, then answer good or bad until Git names the commit
git bisect reset
```
