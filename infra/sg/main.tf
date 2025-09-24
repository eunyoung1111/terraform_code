// SSH 보안그룹
resource "aws_security_group" "user01-ssh-accept" {
  name        = "user01-ssh-accept"
  description = "Security group to allow SSH access"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from anywhere"
    protocol    = "tcp"
    from_port   = 22
    to_port     = 22
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "Allow all outbound traffic"
    protocol    = "-1"
    from_port   = 0 #= ALL
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "user01-ssh-accept"
  }
}

// HTTP 보안그룹
resource "aws_security_group" "user01-http-accept" {
  name        = "user01-http-accept"
  description = "Security group to allow HTTP access"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP from anywhere"
    protocol    = "tcp"
    from_port   = 80
    to_port     = 80
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "Allow all outbound traffic"
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "user01-http-accept"
  }
}

// HTTPS 보안그룹
resource "aws_security_group" "user01-https-accept" {
  name        = "user01-https-accept"
  description = "Security group to allow HTTPS access"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTPS from anywhere"
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "Allow all outbound traffic"
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "user01-https-accept"
  }
}
