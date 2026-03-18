# DSOMM PatchManagement — Sample Repository

This repository is a sample implementation of the **DSOMM (DevSecOps Maturity Model) PatchManagement** practices from the [Build and Deployment](https://github.com/devsecopsmaturitymodel/DevSecOps-MaturityModel-data/blob/main/src/assets/YAML/default/BuildAndDeployment/PatchManagement.yaml) dimension.

It contains a minimal Python/Flask web app containerized with a distroless image, along with CI/CD workflows and dependency automation that demonstrate each DSOMM practice.

---

## Implemented Practices

| Level | Practice | Implementation |
|-------|----------|---------------|
| 1 | **A patch policy is defined** | [`PatchManagement.md`](./PatchManagement.md) — documents frequency, responsibilities, max image age, auto-merge rules |
| 1 | **Automated PRs for patches** | [`.github/dependabot.yml`](./.github/dependabot.yml) + [`.github/renovate.json`](./.github/renovate.json) — covers pip, Docker, GitHub Actions |
| 2 | **Nightly build of images** | [`.github/workflows/nightly-build.yml`](./.github/workflows/nightly-build.yml) — rebuilds image every night at 02:00 UTC |
| 2 | **Reduction of the attack surface** | [`Dockerfile`](./Dockerfile) — uses `gcr.io/distroless/python3-debian12:nonroot` (no shell, no package manager) |
| 2 | **Maximum lifetime for images (30 days)** | [`PatchManagement.md`](./PatchManagement.md) + [`cd.yml`](./.github/workflows/cd.yml) — deployment gate rejects images older than 30 days |
| 2 | **Automated merge of automated PRs** | [`.github/workflows/automerge.yml`](./.github/workflows/automerge.yml) — auto-merges Dependabot patch PRs after CI passes + 72h grace period |
| 3 | **Automated deployment of automated PRs** | [`.github/workflows/cd.yml`](./.github/workflows/cd.yml) — CD pipeline triggers on every merge to main, including dependency bumps |

> Level 4 (short/just-in-time image lifetime) is not implemented here — it requires a registry webhook or event-driven pipeline beyond the scope of this sample.

---

## Repository Structure

```
.
├── app/
│   ├── app.py              # Minimal Flask app
│   └── requirements.txt    # Python dependencies (managed by Dependabot/Renovate)
├── .github/
│   ├── dependabot.yml      # Automated dependency PRs (pip, Docker, Actions)
│   ├── renovate.json       # Renovate config with auto-merge rules
│   ├── CODEOWNERS          # Defines patch review responsibilities
│   └── workflows/
│       ├── ci.yml          # PR validation: lint, test, Docker build
│       ├── cd.yml          # Deploy on merge to main + image age gate
│       ├── nightly-build.yml  # Scheduled nightly image rebuild
│       └── automerge.yml   # Auto-merge patch-level Dependabot PRs
├── Dockerfile              # Distroless multi-stage build
└── PatchManagement.md      # The patch policy document
```

---

## Getting Started

```bash
# Build the image locally
docker build -t dsomm-sample .

# Run the app
docker run -p 8080:8080 dsomm-sample

# Check health
curl http://localhost:8080/health
```

---

## References

- [DSOMM PatchManagement YAML](https://github.com/devsecopsmaturitymodel/DevSecOps-MaturityModel-data/blob/main/src/assets/YAML/default/BuildAndDeployment/PatchManagement.yaml)
- [Google Distroless images](https://github.com/GoogleContainerTools/distroless)
- [Dependabot documentation](https://docs.github.com/en/code-security/dependabot)
- [Renovate documentation](https://docs.renovatebot.com)
