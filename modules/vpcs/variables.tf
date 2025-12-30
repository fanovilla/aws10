variable "name_prefix" {
  description = "Prefix used for naming resources"
  type        = string
}

variable "environment" {
  description = "Environment type (inf, np, prod)"
  type        = string
}

variable "region" {
  description = "Region (ap-southeast-2, us-east-1, etc)"
  type        = string
}

variable "location" {
  description = "Location for naming, region id (aps2, use1) or global"
  type        = string
}

variable "vpcs" {
  description = "Config map that defines VPCs and subnet groups"
  type        = map(any)
  default     = {}
}
