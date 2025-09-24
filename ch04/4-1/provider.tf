## 4.1.2 단일 프로바이더의 다중정의
provider "aws" {
  region = "us-west-1"
}
provider "aws" {
  alias  = "seoul"
  region = "ap-northeast-2"
}
resource "aws_instance" "app_server" {
  provider      = aws.seoul
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.micro"
}

## 4.1.3 프로바이더 요구사항 정의

terraform {
  # 테라폼 버전설정
  required_version = ">=1.5.7, < 2.0.0" 

  # 공급자 설정
  required_providers { 
    aws = {
      source = "hashicorp/aws"
      version = "6.14.1"  #생략시 최신version
    }
  }
}

provider "aws" {
  # Configuration options
  region = "ap-northeast-2"
}