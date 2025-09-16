resource "local_file" "exemple" {
content = "abc!"
filename = "${path.module}/example.txt"
}