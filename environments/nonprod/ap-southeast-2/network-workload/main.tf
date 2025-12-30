locals {
}

module "workload_vpcs" {
  source = "../../../../modules/vpcs"

  name_prefix = "aws10"
  environment = "np"
  region      = "ap-southeast-2"
  location    = "apse2"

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

# https://developer.konghq.com/gateway-manager/aws-private-link/
# resource "aws_vpc_endpoint" "konghq_ap" {
#   vpc_id            = "vpc-081807b53e63f4c46"
#   service_name      = "com.amazonaws.vpce.ap-southeast-2.vpce-svc-055ba6ff5a3f551c9"
#   vpc_endpoint_type = "Interface"
#
#   # security_group_ids = [
#   #   aws_security_group.ptfe_service.id,
#   # ]
#
#   subnet_ids          = ["subnet-0856372c7f66f3e6b"]
#   private_dns_enabled = true
# }
#
# output "konghq_ap" {
#   value = aws_vpc_endpoint.konghq_ap
# }
#
# output "route53_zone" {
#   value = data.aws_route53_zone.konghq_ap
# }
#
# data "aws_route53_zone" "konghq_ap" {
#   zone_id = "Z0072581GWOE2DTSMBXS"
# }