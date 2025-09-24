// VPC 생성
resource "aws_vpc" "user01-vpc" {
  cidr_block = var.cidr_block

  tags = {
    Name = "user01-vpc"
  }
}

// SubNet 생성
resource "aws_subnet" "user01-public01" {       # aws_전부 resion 디폴트를 정의해둠(provider.tf)
  vpc_id            = aws_vpc.user01-vpc.id     # resource에서 정의한 vpc이름.ID
  cidr_block        = var.public_subnet_cidr[0] # 서브넷 cidr 블록 -> vars.tf에서 정의
  availability_zone = var.azs[0]                # 가용영역 -> 상수 없이 전부 변수로 저장

  tags = {
    Name = "user01-public01"
  }
}

resource "aws_subnet" "user01-public02" {
  vpc_id            = aws_vpc.user01-vpc.id
  cidr_block        = var.public_subnet_cidr[1]
  availability_zone = var.azs[1]

  tags = {
    Name = "user01-public02"
  }
}

resource "aws_subnet" "user01-private01" {
  vpc_id            = aws_vpc.user01-vpc.id
  cidr_block        = var.private_subnet_cidr[0]
  availability_zone = var.azs[0]

  tags = {
    Name = "user01-private01"
  }
}

resource "aws_subnet" "user01-private02" {
  vpc_id            = aws_vpc.user01-vpc.id
  cidr_block        = var.private_subnet_cidr[1]
  availability_zone = var.azs[1]

  tags = {
    Name = "user01-private02"
  }
}

    # Argument : 인자값(cidr, tags..) = 사용자 지정
    # Attribute : 속성값(id, 퍼미션..) = Arg 설정으로 만들어지는 것들(직접 지정X)

// AWS_internet_gateway 생성
resource "aws_internet_gateway" "user01-igw" {
  vpc_id = aws_vpc.user01-vpc.id

  tags = {
    Name = "user01-igw"
  }
}

// EIP 생성
resource "aws_eip" "user01-eip" {
  domain = "vpc"    # 이 EIP를 VPC용으로 쓸 거다.
  depends_on = [aws_internet_gateway.user01-igw]
  lifecycle {
    create_before_destroy = false
  }
  tags = {
    Name = "user01-eip"
  }
}

// Nat Gateway 생성 (Public NAT GW)
# (private의 인스턴스가 igw(외부)로 가기 위해서 public에 nat gw 필요)
resource "aws_nat_gateway" "user01-nat-gw" {
  allocation_id = aws_eip.user01-eip.id
  subnet_id     = aws_subnet.user01-public01.id
  
  tags = {
    Name = "user01-nat-gw"
  }
}

// Route table 생성
# (aws_default_route_table : vpc 생성시 기본적으로 자동생성)

resource "aws_default_route_table" "user01-public-rt" {
  default_route_table_id = aws_vpc.user01-vpc.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"    #routing규칙 : local->10.1.0.0./16, 외부(any, 0.0.0.0/0)-> igw 연결
    gateway_id = aws_internet_gateway.user01-igw.id
  }
  tags = {
    Name = "user01-public-rt"
  }
}

//Public subnet과 route table 연결(명시적 서브넷 연결-public01,02 두개 연결)
resource "aws_route_table_association" "user01-public01-rt-assoc" {
  subnet_id = aws_subnet.user01-public01.id
  route_table_id = aws_default_route_table.user01-public-rt.id
}
resource "aws_route_table_association" "user01-public02-rt-assoc" {
  subnet_id = aws_subnet.user01-public02.id
  route_table_id = aws_default_route_table.user01-public-rt.id
}

//Private Router 생성
resource "aws_route_table" "user01-private01-rt" {
  vpc_id =  aws_vpc.user01-vpc.id #default 아니므로 정의필수
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.user01-nat-gw.id
  }
  tags = {
    Name = "user01-private-rt"
  }
}

//Private subnet과 route table 연결
resource "aws_route_table_association" "user01-private01-rt-assoc" {
  subnet_id = aws_subnet.user01-private01.id
  route_table_id = aws_route_table.user01-private01-rt.id
}
resource "aws_route_table_association" "user01-private02-rt-assoc" {
  subnet_id = aws_subnet.user01-private02.id
  route_table_id = aws_route_table.user01-private01-rt.id
}

