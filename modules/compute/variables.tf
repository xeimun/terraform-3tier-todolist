variable "subnet_id" {
  type        = string
  description = "퍼블릭 서브넷 ID"
}

variable "security_group_id" {
  type        = string
  description = "EC2에 적용할 SG ID"
}

variable "key_name" {
  type        = string
  description = "EC2 Key Pair name"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "volume_size_gb" {
  type    = number
  default = 16
}
