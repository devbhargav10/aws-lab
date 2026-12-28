# Contributing

This repository is a small AWS networking lab. Keep changes incremental and explain what AWS resources they create.

## Safety

- Confirm the AWS account and region before planning or applying.
- Use a dedicated sandbox or lab account.
- Never commit credentials, Terraform state, plan files, or account-specific exports.
- Explain expected costs and cleanup steps for any resource that can incur charges.
- Review destroy plans before removing resources.

## Validation

Run `terraform fmt -check`, `terraform validate`, and `terraform plan`. State clearly whether a plan was inspected only or resources were actually applied. Do not claim live AWS validation without evidence.

## Pull requests

Include the resource changes, IAM permissions, region assumptions, estimated cost implications, and cleanup procedure.
