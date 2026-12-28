resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.lab.id
  cidr_block = "10.50.1.0/24"
  tags       = { Name = "tf-aws-lab-private" }
}
