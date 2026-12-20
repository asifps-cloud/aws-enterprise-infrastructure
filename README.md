# AWS Enterprise Infrastructure Provisioning Using Terraform

An Infrastructure as Code (IaC) project that provisions a modular AWS networking foundation using Terraform.

The project follows reusable Terraform module design, environment-specific configuration, version control and infrastructure verification practices.

## Project Overview

This project provisions an AWS Virtual Private Cloud (VPC) with public and private subnets distributed across two Availability Zones in the Mumbai region (`ap-south-1`).

The networking infrastructure is provisioned and managed using Terraform.

**Current implementation status:** Networking infrastructure deployed and independently verified in AWS.

## Architecture Diagram

![AWS Networking Architecture](docs/architecture/networking-architecture.png)

### AWS Infrastructure

| Component | Configuration |
|---|---|
| Cloud Provider | Amazon Web Services |
| Region | ap-south-1 (Mumbai) |
| VPC CIDR | 10.0.0.0/16 |
| Availability Zones | ap-south-1a, ap-south-1b |
| Public Subnets | 2 |
| Private Subnets | 2 |
| Internet Gateway | 1 |
| Public Route Table | 1 |
| Private Route Tables | 2 |
| NAT Gateway | Not deployed |

### Network Addressing

| Subnet | CIDR | Availability Zone | Public IP Auto-Assignment |
|---|---|---|---|
| Public Subnet 1 | 10.0.1.0/24 | ap-south-1a | Enabled |
| Public Subnet 2 | 10.0.2.0/24 | ap-south-1b | Enabled |
| Private Subnet 1 | 10.0.11.0/24 | ap-south-1a | Disabled |
| Private Subnet 2 | 10.0.12.0/24 | ap-south-1b | Disabled |

### Routing Design

**Public subnets:**
- Associated with a shared public route table.
- Default route (`0.0.0.0/0`) points to the Internet Gateway.
- VPC-local traffic uses the automatically created local route.

**Private subnets:**
- Each subnet has its own route table.
- Only the VPC-local route is configured.
- No NAT Gateway or Internet Gateway default route is configured.

## Architecture Diagram

```text
                 AWS CLOUD
              ap-south-1 (Mumbai)
                       |
              +------------------+
              |       VPC        |
              |  10.0.0.0/16     |
              +------------------+
                       |
              +------------------+
              | Internet Gateway |
              +------------------+
                       |
              +------------------+
              | Public Route     |
              | Table            |
              | 0.0.0.0/0 -> IGW |
              +------------------+
                    /       \
                   /         \
          +-----------+   +-----------+
          | Public    |   | Public    |
          | Subnet 1  |   | Subnet 2  |
          | 10.0.1.0  |   | 10.0.2.0  |
          | AZ 1a     |   | AZ 1b     |
          +-----------+   +-----------+

          +-----------+   +-----------+
          | Private   |   | Private   |
          | Subnet 1  |   | Subnet 2  |
          | 10.0.11.0 |   | 10.0.12.0 |
          | AZ 1a     |   | AZ 1b     |
          +-----------+   +-----------+
                |               |
          Private RT 1     Private RT 2
          Local route      Local route
```

## Terraform Project Structure

```text
aws-enterprise-infrastructure/
│
├── docs/
│
├── environments/
│   ├── dev/
│   │   └── dev.tfvars
│   └── prod/
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── security/
│   ├── compute/
│   └── storage/
│
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- HashiCorp Configuration Language (HCL)
- AWS CLI
- Git
- GitHub
- MobaXterm

## Deployment Instructions

### Prerequisites

- AWS account
- AWS CLI installed and configured
- Terraform installed
- Git installed
- Appropriate AWS permissions

### 1. Clone the repository

```bash
git clone https://github.com/asifps-cloud/aws-enterprise-infrastructure.git
cd aws-enterprise-infrastructure
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Format the configuration

```bash
terraform fmt -recursive
```

### 4. Validate the configuration

```bash
terraform validate
```

### 5. Generate the execution plan

```bash
terraform plan -var-file="environments/dev/dev.tfvars"
```

### 6. Deploy the infrastructure

```bash
terraform apply -var-file="environments/dev/dev.tfvars"
```

Review the execution plan before approving deployment.

## Infrastructure Verification

The deployed infrastructure was independently verified using AWS CLI.

Example verification commands:

```bash
aws ec2 describe-vpcs --region ap-south-1
```

```bash
aws ec2 describe-subnets --region ap-south-1
```

```bash
aws ec2 describe-internet-gateways --region ap-south-1
```

```bash
aws ec2 describe-route-tables --region ap-south-1
```

Terraform state was also checked using:

```bash
terraform state list
```

## Terraform State Management

The current implementation uses local Terraform state.

The state file is excluded from Git using `.gitignore`.

The provider dependency lock file (`.terraform.lock.hcl`) is committed to maintain consistent provider selection.

Remote state management is not yet implemented.

## Cost Considerations

The initial implementation deliberately avoids cost-generating compute and networking services such as:

- EC2 instances
- NAT Gateways
- Application Load Balancers

The current networking foundation does not normally incur hourly charges for its VPC, subnets, route tables or Internet Gateway.

AWS pricing can change, and associated services or public IPv4 addresses may incur charges when introduced.

Review AWS billing and budgets regularly.

## Current Implementation Status

| Component | Status |
|---|---|
| AWS VPC | Implemented |
| Public Subnets | Implemented |
| Private Subnets | Implemented |
| Internet Gateway | Implemented |
| Public Route Table | Implemented |
| Private Route Tables | Implemented |
| Multi-AZ Network Design | Implemented |
| Terraform Modules | Implemented |
| Dev Environment Configuration | Implemented |
| Git Version Control | Implemented |
| GitHub Repository | Implemented |
| Security Module | Planned |
| Compute Module | Planned |
| Application Deployment | Planned |
| Monitoring and Observability | Planned |
| CI/CD Automation | Planned |

## Repository

GitHub: https://github.com/asifps-cloud/aws-enterprise-infrastructure

## Author

Asif PS
