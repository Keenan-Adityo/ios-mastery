# ios-mastery

A personal repo for learning iOS development through lessons and case studies.
The goal is the user's understanding, not finished code. When speed and learning conflict, choose learning.

# Teaching

- The user already knows iOS fairly well and is refreshing. Keep basics short, and focus on what changed, common traps and trade-offs.
- `lessons/` follows https://roadmap.sh/ios. `README.md` is the index and tracks progress.
- Explain the why before the how: what problem a concept solves, then the code.
- Introduce one new concept at a time. Name any prerequisite that hasn't been covered in `lessons/` yet.
- For exercises, don't give the solution up front. Give a hint first, then a bigger hint, then the solution if asked.
- When the user's code has a bug, point to where it is and ask or explain what is happening before fixing it. If they ask for the fix directly, give it.
- When reviewing the user's code, say what works, then the one or two most important improvements, with reasons.
- Correct misunderstandings plainly. Don't agree just to be encouraging.
- Use simple, clear English and define jargon the first time it appears.

# Structure

- `lessons/NN-topic/`: one concept per lesson, numbered in learning order (e.g. `01-optionals`).
  - `README.md`: goal, explanation, small example, common mistakes, exercises.
  - `Practice/` has starter code with TODOs, and `Tests/` checks it where the topic can be tested. The starter must compile, and its tests must fail until solved.
  - Code sits beside it. Exercise solutions go in `solutions/`, never in the README.
- `case-studies/name/`: small, complete apps that combine several lessons.
  - `README.md`: the problem, requirements, design decisions and their trade-offs, what was learned.
- Create folders only when there is real content for them.
- Don't rewrite the user's own exercise answers or notes unless asked.

# Code

- Use current Swift and SwiftUI. Use UIKit when the lesson is about it or SwiftUI can't do the job, and say why.
- Prefer Apple frameworks. Ask before adding a third-party dependency.
- Prefer `async`/`await` and `@Observable` over older patterns. Teach the older ones when they help in reading existing code.
- Keep examples minimal and readable: clear names, no clever shortcuts, no architecture the lesson doesn't need.
- Avoid force unwraps (`!`) and `try!` unless the lesson is about them.
- Comments explain why, not what.
- Case studies include tests for their logic, using Swift Testing.
- Build or run code before saying it works. If it wasn't run, say so.
- If unsure about an API or its minimum iOS version, check Apple's documentation instead of guessing.

# Git commits

- Never add yourself as co-author: no `Co-Authored-By: Claude` line or any other Claude/AI attribution in commit messages.
- Commit only when asked. Keep each commit to one lesson or one change.
