# Answers

1. `weak` only works on class instances. Without `AnyObject`, a struct could conform.
2. The closure may run after the function has returned, so it can be stored and can keep its captures alive.
3. When there are several related events, or when the sender needs answers back.
4. Exactly once. Never resuming leaves the task waiting forever. Resuming twice crashes.
