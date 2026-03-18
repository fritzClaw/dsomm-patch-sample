# Patch Management Policy

> DSOMM Practice: "A patch policy is defined" (Level 1)

## Purpose

This document defines how and when software components, container images, and dependencies
are updated in this project. Regular patching reduces the window of exposure to known threats.

## Scope

Applies to all artifacts in this repository:
- Application dependencies (Python packages)
- Container base images
- GitHub Actions versions
- Infrastructure as Code components

## Responsibilities

| Role | Responsibility |
|------|---------------|
| Developer | Review and merge automated dependency PRs within SLA |
| Tech Lead | Approve exceptions, review policy annually |
| DevOps | Maintain CI/CD pipeline and image build schedules |

## Patch Frequency

| Artifact Type | Patch Frequency | Auto-merge? |
|---------------|----------------|-------------|
| Security (critical/high) | Within 48 hours | No — manual review required |
| Security (medium) | Within 7 days | No — manual review required |
| Patch version updates | Within 7 days | Yes — after CI passes |
| Minor version updates | Within 14 days | No — developer review |
| Major version updates | As scheduled | No — planned upgrade |
| Base container images | Nightly rebuild | Yes — via scheduled CI |

## Maximum Image Lifetime

> DSOMM Practice: "Usage of a maximum lifetime for images" (Level 2)

- **Maximum image age: 30 days**
- All running containers must be redeployed at least every 30 days
- The CI/CD pipeline enforces this by checking image creation date before deployment
- Images older than 30 days will be rejected in the deployment gate

## Auto-merge Policy

> DSOMM Practice: "Automated merge of automated PRs" (Level 2)

Automated PRs from Dependabot or Renovate are **automatically merged** when:
1. The update is a **patch version** bump (e.g. 1.2.3 → 1.2.4)
2. All CI checks pass (lint, test, Docker build)
3. A **72-hour grace period** has elapsed since PR creation (allows for upstream issue detection)

Minor and major updates require a developer to review and approve manually.

## Exceptions

All exceptions to this policy must be:
1. Documented in the relevant issue or PR
2. Approved by the Tech Lead
3. Reviewed within 30 days

## Compliance Evidence

Evidence of patching activity is maintained via:
- GitHub PR history (Dependabot/Renovate PRs)
- Container image registry tags with build timestamps
- CI/CD run logs in GitHub Actions

## Review Schedule

This policy is reviewed **annually** or after any significant security incident.

Last reviewed: 2026-03-18
Next review: 2027-03-18
