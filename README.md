# CentralRepoTemplate

Standardized GitHub starter template pre-configured with reusable CI/CD workflows, security scanning, and automated dependency updates.

## Overview
This repository serves as a ready-to-use template for creating new projects under `devendra0905`. Every repository generated from this template comes pre-wired with centralized GitHub Actions workflows from `CentralGitHubWorkflow`—covering linting, security scans, and GitHub Pages (`gh-pages`) release notes—along with multi-ecosystem Dependabot automation and a standardized branch structure (`master`, `release`).

## Tech Stack
- GitHub Actions (reusable CI/CD, lint, security scan, gh-pages)
- Dependabot (automated dependency updates)

## Repository Structure
- `.github/workflows/` — Centralized CI/CD, lint, security scan, and gh-pages workflows
- `.github/dependabot.yaml` — Automated dependency updates
- `README.md` — Project overview and documentation
- `releasenotes.md` — Release notes and update history
