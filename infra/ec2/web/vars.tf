variable "region" {
  type    = string
  default = "ap-northeast-2"
}
variable "vpc_id" {
  type    = string
  default = "vpc-0843b469d98961da7"
}

variable "public_subnet_id" {
  type    = list(any)
  default = ["subnet-0dad42d078dab753b", "subnet-0354babf03d26bcf9"]
}
variable "private_subnet_id" {
  type    = list(any)
  default = ["subnet-0ae4f92495f028dfe", "subnet-02f08122001a99615"]
}