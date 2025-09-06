variable "subnet_ids" {
  type        = list(string)
  description = "RDS DB Subnet Group에 사용할 프라이빗 서브넷 ID 목록 (AZ 2개 이상)"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "RDS에 적용할 보안그룹 목록 (EC2 SG만 허용하는 RDS SG)"
}

variable "identifier" {
  type        = string
  description = "RDS 인스턴스 식별자"
  default     = "sesac-jmj-mysql"
}

variable "db_name" {
  type        = string
  description = "초기 생성할 DB 이름"
  default     = "todolist"
}

variable "db_username" {
  type        = string
  description = "마스터 사용자명"
}

variable "db_password" {
  type        = string
  description = "마스터 비밀번호"
  sensitive   = true
}
