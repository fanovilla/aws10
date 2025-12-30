# Root module should specify the maximum provider version it is intended to work with,
# to avoid accidental upgrades to incompatible new versions
# See https://developer.hashicorp.com/terraform/language/providers/requirements#best-practices-for-provider-versions
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  required_version = "~> 1.11"
}
