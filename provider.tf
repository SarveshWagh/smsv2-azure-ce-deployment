terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
    volterra = {
      source  = "volterraedge/volterra"
      version = ">= 0.11.0"
    }
  }
}

provider "azurerm" {
  features {
    # resource_group {
    #   prevent_deletion_if_contains_resources = false
    # }
  }
  resource_provider_registrations = "none"
  subscription_id                 = "****"
  client_id                       = "****"
  client_secret                   = "****"
  tenant_id                       = "****"
}

provider "volterra" {
  api_p12_file = var.api_p12_file
  url          = var.api_url
}
