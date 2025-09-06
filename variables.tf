# init
variable "region" {
  type        = string
  description = "배포 리전"
  default     = "ap-southeast-1"
}

# VPC
variable "az" {
  type        = string
  description = "서브넷을 배치할 AZ"
  default     = "ap-southeast-1a"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type        = string
  description = "Public Subnet CIDR"
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  type        = string
  description = "Private Subnet CIDR"
  default     = "10.0.2.0/24"
}

# RDS
variable "db_username" {
  type        = string
  description = "RDS 마스터 유저명 (HCP Sensitive 변수 권장)"
}

variable "db_password" {
  type        = string
  description = "RDS 마스터 패스워드 (HCP Sensitive 변수 권장)"
  sensitive   = true
}

# Key Pair
variable "ec2_key_name" {
  type        = string
  description = "EC2 Key Pair name"
}

variable "ec2_public_key" {
  type        = string
  description = "SSH public key content"
}