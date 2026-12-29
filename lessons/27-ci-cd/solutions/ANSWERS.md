# Answers

**Quick check**

1. Integration: build and test each change. Delivery: automatically get a tested build to testers or the store.
2. A certificate with its private key, and a provisioning profile.
3. In the CI service's secret storage, available to the job as environment variables.
4. Everyone, including CI, uses the same signing files instead of making their own.

**Practice 1 and 3: `.github/workflows/lessons.yml`**

```yaml
name: Lessons
on:
  pull_request:
  push:
    branches: [main]

jobs:
  test:
    # Check GitHub's runner image list for a current macOS label and its Xcode versions.
    runs-on: macos-latest
    strategy:
      fail-fast: false
      matrix:
        lesson: [01-swift-basics, 05-error-handling]   # add lessons as you finish them
    steps:
      - uses: actions/checkout@v4
      - run: swift --version
      - run: swift test
        working-directory: lessons/${{ matrix.lesson }}
```

**Practice 4: `fastlane/Fastfile`**

```ruby
default_platform(:ios)

platform :ios do
  lane :test do
    run_tests(scheme: "MyApp")
  end
end
```
