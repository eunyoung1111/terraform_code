resource "local_file" "exemple" {
content = "Hello World!"
filename = "${path.module}/example.txt"
}