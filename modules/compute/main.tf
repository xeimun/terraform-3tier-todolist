# Ubuntu 22.04 LTS (Jammy) 최신 AMI
data "aws_ami" "ubuntu_2204" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "app" {
  ami                         = data.aws_ami.ubuntu_2204.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = var.key_name
  associate_public_ip_address = true

  # (옵션) Ansible가 python3 필요할 때 대비. Ubuntu 22.04는 기본 포함이지만,
  # 만약 ansible이 "Python not found" 에러를 내면 아래 주석 해제해서 재배포해도 됨.

  # user_data = <<-EOF
  #   #!/bin/bash
  #   apt-get update -y
  #   apt-get install -y python3
  # EOF


  # EC2 인스턴스의 OS 디스크(EBS)를 어떤 크기·타입·삭제 정책으로 만들지 지정하는 블록
  root_block_device {
    volume_size           = var.volume_size_gb
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name = "sesac-jmj-ec2"
  }
}
