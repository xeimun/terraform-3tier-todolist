# VPC
output "vpc_id" {
  value = module.vpc.vpc_id
}
output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}
output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}
output "igw_id" {
  value = module.vpc.igw_id
}

# Security Group
output "ec2_sg_id" {
  value = module.security.ec2_sg_id
}
output "rds_sg_id" {
  value = module.security.rds_sg_id
}

# RDS
output "rds_endpoint" {
  value = module.db.endpoint
}

# EC2(Compute)
output "ec2_public_ip" {
  value = module.compute.public_ip
}

output "ec2_public_dns" {
  value = module.compute.public_dns
}