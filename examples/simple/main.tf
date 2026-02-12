terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

resource "azurerm_resource_group" "example" {
  name     = "example-frontdoor-rg"
  location = "West Europe"
}

resource "random_id" "suffix" {
  byte_length = 4
}

module "frontdoor" {
  source              = "../../azure-frontdoor"
  resource_group_name = azurerm_resource_group.example.name
  profile_name        = "example-fd-${random_id.suffix.hex}"
  endpoint_name       = "example-endpoint-${random_id.suffix.hex}"
  origin_group_name   = "example-origin-group"
  origin_name         = "example-origin"
  origin_host_name    = "www.contoso.com"
  route_name          = "example-route"

  tags = {
    Environment = "Dev"
  }
}

output "frontdoor_endpoint" {
  value = module.frontdoor.frontdoor_endpoint_host_name
}
