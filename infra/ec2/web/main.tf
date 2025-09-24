// 단일 WEB 서버 구축

resource "aws_instance" "user01-web" {
  ami           = "ami-077ad873396d76f6a" #Amazon Linux 2023(kernel-6.1)
  instance_type = "t2.micro"
  subnet_id     = var.public_subnet_id[0]
  vpc_security_group_ids = ["sg-02b33ee054101cf56",
    "sg-00ba9a87020916b4e",
  "sg-0ac448a618fa9906f"]
  key_name                    = "user01-key"
  associate_public_ip_address = true

  user_data = <<-EOF
#!/bin/bash
set -e
dnf -y update
dnf -y install httpd
systemctl enable --now httpd
echo "Hello, user01-web" > /var/www/html/index.html
EOF

  #   user_data = <<EOF
  #   #!/bin/bash
  #   set -e
  #   dnf -y update
  #   dnf -y install httpd
  #   systemctl enable --now httpd
  #   echo "Hello, user01-web" > index.html
  #   EOF

  tags = {
    Name = "user01-web"
  }
}
