# TerraformLabs

## Release Notes

**Date** - **24 December 2026**

# Terraform AWS Infrastructure Deployment & Cleanup

### Added
- **Modular AWS Infrastructure (`ap-southeast-2`):** Deployed and verified reusable Terraform modules covering Security Group (`modules/security_group`), Launch Template & Auto Scaling Group (`modules/asg`), and CloudWatch CPU utilization alarm (`modules/cloudwatch`).
- **Commands Reference:** Added comprehensive Terraform CLI cheatsheet (`terraform-commands.txt`) covering installation, core workflow, state management, workspaces, and debugging.

### Changed
- **Remote State Backend:** Migrated S3 backend configuration (`backend.tf`) from deprecated `dynamodb_table` to native S3 state locking (`use_lockfile = true`).
- **Instance Sizing:** Updated `instance_type` to Free Tier eligible `t3.micro` for lab compatibility.

### Verified & Cleaned Up
- Executed `terraform init -reconfigure`, `validate`, `plan`, and `apply`, confirming resource creation via `terraform state list` and `terraform output`.
- Deleted legacy `terraform-state-lock` DynamoDB table after migrating to S3 native locking.
- Completed clean teardown using `terraform destroy` to avoid idle AWS charges.

---
**Date** - **23 December 2026**

- Initialized `TerraformLabs` repository from `CentralRepoTemplate` via automated workflow.
- Pre-configured centralized, reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`.
- Enabled multi-ecosystem Dependabot configuration (`dependabot.yaml`).
- Added root Terraform setup (`providers.tf`, `variables.tf`) and the first reusable module (`modules/security_group`).

---

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
