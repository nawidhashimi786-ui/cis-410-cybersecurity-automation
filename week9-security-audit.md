# Week 9 Security Audit

## Service Account Audited

Service Account:
cis410-deploy-sa@cis410-sayed.iam.gserviceaccount.com

## IAM Audit Findings

Before changes, the deployment service account had the following roles:

- roles/artifactregistry.writer
- roles/compute.networkAdmin
- roles/iam.serviceAccountUser
- roles/run.admin
- roles/storage.admin
- roles/viewer

These permissions were reviewed using the principle of least privilege.

## IAM Changes Made

- Removed roles/run.admin
- Added roles/run.developer
- Removed project-level roles/storage.admin
- Granted storage.admin only on the Terraform state bucket

These changes reduced excessive permissions while preserving deployment functionality.

## Secret Manager

Created Secret Manager secret:

- app-secret

Granted Secret Manager Secret Accessor role to the deployment service account.

This removes the need to store sensitive values directly in GitHub Secrets.

## Logging and Monitoring

Created a log-based alert:

- cis410-flask-app-errors

The alert triggers whenever Cloud Run logs contain ERROR-level events.

## Cost Controls

Created a monthly project budget with alert thresholds:

- 50%
- 90%
- 100%

This provides early notification of unexpected cloud spending.

## Summary

This audit improved security by reducing excessive IAM permissions, moving secrets into Google Secret Manager, enabling operational monitoring, and creating cost alerts. These controls support secure cloud deployments and align with cybersecurity best practices.
