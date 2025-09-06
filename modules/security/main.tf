# EC2용 보안그룹: SSH(22), 앱포트(8080), ICMP 허용
resource "aws_security_group" "ec2" {
  name        = "sesac-jmj-ec2-sg"
  description = "EC2 SG: SSH/8080/ICMP (lab). Restrict in production."
  vpc_id      = var.vpc_id

  # SSH (학습용 전체 오픈) — 운영: 본인 공인 IP/32
  ingress {
    description = "SSH (lab). In prod, restrict to your public IP/32."
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  # HTTP 80 (lab) — NGINX 리버스 프록시/ACME 용도
  ingress {
    description = "HTTP 80 (lab). In prod, usually 80/443 via NGINX/ALB."
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  # App port 8080 (학습용 전체 오픈)
  ingress {
    description = "App 8080 (lab). Consider using 80/443 via ALB/NGINX in prod."
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  # ICMP (학습용 전체 허용) — 운영: 필요 시 비활성/제한, type 8만 허용 권장
  ingress {
    description = "ICMP (lab). In prod, limit or allow type 8 only."
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = var.allowed_cidrs
  }

  # Egress: Allow all (실무에서도 일반적)
  egress {
    description = "Allow all egress"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "sesac-jmj-ec2-sg" }
}

# RDS용 보안그룹: 3306을 EC2 SG에서만 허용
resource "aws_security_group" "rds" {
  name        = "sesac-jmj-rds-sg"
  description = "RDS SG: MySQL 3306 from EC2 SG only"
  vpc_id      = var.vpc_id

  # Egress: Allow all (문제 없지만 필요 시 tighten 가능)
  egress {
    description = "Allow all egress"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "sesac-jmj-rds-sg" }
}

# 인바운드: RDS 3306 ← EC2 SG
resource "aws_security_group_rule" "rds_from_ec2" {
  type                     = "ingress"
  description              = "MySQL 3306 from EC2 SG"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds.id
  source_security_group_id = aws_security_group.ec2.id
}
