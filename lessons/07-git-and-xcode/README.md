# 07 · Git and Xcode

**Roadmap:** Version Control (Git, GitHub); Xcode: Installing, Preferences, New Project, Interface Overview, Toolbar, Navigators, Editors, Project Files, Groups, Breakpoints, Debug Navigator, Stepping

**Goal:** move around Xcode without the mouse and use Git without fear.

## Quick check

1. What is the difference between `git merge` and `git rebase`?
2. How do you undo a commit you have already pushed to a shared branch?
3. What is the difference between a target, a scheme and a build configuration?
4. How do you print a variable at a line without adding `print` and rebuilding?

## Refresher: Git

```sh
git switch -c feature/login     # new branch
git add -p                      # choose changes piece by piece
git commit -m "Add login form"
git push -u origin feature/login
```

| I want to | Command |
|---|---|
| unstage a file | `git restore --staged file` |
| fix the last, unpushed commit | `git commit --amend` |
| undo a pushed commit | `git revert <sha>` |
| find a commit I lost | `git reflog` |
| find the commit that broke something | `git bisect start` |

`git restore file` and `git reset --hard` throw away uncommitted work for good. `reflog` can't bring that back.

On **GitHub**, work goes through pull requests: branch, push, review, automated checks, merge. Small pull requests get better reviews.

**`project.pbxproj`** is where iOS merge conflicts happen. Folders in Xcode 16+ projects are synchronized with disk by default, so adding a file no longer edits that file.

## Refresher: Xcode

| Area | Key |
|---|---|
| Navigators (left): files, search, issues, debug, breakpoints | ⌘0 to toggle, ⌘1–⌘9 to choose |
| Inspectors (right) | ⌥⌘0 |
| Debug area (bottom) | ⇧⌘Y |
| Open Quickly | ⇧⌘O |
| Build / Run / Test | ⌘B / ⌘R / ⌘U |
| Jump to definition | ⌃⌘J |
| Clean build folder | ⇧⌘K |

**Project words.** A *target* builds one product. A *build configuration* (Debug, Release) is a set of build settings. A *scheme* says which targets to build, with which configuration, for run, test and archive.

**Breakpoints.** Click the gutter or press ⌘\\. Then step over (F6), step into (F7), step out (F8), continue (⌃⌘Y). Double-click a breakpoint to add a condition (`index == 42`) or an action. Two worth keeping on: **Swift Error Breakpoint** and **Exception Breakpoint**, from the + in the Breakpoint navigator.

In the console: `p value`, `po object`, `v name` (fast, reads memory without running code), `bt` for the call stack.

## Common mistakes

- Committing `xcuserdata` or `DerivedData`.
- Storing API keys in the repo. Deleting them later doesn't remove them from history.
- Fixing every odd build error by deleting DerivedData, without reading the first error.

## Practice

**Git** (in a throwaway folder)
1. Make a repo with three commits. Create a conflict between two branches and resolve it.
2. Commit something, remove it with `git reset --hard HEAD~1`, then recover it using `reflog`.
3. Make eight commits where one breaks a file. Find it with `git bisect`.

**Xcode** (in the app from lesson 06)
1. Open a file, jump to a definition and come back, using only the keyboard.
2. In a loop from 0 to 99, stop only at 42 using a condition.
3. Add a breakpoint action that logs `value is @index@` and continues automatically.
4. While paused, change a variable with `expr index = 90`, then continue.

**Stretch:** duplicate the Debug configuration as "Staging" and give it a different bundle identifier, so both apps install side by side.
