# Lab 3 – Terraform Cloud Infrastructure
**Student:** Krainyk Artem | **Variant:** 11 | **Provider:** AWS (eu-central-1)

## Infrastructure Overview
| Resource | Value |
|---|---|
| VPC CIDR | 10.11.0.0/16 |
| Subnet A (eu-central-1a) | 10.11.10.0/24 |
| Subnet B (eu-central-1b) | 10.11.20.0/24 |
| Web Port | 8080 |
| OS | Ubuntu 24.04 LTS |
| Apache ServerName | var11.local |
| DocumentRoot | /var/www/site_11 |

## Prerequisites
- [Terraform](https://www.terraform.io/downloads) >= 1.6.0
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) configured (`aws configure`)
- An existing AWS Key Pair named `krainyk-artem-key`
- S3 bucket `tf-state-lab3-krainyk-artem-11` created with versioning and SSE-S3 enabled

## Usage

### 1. Initialize
```bash
terraform init
```

### 2. Preview changes
```bash
terraform plan
```

### 3. Apply configuration
```bash
terraform apply
```
After apply, Terraform will output the `website_url`. Open it in a browser to verify Apache is running.

### 4. Destroy infrastructure
```bash
terraform destroy
```

## Project Structure
```
.
├── providers.tf        # AWS provider & Terraform version constraints
├── backend.tf          # Remote state (S3)
├── variables.tf        # Variable declarations
├── terraform.tfvars    # Variable values (not committed to Git)
├── main.tf             # VPC, subnets, IGW, SG, EC2 instance
├── outputs.tf          # IP, name, AMI, URL
├── bootstrap.sh        # cloud-init script (Apache2 setup)
├── .gitignore
└── README.md
```

> ⚠️ Never commit `terraform.tfvars` or any file containing AWS credentials to a public repository.
