resource "aws_subnet" "public" {
  for_each = toset(var.public_subnets)
  vpc_id                  = var.vpc_id
  cidr_block              = each.key
  map_public_ip_on_launch = true
  availability_zone       = element(var.azs, index(var.public_subnets, each.key))
  tags = { Name = "public-${each.key}" }
}

resource "aws_subnet" "private" {
  for_each = toset(var.private_subnets)
  vpc_id            = var.vpc_id
  cidr_block        = each.key
  availability_zone = element(var.azs, index(var.private_subnets, each.key))
  tags = { Name = "private-${each.key}" }
}

resource "aws_route_table" "public" {
  vpc_id = var.vpc_id
   tags = {
    Name = "${var.vpc_name}-public-rt"
  }
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.igw_id
}

resource "aws_route_table_association" "public_assoc" {
  for_each      = aws_subnet.public
  subnet_id     = each.value.id
  route_table_id = aws_route_table.public.id
}
