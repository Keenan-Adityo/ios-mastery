# 27 · CI/CD and fastlane

**Roadmap:** CI / CD (Jenkins, CircleCI, GitHub Actions, GitLab, Azure DevOps), FastLane

**Goal:** every pull request is built and tested without anyone remembering to do it.

## Quick check

1. What is the difference between continuous integration and continuous delivery?
2. What are the two things needed to sign an app?
3. Where do secrets such as API keys go?
4. What does fastlane `match` solve?

## Refresher

**CI** builds and tests every change. **CD** delivers a build that passed, for example to TestFlight.

All services follow the same outline: a trigger, a macOS machine, steps. Only the file differs.

| Service | File | Note |
|---|---|---|
| GitHub Actions | `.github/workflows/*.yml` | easiest if your code is on GitHub |
| GitLab CI | `.gitlab-ci.yml` | macOS runners depend on your plan, or bring your own |
| CircleCI | `.circleci/config.yml` | hosted macOS |
| Azure DevOps | `azure-pipelines.yml` | common in Microsoft companies |
| Jenkins | `Jenkinsfile` | you maintain the Macs yourself |
| Xcode Cloud | set up in Xcode | Apple's own. Handles signing for you |

**Signing** proves who built the app. A **certificate** (with its private key) says who you are. A **provisioning profile** joins an app id, certificates, capabilities and, for development, devices. On CI, use an App Store Connect API key rather than someone's Apple Account.

**fastlane** scripts the release work in Ruby *lanes*:

```ruby
lane :beta do
  setup_ci
  match(type: "appstore", readonly: true)   # shared signing files
  build_app(scheme: "MyApp")
  upload_to_testflight
end
```

`match` keeps certificates and profiles encrypted in one shared place, so the team doesn't create competing ones.

## Common mistakes

- Not pinning the Xcode version, so the build breaks when the machine image changes.
- Secrets in the repo or printed in logs.
- A pipeline so slow that people merge without waiting. Run unit tests on each pull request, and UI tests nightly.

## Practice

1. Write a GitHub Actions workflow that runs `swift test` for one of your *finished* lessons on every pull request. (Unfinished ones fail, as they should.)
2. Push a branch with a broken test and watch it fail. Then make that check required in the branch settings.
3. Extend it with a matrix that runs several lessons in parallel.
4. In an app project, run `fastlane init` and write a `test` lane with `run_tests`.

**Stretch:** let a Git tag such as `v1.0.0` start a lane that uploads to TestFlight. This needs a paid developer account.
