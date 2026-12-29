# 25 · Debugging and profiling

**Roadmap:** Debugging, Debugging Techniques, Xcode Debugger, Profiling Instruments

**Goal:** find the cause with evidence instead of guessing.

## Quick check

1. What is the difference between `p`, `po` and `v`?
2. Which Instruments template do you open for: a frozen screen, growing memory, dropped frames?
3. Why profile a Release build on a real device?
4. What does `EXC_BAD_ACCESS` usually mean?

## Refresher

**A method that works**

1. Reproduce it reliably. Make the case as small as you can.
2. Say what you expected and what you got.
3. Form one guess and find the cheapest way to prove it wrong.
4. Fix the cause, not the symptom. Add a test that would have caught it.

**LLDB**

| Command | Use |
|---|---|
| `v name` | show a variable, fast, runs no code |
| `p expression` | evaluate and print |
| `po object` | print its debug description |
| `expr count = 3` | change a value while paused |
| `bt` | how did I get here? |
| `watchpoint set variable name` | stop when a value changes |

**Tools in the scheme** (Diagnostics tab): *Address Sanitizer* for memory errors, *Thread Sanitizer* for data races, *Main Thread Checker* for UI off the main thread. Address and Thread Sanitizer can't run together.

**Logging.** `Logger(subsystem:category:)` beats `print`: it has levels, can be filtered in Console, and hides interpolated strings as private by default.

**Instruments** (⌘I)

| Symptom | Template |
|---|---|
| slow or frozen | Time Profiler, and look at Hangs |
| memory grows | Allocations, Leaks |
| scrolling stutters | Animation Hitches |
| slow SwiftUI updates | SwiftUI |

In Time Profiler, turn on *Hide System Libraries* and *Invert Call Tree* to see your own expensive functions first.

**After release:** crash reports and hang data appear in Xcode's Organizer. Keep the dSYM files, because they turn addresses back into function names.

## Common mistakes

- Changing three things at once. If it works now, you don't know why.
- Optimising before measuring.
- Ignoring the first runtime warning and reading only the last.

## Practice

`Practice/Buggy.swift` contains three bugs, and `swift test` shows the symptoms. For each one:

1. Open the folder in Xcode and set a breakpoint in the failing test. Step until a value differs from what you expect. Don't fix it by reading alone.
2. Write one sentence: "It fails because …".
3. Fix it and run the tests again.

Then practise with Instruments: in any app, add a button that sorts a million random numbers on the main thread. Profile it with Time Profiler, find the function, move the work off the main actor, and compare.

**Stretch:** find bug 3 again, now with only `watchpoint` and `bt`.
