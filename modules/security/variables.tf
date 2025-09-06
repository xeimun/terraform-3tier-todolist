variable "vpc_id" {
  type        = string
  description = "Security Groups를 생성할 VPC ID"
}

variable "allowed_cidrs" {
  type        = list(string)
  description = "운영에서는 본인 공인 IP/32로 제한"
}
