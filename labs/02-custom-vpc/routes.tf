resource "aws_route_table" "public" {
  vpc_id = aws_vpc.custom_vpc.id
  tags = {
    Name = "tf-public-route"
  }
}
resource "aws_route" "default_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}
resource "aws_route_table_association" "public_subnet" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public_subnet.id
}