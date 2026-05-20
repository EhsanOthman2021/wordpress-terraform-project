# WordPress Terraform Project

## Project Overview

This project deploys a complete WordPress infrastructure on AWS using Terraform and a modular architecture approach.

The infrastructure automatically provisions:

- A custom VPC
- Public and private subnets
- Internet Gateway and routing
- EC2 instance running WordPress
- MySQL RDS database in Multi-AZ mode
- Additional EBS volume for persistence
- Security groups for secure communication
- Apache Web Server
- WordPress installation automation using `user_data`

The deployment region is:

```text
eu-west-3 (Paris)
```

---

# Objectives

The goal of this project is to demonstrate Infrastructure as Code (IaC) practices using Terraform by deploying a production-style WordPress environment on AWS.

The project validates:

- Terraform modular architecture
- AWS infrastructure provisioning
- Automation of deployments
- Reusable Terraform code
- Multi-AZ RDS deployment
- Persistent storage with EBS
- Secure infrastructure design

---

# Complete Project Structure

```text
wordpress-terraform-project/
│
├── modules/
│   │
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── ec2/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── rds/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── ebs/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── provider.tf
├── install_wordpress.sh
├── .gitignore
└── README.md
```

---

# Infrastructure Components

## Networking Module

Creates:

- VPC
- Public subnet
- 2 private subnets
- Internet Gateway
- Route tables
- Route table associations
- Security groups

Files:

```text
modules/networking/
```

---

## EC2 Module

Creates:

- Amazon Linux EC2 instance
- Apache HTTP server
- PHP environment
- WordPress installation

Instance type:

```text
t3.micro
```

Files:

```text
modules/ec2/
```

---

## RDS Module

Creates:

- MySQL RDS database
- DB subnet group
- Multi-AZ deployment

Database type:

```text
db.t3.micro
```

Availability Zones used:

- eu-west-3a
- eu-west-3b

Files:

```text
modules/rds/
```

---

## EBS Module

Creates:

- Additional EBS volume
- Attaches the volume to the EC2 instance

Volume size:

```text
10 GB
```

Files:

```text
modules/ebs/
```

---

# Technologies Used

- Terraform
- AWS EC2
- AWS RDS
- AWS VPC
- AWS EBS
- AWS Security Groups
- Apache HTTP Server
- WordPress
- MySQL

---

# Prerequisites

Install:

- Terraform
- AWS CLI
- Git

Configure AWS credentials before deployment.

---

# AWS Authentication

This project avoids hardcoding AWS credentials.

Recommended configuration:

```bash
aws configure
```

---

# Deployment Steps

## Clone Repository

```bash
git clone https://github.com/EhsanOthman2021/wordpress-terraform-project.git

cd wordpress-terraform-project
```

---

## Initialize Terraform

```bash
terraform init
```

---

## Validate Terraform

```bash
terraform validate
```

---

## Review Terraform Plan

```bash
terraform plan
```

---

## Deploy Infrastructure

```bash
terraform apply -auto-approve
```

Terraform automatically creates:

- VPC
- Subnets
- Security groups
- EC2 instance
- RDS database
- EBS volume
- WordPress installation

---

# Verification

## Check EC2 Instances

```bash
aws ec2 describe-instances \
--query "Reservations[*].Instances[*].[InstanceId,State.Name,PublicIpAddress]" \
--output table
```

---

## Check RDS Multi-AZ Deployment

```bash
aws rds describe-db-instances \
--query "DBInstances[*].[DBInstanceIdentifier,MultiAZ,AvailabilityZone,SecondaryAvailabilityZone]" \
--output table
```

Expected output:

```text
+-------------------+-------+-------------+---------------------------+
| datascientest-db  | True  | eu-west-3a  | eu-west-3b                |
+-------------------+-------+-------------+---------------------------+
```

---

## Access WordPress

Retrieve EC2 public IP:

```bash
terraform state show module.ec2.aws_instance.web
```

Open browser:

```text
http://<EC2_PUBLIC_IP>
```

---

## SSH into EC2

```bash
ssh -i Datascientest-New.pem ec2-user@<EC2_PUBLIC_IP>
```

---

## Check Apache Service

Inside EC2:

```bash
sudo systemctl status httpd
```

Expected:

```text
active (running)
```

---

# Security Best Practices

This project follows Terraform security best practices:

- No AWS secrets committed to GitHub
- SSH private keys ignored using `.gitignore`
- Terraform state files ignored
- Sensitive variables excluded from version control

---

# .gitignore

```gitignore
.terraform/
*.tfstate
*.tfstate.*
.terraform.lock.hcl
*.pem
terraform.tfvars
.aws/
.vscode/
```

---

# Notes

- The RDS database is configured with `multi_az = true`
- The infrastructure uses modular Terraform design
- WordPress installation is automated using `user_data`
- Additional EBS storage is attached for persistence

---

# Destroy Infrastructure

To avoid AWS charges:

```bash
terraform destroy -auto-approve
```

---

# GitHub Repository

https://github.com/EhsanOthman2021/wordpress-terraform-project

---

# Author

Ehsan Othma
