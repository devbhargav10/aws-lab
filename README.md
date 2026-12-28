# AWS Lab

A Terraform learning environment for foundational AWS networking resources in the Sydney region (`ap-southeast-2`).

The current configuration defines an AWS provider, a VPC with CIDR `10.50.0.0/16`, and a private subnet with CIDR `10.50.1.0/24`. This is a small networking foundation for learning Terraform resource relationships and AWS network primitives.

## Current infrastructure

```mermaid
flowchart TD
    A[AWS account] --> B[Region: ap-southeast-2]
    B --> C[VPC: 10.50.0.0/16]
    C --> D[Private subnet: 10.50.1.0/24]
```

The subnet is named private in Terraform, but the current files do not define route tables, NAT gateways, internet gateways, custom network ACLs, security groups, or compute instances. Do not assume it has working private egress or is production-ready.

## Prerequisites

- An AWS account for an authorized lab
- AWS CLI configured with a named profile or another supported credential method
- Terraform CLI
- Permissions to manage VPC and subnet resources in the selected account and region

## Confirm the target account

```powershell
aws sts get-caller-identity
aws configure list
```

The provider is configured for `ap-southeast-2`. Use a dedicated lab account or sandbox and avoid production credentials.

## Initialize and validate

```powershell
terraform init
terraform fmt -check
terraform validate
terraform plan
```

Review the plan and confirm the AWS account, region, CIDR ranges, and resource names. Apply only after reviewing the proposed changes:

```powershell
terraform apply
```

To remove lab resources, inspect the destroy plan first:

```powershell
terraform plan -destroy
terraform destroy
```

## Files

| File | Purpose |
|---|---|
| `main.tf` | Terraform and AWS provider requirements; Sydney region |
| `vpc.tf` | Lab VPC |
| `subnet.tf` | Private subnet inside the lab VPC |
| `.terraform.lock.hcl` | Provider dependency selections |

## Current limitations

- This is a foundational lab, not a complete AWS network architecture.
- No route tables, NAT/internet gateways, EC2 instances, load balancers, databases, or application resources are currently defined.
- No remote Terraform backend is configured. Protect local state and do not commit it.
- Resource names and CIDRs are fixed in the current configuration.

## Future exercises

Possible next steps include explicit route tables, private subnet routing, security groups, VPC endpoints, and a remote state backend with encryption and locking. Add each capability as a separate change with a clear cost and security impact.

See [CONTRIBUTING.md](CONTRIBUTING.md) for lab contribution standards.
