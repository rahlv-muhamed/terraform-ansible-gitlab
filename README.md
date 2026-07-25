# terraform-ansible-gitlab

A small Terraform + GitLab CI setup that provisions a GCP VM behind its own VPC,
keeps state in GitLab's managed Terraform backend, and hands the VM off to Ansible
after apply. I use it as a base for standing up single-VM environments.

## What it builds

- A custom VPC + /24 subnet (no auto subnets), with `allow-ssh` and `allow-web` firewalls
- A reserved static external IP (PREMIUM tier)
- An Ubuntu 24.04 VM (`e2-medium`, 20 GB pd-ssd) with a daily disk-snapshot policy (3-day retention)
- An Ansible inventory (`hosts`) rendered from the VM's IP so the `configure` stage can run against it

Terraform is split into three small modules — `network`, `ip`, `compute` — wired together in the root `main.tf`.

## State and CI

State lives in GitLab's **HTTP backend with locking**, so concurrent applies can't clobber each
other — no S3/GCS bucket to manage. The pipeline runs:

`format` → `init` → `scan (tfsec)` → `validate` → `apply` → `configure (ansible)` → `destroy (manual)`

`tf-apply` publishes the generated `hosts` inventory as an artifact, which the `ansible` stage picks up.

## Using it

1. Copy `terraform.tfvars.example` to `terraform.tfvars` and fill in your project, names and SSH public key. (`*.tfvars` is git-ignored.)
2. Set these CI/CD variables in GitLab: `GCP_SERVICE_ACCOUNT_KEY` (file), `SSH_PRIVATE_KEY` (file), `GITLAB_TOKEN`.
3. Push. `apply` provisions the infra; `destroy` is manual.

## Notes

- The Ansible step runs a placeholder play — it only proves the handoff. Drop your own roles into `playbook.yml`.
- The firewalls open 22/80/443 to `0.0.0.0/0` for a quick start; restrict `source_ranges` to your own IP for anything real.
- `tfsec` runs as a non-blocking advisory scan — make it blocking once you've triaged the findings.
