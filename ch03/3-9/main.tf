# resource "local_file" "abc" {
#   count = 5
#   content = "abc"
#   filename = "${path.module}/abc.txt" 
# }
# 모든 리소스가 filename이 abc로 동일하게 생성 > 하나의 파일에 덮어쓰기만 됨

// count.index 반복문

resource "local_file" "abc" {
  count = 5
  content = "abc${count.index}" #문자열("") 안에 변수 지정은 ${}사용
  filename = "${path.module}/abc${count.index}.txt"
}

