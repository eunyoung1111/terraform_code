output "user01-public-ip" {
  value = aws_instance.user01-bastion.public_ip
}

