resource "aws_db_subnet_group" "this" {
  name       = "${var.identifier}-subnets"
  subnet_ids = var.subnet_ids
  tags       = { Name = "${var.identifier}-subnet-group" }
}

resource "aws_db_instance" "this" {
  identifier = var.identifier

  engine         = "mysql"
  # engine_version 생략 → AWS 기본 8.0.x 사용
  instance_class = "db.t3.micro"

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  port = 3306

  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  multi_az            = false
  publicly_accessible = false

  vpc_security_group_ids = var.vpc_security_group_ids
  db_subnet_group_name   = aws_db_subnet_group.this.name

  backup_retention_period    = 0        # 실습: 백업 보관 안 함
  deletion_protection        = false
  skip_final_snapshot        = true     # 실습: 종료 시 스냅샷 미생성
  auto_minor_version_upgrade = true
  apply_immediately          = true

  tags = { Name = var.identifier }
}
