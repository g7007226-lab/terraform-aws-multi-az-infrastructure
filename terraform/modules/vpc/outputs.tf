output "vpc_id" {
  value = aws_vpc.karun-vpc.id
}

output "igw_id" {
  value = aws_internet_gateway.karun-igw.id
}

