variable "region" {
  type    = string
  default = "ap-northeast-2"
}

variable "cidr_block" {
  type    = string
  default = "10.1.0.0/16"

}

variable "public_subnet_cidr" {
  type    = list(any)
  default = ["10.1.0.0/20", "10.1.16.0/20"]
}

variable "private_subnet_cidr" {
  type    = list(any)
  default = ["10.1.64.0/20", "10.1.80.0/20"]
}

variable "azs" { # 가용영역
  type    = list(any)
  default = ["ap-northeast-2a", "ap-northeast-2b"]
}

