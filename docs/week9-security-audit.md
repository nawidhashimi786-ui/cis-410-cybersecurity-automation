# Week 9 Security Audit

## IAM Audit

### Before Changes

| Role |
|--------|
| roles/artifactregistry.writer |
| roles/compute.networkAdmin |
| roles/iam.serviceAccountUser |
| roles/run.admin |
| roles/storage.admin |
| roles/viewer |

### After Changes

| Role |
|--------|
| roles/artifactregistry.writer |
| roles/compute.networkAdmin |
| roles/iam.serviceAccountUser |
| roles/run.developer |
| roles/viewer |

## Reflection

### Q1: Why is roles/run.admin inappropriate for a CI/CD pipeline service account?

roles/run.admin is too broad for a CI/CD pipeline because it allows the service account to delete Cloud Run services, change IAM permissions, and make other administrative changes. A deployment pipeline only needs enough access to deploy and update services, so roles/run.developer follows the principle of least privilege.

### Q2: What is the security difference between storing a secret in GitHub Secrets vs. Google Secret Manager?

GitHub Secrets stores secrets inside GitHub and can be accessed by workflows. Google Secret Manager stores secrets in Google Cloud and provides centralized access control, audit logging, and better security management. This reduces the risk of exposing sensitive information.

### Q3: A coworker says "I will clean up IAM permissions after the project launches. For now I need everything to work fast." What is the risk of this approach?

Waiting until after launch to reduce permissions can leave the environment over-permissioned and vulnerable to misuse or compromise. If an account is breached, an attacker may gain unnecessary access. Applying least privilege from the beginning improves security.
