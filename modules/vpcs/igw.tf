resource "aws_internet_gateway" "this" {
  for_each = { for k, v in var.vpcs : k => v if try(v.internet_gateway_enabled, false) }

  vpc_id = aws_vpc.this[each.key].id

  tags = {
    Name = "${var.name_prefix}-igw-${each.key}-${local.common_suffix}"
  }
}
