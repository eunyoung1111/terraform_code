## aws 프로바이더의 버젼 정의
#  (terraform registry > aws provider)

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.13.0"
    }
  }
}

provider "aws" {
  region = var.region
}