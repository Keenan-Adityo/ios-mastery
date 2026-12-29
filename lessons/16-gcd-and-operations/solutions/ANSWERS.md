# Answers

1. `sync`/`async`: whether the caller waits. Serial/concurrent: whether the queue runs one block or several at a time.
2. Deadlock. The main thread waits for a block that can only run on the main thread.
3. Two threads access the same memory without coordination, and at least one writes.
4. Dependencies between jobs, cancelling, and limiting how many run at once.
