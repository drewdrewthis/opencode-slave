# opencode-worker

Sandboxed public workspace for an autonomous OpenCode worker agent.

## How this repo works

1. Each task arrives as a GitHub issue containing a full `.feature` file
   (Gherkin) plus direct architecture and standards instructions.
2. The worker agent implements the task on a branch and opens a PR.
3. **Done means green**: every scenario in the `.feature` file must have a
   matching, passing test in CI. A red check bounces the PR back to the
   worker with zero human review.

## What belongs here

- Task implementations, their tests, and the `features/` files they satisfy.
- Nothing else. No credentials, no private tooling, no infrastructure config.
  Provider keys and routing config live only on the worker VM.

## CI

`.github/workflows/ci.yml` runs `ci/test.sh` on every PR. The script
auto-detects the test runner (npm, pytest) and **fails if no test suite
exists** — an empty test suite is not green.
