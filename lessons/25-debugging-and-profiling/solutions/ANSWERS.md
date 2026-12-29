# Answers

**Quick check**

1. `v` reads memory without running code. `p` evaluates an expression. `po` prints the object's own description.
2. Time Profiler (with Hangs), Allocations or Leaks, Animation Hitches.
3. Debug builds are not optimised, and the simulator uses your Mac's CPU. Both give misleading numbers.
4. Access to memory that is no longer valid, often a freed object through `unowned(unsafe)`, an unsafe pointer or Objective-C code. Run with Address Sanitizer.

**The bugs**

1. The loop stops when a *full* page no longer fits, so a shorter last page is lost.
2. The loop ends when one element is left, and never checks it.
3. `PlayerSettings` is a class, so all players share one object. The clue was `nonisolated(unsafe)`: the compiler had warned about shared mutable state, and someone silenced it. Making it a struct is another good fix.
