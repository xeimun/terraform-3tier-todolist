variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR"
}

variable "azs" {
  type        = list(string)
  description = "서브넷을 배치할 AZ 목록(최소 2개 권장)"
}

variable "public_subnets" {
  type        = list(string)
  description = "퍼블릭 서브넷 CIDR 목록 (azs와 길이 동일)"
}

variable "private_subnets" {
  type        = list(string)
  description = "프라이빗 서브넷 CIDR 목록 (azs와 길이 동일)"
}
