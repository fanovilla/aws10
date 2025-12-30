data "aws_subnets" "vpnendpoint" {
  filter {
    name   = "tag:subnet-group"
    values = ["vpnendpoint"]
  }
}

module "vpnclient" {
  source = "../../../../modules/vpnclient"

  name_prefix = "aws10"
  environment = "np"
  region      = "us-east-1"
  location    = "use1"

  vpn_client_config = {
    server_certificate_arn     = var.server_certificate_arn
    client_cidr_block          = "10.0.0.0/16"
    root_certificate_chain_arn = var.root_certificate_chain_arn

    # subnet_ids = data.aws_subnets.vpnendpoint.ids
    target_network_cidr = "10.2.0.0/20"
  }
}

