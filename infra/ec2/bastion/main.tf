// bastion 서버 구축

resource "aws_instance" "user01-bastion" {
  ami           = "ami-077ad873396d76f6a" #Amazon Linux 2023(kernel-6.1)
  instance_type = "t2.micro"
  subnet_id     = var.public_subnet_id[0]
  vpc_security_group_ids = ["sg-0ac448a618fa9906f"]
  key_name                    = "user01-key"
  associate_public_ip_address = true

  tags = {
    Name = "user01-bastion"
  }
}
