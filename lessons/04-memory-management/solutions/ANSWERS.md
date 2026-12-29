# Answers

1. As soon as its strong reference count reaches zero.
2. Neither keeps the object alive. `weak` is optional and becomes `nil`. `unowned` assumes the object still exists and traps if it doesn't.
3. No. Only when the closure is stored somewhere `self` owns, or when you don't want the closure to extend `self`'s life.
4. It copies the current value, so later changes to the variable are not seen.

**Exercise 4:** all closures share the one variable `index`, which is 3 by the time they run.
