locals {
}

module "workload_vpcs" {
  source = "../../../../modules/vpcs"

  name_prefix = "aws10"
  environment = "np"
  region      = "us-east-1"
  location    = "use1"

  vpcs = {
    wl1 = { # workload 1
      cidr_block = "10.2.0.0/20"
      subnets    = csvdecode(replace(file("subnets_wl1.csv"), " ", ""))

      internet_gateway_enabled = true
      # subnet_group_properties = {
      #   democompute = {}
      #   demodata    = {}
      # }
    }
  }


}


resource "aws_vpc_endpoint" "ptfe_service" {
  vpc_id            = var.vpc_id
  service_name      = var.ptfe_service
  vpc_endpoint_type = "Interface"

  security_group_ids = [
    aws_security_group.ptfe_service.id,
  ]

  subnet_ids          = [local.subnet_ids]
  private_dns_enabled = false
}