output "vpc" {
  value = aws_vpc.user01-vpc.id
}

output "user01_public01_id" {
  value = aws_subnet.user01-public01
}

output "user01_pubic02_id" {
  value = aws_subnet.user01-public02
}

output "user01_private01_id" {
  value = aws_subnet.user01-private01
}

output "user01_private02_id" {
  value = aws_subnet.user01-private02
}