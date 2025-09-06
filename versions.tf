terraform {
  required_version = "~> 1.13.0"

  cloud {
    organization = "sesac-jmj-org"

    workspaces {
      name = "todo"
    }
  }
}

provider "aws" {
  region = var.region

  # 공통 태그 (학습 단순화를 위해 최소 구성)
  default_tags {
    tags = {
      ManagedBy   = "Terraform"
      Project     = "todo"
      Environment = "dev"
    }
  }
}
