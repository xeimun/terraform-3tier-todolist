module "this" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "sesac-jmj-vpc"
  cidr = var.vpc_cidr

  azs             = var.azs
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets

  enable_dns_hostnames = true
  enable_dns_support   = true

  # NAT 생략 (프라이빗 서브넷에서 아웃바운드 인터넷 통신 불가)
  # 필요하면 NAT 추가
  enable_nat_gateway = false
  single_nat_gateway = false

  igw_tags = {
    Name = "sesac-jmj-igw"
  }

  public_route_table_tags = {
    Name = "sesac-jmj-public-rt"
  }

  private_route_table_tags = {
    Name = "sesac-jmj-private-rt"
  }

  manage_default_route_table = true
  default_route_table_tags = {
    Name = "sesac-jmj-main-rt"
  }

  public_subnet_tags = {
    Name = "sesac-jmj-public-subnet"
  }

  private_subnet_tags = {
    Name = "sesac-jmj-private-subnet"
  }

  tags = {
    Name = "sesac-jmj-vpc"
  }
}
