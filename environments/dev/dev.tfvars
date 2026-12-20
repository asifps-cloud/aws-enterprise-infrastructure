# ==========================================
# DEV ENVIRONMENT CONFIGURATION
# ==========================================

project_name = "enterprise-infrastructure"
environment  = "dev"
aws_region   = "ap-south-1"

# ==========================================
# VPC CONFIGURATION
# ==========================================

vpc_cidr = "10.0.0.0/16"

# ==========================================
# PUBLIC SUBNETS
# ==========================================

public_subnet_1_cidr = "10.0.1.0/24"
public_subnet_2_cidr = "10.0.2.0/24"

# ==========================================
# PRIVATE SUBNETS
# ==========================================

private_subnet_1_cidr = "10.0.11.0/24"
private_subnet_2_cidr = "10.0.12.0/24"

# ==========================================
# AVAILABILITY ZONES
# ==========================================

availability_zone_1 = "ap-south-1a"
availability_zone_2 = "ap-south-1b"
