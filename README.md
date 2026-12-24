# TerraformLabs

Modular Terraform Infrastructure as Code (IaC) labs for AWS — covering EC2, Auto Scaling Groups, Launch Templates, Security Groups, and CloudWatch alarms.

## Overview
This repository contains reusable Terraform modules and lab configurations for provisioning and managing AWS infrastructure under `devendra0905`. It focuses on turning manual cloud setups into clean, version-controlled IaC.

## Tech Stack
- Terraform (Modular IaC)
- AWS (EC2, Auto Scaling Group, Launch Template, Security Group, CloudWatch)
- GitHub Actions (reusable CI/CD, lint, security scan, `gh-pages`)
- Dependabot (automated dependency updates)

## Repository Structure
- `modules/security_group/` — Security Group rules (SSH, HTTP, NodePort)
- `modules/asg/` — Launch Template and Auto Scaling Group
- `modules/cloudwatch/` — CPU utilization alarms
- `providers.tf` — AWS provider configuration (`ap-southeast-2`)
- `variables.tf` — Root input variables
- `main.tf` — Root module orchestration
- `outputs.tf` — Exported infrastructure outputs
- `.github/workflows/` — Centralized CI/CD, lint, security scan, and `gh-pages` workflows
- `README.md` — Project overview and documentation
- `releasenotes.md` — Release notes and update history

## Branch Strategy
- **`master`** — protected production/main branch
- **`release`** — working branch for changes and Pull Requests
- **`gh-pages`** — auto-generated release notes site

## Getting Started
```bash
terraform init
terraform fmt -check
terraform validate
terraform plan

---

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
