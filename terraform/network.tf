resource "aws_vpc" "techfest_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = { Name = "techfest-vpc", Project = "Lab15-TechFest" }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.techfest_vpc.id
  tags   = { Name = "techfest-igw", Project = "Lab15-TechFest" }
}

data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_subnet" "public" {
  count                   = 2
  vpc_id                  = aws_vpc.techfest_vpc.id
  cidr_block              = "10.0.${count.index + 1}.0/24"
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true
  tags = { Name = "techfest-public-subnet-${count.index + 1}", Project = "Lab15-TechFest" }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.techfest_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = { Name = "techfest-public-rt", Project = "Lab15-TechFest" }
}

resource "aws_route_table_association" "public_assoc" {
  count          = 2
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public_rt.id
}
