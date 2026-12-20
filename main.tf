# ==========================================
# ROOT MODULE - MAIN CONFIGURATION
# ==========================================

module "networking" {
  source = "./modules/networking"

  # General configuration
  project_name = var.project_name
  environment  = var.environment

  # VPC configuration
  vpc_cidr = var.vpc_cidr

  # Public subnet configuration
  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr

  # Private subnet configuration
  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr

  # Availability zones
  availability_zone_1 = var.availability_zone_1
  availability_zone_2 = var.availability_zone_2
}
