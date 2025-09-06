module "vpc" {
  source = "./modules/vpc"

  vpc_cidr        = "10.0.0.0/16"
  azs             = ["ap-southeast-1a", "ap-southeast-1b"]
  public_subnets  = ["10.0.1.0/24", "10.0.4.0/24"]
  private_subnets = ["10.0.2.0/24", "10.0.3.0/24"]
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id

  # 운영에서는 본인 공인 IP/32로 제한
  # 0.0.0.0/0 → 누구나 접속 시도 가능 → 보안상 매우 위험
  allowed_cidrs = ["0.0.0.0/0"]
}

module "db" {
  source = "./modules/db"

  subnet_ids             = module.vpc.private_subnet_ids
  vpc_security_group_ids = [module.security.rds_sg_id]

  identifier = "sesac-jmj-mysql"
  db_name    = "todolist"

  db_username = var.db_username
  db_password = var.db_password
}

module "keypair" {
  source     = "./modules/keypair"
  key_name   = var.ec2_key_name
  public_key = var.ec2_public_key
}

module "compute" {
  source            = "./modules/compute"
  subnet_id         = module.vpc.public_subnet_ids[0]
  security_group_id = module.security.ec2_sg_id
  key_name          = module.keypair.key_name
  instance_type     = "t3.micro"
  volume_size_gb    = 16
}