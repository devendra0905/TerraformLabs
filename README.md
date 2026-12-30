# TerraformLabs

This repository contains reusable Terraform modules and lab configurations for provisioning and managing AWS infrastructure under `devendra0905`. It focuses on turning manual cloud setups into clean, version-controlled IaC.

## Tech Stack

* Terraform (Modular IaC)
* AWS (VPC, EC2, Auto Scaling Group, Launch Template, Security Group, CloudWatch, S3 Remote Backend)
* GitHub Actions (reusable CI/CD, lint, security scan, gh-pages)
* Dependabot (automated dependency updates)

## Repository Structure

* `modules/vpc/` — Reusable VPC, Internet Gateway, public subnets, route table, and associations
* `modules/security_group/` — Security Group rules (SSH, HTTP, NodePort)
* `modules/asg/` — Launch Template and Auto Scaling Group
* `modules/cloudwatch/` — CPU utilization alarms
* `backend.tf` — Remote S3 backend with native state locking (`use_lockfile = true`)
* `providers.tf` — AWS provider configuration (`ap-southeast-2`)
* `variables.tf` — Root input variables
* `terraform.tfvars.example` — Example variable values template
* `main.tf` — Root module orchestration
* `outputs.tf` — Exported infrastructure outputs
* `docs/terraform-commands.txt` — Terraform CLI commands and workflow reference
* `.github/` — Centralized configuration and reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`
* `README.md` — Project overview and documentation
* `releasenotes.md` — Release notes and update history

## Branch Strategy

* `master` — protected production/main branch
* `release` — working branch for changes and Pull Requests
* `gh-pages` — auto-generated release notes site

## Getting Started

    terraform init
    terraform fmt -check
    terraform validate
    terraform plan

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
