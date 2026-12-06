# CI/CD Workflow Guide

CB-Spider uses GitHub Actions to validate pull requests and publish container images.
The workflow files are the source of truth for triggers and job conditions; this guide
describes their execution and operational policies.

## Workflow Architecture

```mermaid
---
config:
  htmlLabels: false
  flowchart:
    padding: 30
    wrappingWidth: 300
    nodeSpacing: 40
    rankSpacing: 45
---
flowchart TD
    PR["Pull request to master"]

    subgraph S1["Stage 1. Fast Checks"]
        Fast["Detect changed files and check Go format"]
    end

    PR --> Fast

    subgraph S2["Stage 2. Selective Parallel Validation"]
        Lint["Go Lint - advisory"]
        Source["Source Build"]
        Docker["Docker Build"]
        Smoke["Container Smoke Test"]
        SpiderLib["SpiderLib CI"]
        Docker --> Smoke
    end

    Fast -->|Selected| Lint
    Fast -->|Selected| Source
    Fast -->|Selected| Docker
    Fast -->|Selected| SpiderLib
    Fast --> Gate["CI Quality Gate"]
    Lint --> Gate
    Source --> Gate
    Smoke --> Gate
    SpiderLib --> Gate

    PR -->|Go changes| Korean["Korean Checker"]
    Korean -->|Successful completion| Post["Post Handler"]

    Push["master push or version tag"] --> Validate["Validate Target Commit"]
    Validate -->|Required checks pass| Publish["Publish Docker Images"]
    Publish --> Registry["Docker Hub / GHCR"]

    classDef fast fill:#e5f3eb,stroke:#39845b,color:#173e29
    classDef build fill:#e5edf8,stroke:#5487b5,color:#203c60
    classDef gate fill:#16836c,stroke:#126b58,color:#ffffff

    class Fast,Lint,Korean,Post fast
    class Source,Docker,Smoke,SpiderLib,Validate,Publish,Registry build
    class Gate gate
```

The smoke test is a step in the Docker build job. Korean Checker and Post Handler are
independent policy workflows, not prerequisites of the CI Quality Gate. Delivery runs
only in the upstream repository and is subject to the trigger conditions below.

## Continuous Integration

### Triggers and execution

- Pull requests targeting `master` run CI, including documentation-only changes.
- A new CI run cancels an earlier run for the same pull request.
- Selected validation jobs run in parallel after the fast checks. The quality gate
  runs even when a preceding job fails or is skipped.
- Pushes to `master` also trigger CI for SpiderLib and its shared dependencies.
  In the upstream repository, this path preserves SpiderLib validation for relevant
  documentation-only pushes that do not trigger delivery. Fork pushes use their own
  change-based CI instead of upstream-only delivery.
- Delivery calls the same CI workflow with full validation for its target commit.

### Change-based selection

The fast-check job detects changed files and checks changed Go lines with `gofmt`.
It selects later jobs conservatively:

| Changes | Selected checks |
| --- | --- |
| Recognized documentation-only changes | Fast checks and quality gate; no builds |
| `spiderlib/` changes | SpiderLib CI; Go format and lint for Go changes |
| `cli/` changes | Source build; Go format and lint for Go changes |
| Other changes or shared dependencies | Full validation |

These are examples, not an exhaustive path list. Multiple changes combine their
required checks. If change detection fails or the scope cannot be determined, CI
runs the full set of checks. If the format check cannot determine changed files,
it checks all tracked Go files rather than silently skipping them.

### Validation jobs

| Job | Purpose |
| --- | --- |
| Go Lint | Advisory `golangci-lint` analysis using `govet`, `staticcheck`, `errcheck`, and `ineffassign` |
| Source Build | Build the project with `make` |
| Docker Build and Smoke Test | Build an image, start a container, and check the `/spider/version` REST response |
| SpiderLib CI | Run library tests and dependency guards, build an external consumer, and check static and dynamic server builds |
| CI Quality Gate | Evaluate the fast checks and the expected results of selected or skipped jobs |

Go versions are selected from the relevant `go.mod` files. Lint uses `CGO_ENABLED=0`
and the `cb-spider` build tag. SpiderLib checks build the static server with the same
settings, the dynamic server with `CGO_ENABLED=1` and the `dyna` tag, and driver
plugins with `CGO_ENABLED=1`. The smoke test uses temporary local authentication
credentials, not CSP credentials or a MOCK driver.

Lint reports issues in changed code when a base revision is available. If no usable
base exists, it analyzes all code. Unchanged standalone programs in `test` directories
and driver `main` directories are excluded when a base is available because some do
not compile as Go packages; changed directories are included and may report existing
type errors. Lint results and errors are recorded in the job summary. To make lint
blocking after stabilization, remove `continue-on-error: true` from the `go-lint` job
in the CI workflow.

### Quality gate

`CI Quality Gate` is reported for documentation-only pull requests as well as code
changes. Fast checks must succeed. Selected source, Docker, and SpiderLib jobs must
succeed; jobs not selected must be skipped. Failed, cancelled, unexpectedly skipped,
or unexpectedly executed jobs do not satisfy the gate. Lint issues and analysis errors
are advisory and produce a warning, but an unexpected lint job result or a missing
lint status is an error.

Repository administrators can require `CI Quality Gate` in branch protection or a
ruleset. Independent policy checks must be configured separately if required.

## Continuous Delivery

The upstream delivery workflow runs on qualifying pushes to `master` and on version
tags matching `v*.*.*`. Branch pushes that change only paths excluded by the delivery
workflow do not trigger delivery. Forks do not publish through this workflow.

Before publication, delivery invokes CI with full validation and checks the exact
target commit. Only after the required validation succeeds does it publish:

| Trigger | Image tag | Registries | Platforms |
| --- | --- | --- | --- |
| Qualifying `master` push | `edge` | Docker Hub and GHCR | `linux/amd64`, `linux/arm64` |
| Version tag | Semantic version | Docker Hub and GHCR | `linux/amd64`, `linux/arm64` |

Publication uses repository secrets; pull request CI does not need registry secrets.
Restrict release tag creation: a tag pointing to an older commit can run that commit's
older workflow definition instead of the current delivery validation.

## Independent Policy Workflows

Korean Checker runs on pull requests to `master` that change Go files. Its separate
Post Handler runs after a successful checker workflow and can write pull request
comments. This separation preserves the workflows' different permissions.

## Scope and References

Full-repository `go test ./...`, new MOCK-based unit or integration tests, bulk
cleanup of existing lint issues, nightly builds, additional security checks, and build
artifact reuse are outside the scope of this workflow. SpiderLib's existing targeted
tests remain enabled.

- [CB-Spider Actions](https://github.com/cloud-barista/cb-spider/actions)
- [Workflow definitions](https://github.com/cloud-barista/cb-spider/tree/master/.github/workflows)
- [Contributing Guide](https://github.com/cloud-barista/cb-spider/blob/master/CONTRIBUTING.md)
