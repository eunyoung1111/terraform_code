resource "local_file" "abc" {
    content = "123!"
    filename = "${path.module}/abc.txt"
    #현재 dir(path.module)에 abc.txt 생성, 내용은 123!
}

    data "local_file" "abc" {
    filename = local_file.abc.filename
}

resource "local_file" "def" {
    content = data.local_file.abc.content
    filename = "${path.module}/def.txt"  
}