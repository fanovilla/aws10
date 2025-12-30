# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc
resource "aws_vpc" "this" {
  for_each = var.vpcs

  cidr_block           = each.value.cidr_block
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name  = "${var.name_prefix}-vpc-${each.key}-${local.common_suffix}"
    alias = each.key
  }
}


locals {
  subnets_list = flatten([
    for vpc_key, vpc in var.vpcs : [
      for s in vpc.subnets : [
        {
          vpc_key      = vpc_key
          subnet_group = s.subnet_group
          cidr_block   = s.cidr_block
          az_suffix    = s.az_suffix
        }
      ]
    ]
  ])

  subnets_map = {
    for s in local.subnets_list : "${s.vpc_key}.${s.subnet_group}_${s.az_suffix}" => s
  }
}

resource "aws_subnet" "private" {
  for_each = local.subnets_map

  vpc_id            = aws_vpc.this[each.value.vpc_key].id
  cidr_block        = each.value.cidr_block
  availability_zone = "${var.region}${each.value.az_suffix}"

  tags = {
    Name         = "${var.name_prefix}-subnet-${each.key}-${local.common_suffix}"
    subnet-group = each.value.subnet_group
    alias        = each.key
  }
}
