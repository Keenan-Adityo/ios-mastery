# Answers

1. `#expect` records a failure and continues. `#require` throws and ends the test, which is right when the rest makes no sense without that value.
2. For UI tests with XCUITest, for performance tests, and in projects that already have XCTest suites.
3. No. It means every line ran, not that anything checked the results. That is why the practice changes the code on purpose. The technique is called mutation testing.
4. It makes tests slow, and still flaky on a busy machine. Wait for the event itself, or pass in a clock.
