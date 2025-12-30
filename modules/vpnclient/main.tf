# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ec2_client_vpn_endpoint#example-usage
resource "aws_ec2_client_vpn_endpoint" "vpn" {
  server_certificate_arn = var.vpn_client_config.server_certificate_arn
  client_cidr_block      = "10.0.0.0/16"

  authentication_options {
    type                       = "certificate-authentication"
    root_certificate_chain_arn = var.vpn_client_config.root_certificate_chain_arn
  }

  split_tunnel = true
  transport_protocol = "tcp"

  connection_log_options {
    enabled               = true
    cloudwatch_log_group  = aws_cloudwatch_log_group.vpn.name
    cloudwatch_log_stream = aws_cloudwatch_log_stream.vpn.name
  }

  tags = {
    Name = "${var.name_prefix}-vpn-endpoint-${local.common_suffix}"
  }
}

resource "aws_cloudwatch_log_group" "vpn" {
  name              = "/aws/vpn/${var.name_prefix}-vpn_endpoint"
  retention_in_days = 14

  tags = {
    Name = "${var.name_prefix}-loggroup-vpn-${local.common_suffix}"
  }
}

resource "aws_cloudwatch_log_stream" "vpn" {
  name           = "${var.name_prefix}-logstream-vpn-${local.common_suffix}"
  log_group_name = aws_cloudwatch_log_group.vpn.name
}

resource "aws_ec2_client_vpn_network_association" "vpn" {
  for_each = toset(try(var.vpn_client_config.subnet_ids, []))

  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.vpn.id
  subnet_id              = each.key
}

resource "aws_ec2_client_vpn_authorization_rule" "vpn" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.vpn.id
  target_network_cidr    = var.vpn_client_config.target_network_cidr
  authorize_all_groups   = true
}
