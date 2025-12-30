# Each module must declare its own [provider requirements](https://developer.hashicorp.com/terraform/language/providers/requirements).
# Each module should at least declare the minimum provider version it is known to work with, using the >= version constraint syntax
# See https://developer.hashicorp.com/terraform/language/providers/requirements#best-practices-for-provider-versions
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
  required_version = ">= 1.11"
}
