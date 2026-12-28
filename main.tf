resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-public"
    Tier = "public"
  })
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.internet_gateway_id
}

resource "aws_route_table" "private_app" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-private-app"
    Tier = "private-app"
  })
}

resource "aws_route_table" "isolated_data" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-isolated-data"
    Tier = "isolated-data"
  })
}

# Any subnet without an explicit association inherits local-only routing.
resource "aws_main_route_table_association" "isolated_data" {
  vpc_id         = var.vpc_id
  route_table_id = aws_route_table.isolated_data.id
}

resource "aws_route_table_association" "public" {
  for_each = toset(var.public_subnet_ids)

  route_table_id = aws_route_table.public.id
  subnet_id      = each.value

  depends_on = [aws_main_route_table_association.isolated_data]
}

resource "aws_route_table_association" "private_app" {
  for_each = toset(var.private_app_subnet_ids)

  route_table_id = aws_route_table.private_app.id
  subnet_id      = each.value

  depends_on = [aws_main_route_table_association.isolated_data]
}

resource "aws_route_table_association" "isolated_data" {
  for_each = toset(var.isolated_data_subnet_ids)

  route_table_id = aws_route_table.isolated_data.id
  subnet_id      = each.value

  depends_on = [aws_main_route_table_association.isolated_data]
}
