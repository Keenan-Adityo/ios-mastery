# Answers

**Quick check**

1. A linter reports problems. A formatter rewrites layout without changing behaviour.
2. Local runs are quick feedback but can be skipped. CI applies to everyone.
3. Start with a few valuable rules. Record the existing violations with SwiftLint's baseline option, so only new ones fail. Then add rules one at a time.

**Practice 3 and stretch: `.swiftlint.yml`**

```yaml
opt_in_rules:
  - force_unwrapping
excluded:
  - .build
custom_rules:
  no_print:
    regex: '\bprint\('
    message: "Use Logger instead of print."
    severity: warning
```

**Practice 4: `.git/hooks/pre-commit`** (make it executable with `chmod +x`)

```sh
#!/bin/sh
swift format lint --strict --recursive lessons || {
  echo "Lint failed. Commit stopped."
  exit 1
}
```
