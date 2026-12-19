terraform {
    required_providers {
      azurerm = {
        source = "hashicorp/azurerm"
        version = "5.16.0"
      }
    }
}

provider "azurerm" {
  features {
    
  }

  subscription_id = "2572d963-c4f6-4d83-ad81-af9a835700a0"
}

