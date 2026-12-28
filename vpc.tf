resource "aws_vpc" "lab" {
  cidr_block = "10.50.0.0/16"
  tags       = { Name = "tf-aws-lab" }
}
