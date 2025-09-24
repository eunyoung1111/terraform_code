## COUNT
# variable "names" {
#     type = list(string)
#     default = [ "a","b","c" ]
# }

# resource "local_file" "abc" {
#     count = length(var.names) #반복횟수 = 리스트 길이 = 3
#     content = "abc"
#     #변수 인덱스에 직접 접근
#     filename = "${path.module}/abc-${var.names[count.index]}.txt"
# }
# #var.names[0] = a -> ./abc-a.txt
# #var.names[1] = b -> ./abc-b.txt
# #var.names[2] = c -> ./abc-c.txt

# resource "local_file" "def" {
#   count = length(var.names)
#   content = local_file.abc[count.index].content
#   filename = "${path.module}/def-${element(var.names, count.index)}.txt"
# }
# #element : list에서 인덱스로 요소값 꺼냄

## FOR_EACH

# variable "names"{
#   default = {
#     a = "content a"
#     #b = "content b" -> 리소스 하나 수정/삭제할경우 그것만 변경, 나머지는 그대로 둠
#     c = "content c"
#   }
# }

# resource "local_file" "abc" {
#   for_each = var.names
#   content = each.value 
#   filename = "${path.module}/abc-${each.key}.txt" 
# }

# resource "local_file" "def" {
#   for_each = local_file.abc #앞에서 만든 리소스 abc의 인스턴스를 돌고 있음.
#   content = each.value.content #each.value는 local_file 리소스 전체(34~37행 전체)->.content 까지 지정해서 접근해야함
#   filename = "${path.module}/def-${each.key}.txt"
# }

# resource "local_file" "abc" {    # for_each : map, set 같은 "집합형 자료구조"가 필요
#   for_each = toset(["a","b","a","b"]) # toset : list -> set 변환/중복은 삭제함
#   content = "abc"
#   filename = "${path.module}/abc-${each.value}.txt"
# } 

# variable "names" {
#   default = ["a","b","c"]
# }
# resource "local_file" "abc" {
#   #content = jsonencode(var.names)     # 결과 :  ["a","b","c"] -> 문자열로 변환
#   content = jsonencode([for s in var.names: upper(s)])          # 결과 : ["A","B","C"]
#     filename = "${path.module}/abc.txt"
# }

# variable "names" {
#   type = list(string)
#   default = ["a","b"] 
# }
# output "A_upper_value" {
#   #value = var.names    #output은 타입 제한이 거의 없음.
#   value = [for v in var.names: upper(v)]
# }
# output "B_upper_value" {
#   value = [for i, v in var.names: "${i} is ${v}"]
# }
# output "C_make_object" {
#   value = {for v in var.names: v => upper(v)}
# }
# output "D_with_filter" {
#   value = [for v in var.names: upper(v) if v != "a"]
# }

variable "members" {
  type = map(object({
    role = string
  }))
  default = {
    ab = { role = "member", group = "dev" }
    cd = { role = "admin", group = "dev" }
    ef = { role = "member", group = "ops" }
  }
}
output "A_to_tuple" {
  value = [for k, v in var.members : "${k} is ${v.role}"]
}
output "B_get_only_role" {
  value = {
    for name, user in var.members : name => user.role #name = key = ab, cd, ef, #user = value = {role = ..., group = ...}
    if user.role == "admin"
  }
}
output "C_group" {
  value = {
    for name, user in var.members: user.role => name...
  }
}