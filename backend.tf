terraform {
  backend "azurerm" {

    container_name = "tfstate"
    key = "vm-lab/terraform.tfstate"
    use_azuread_auth = true
    use_cli = true
    storage_account_name = "terraformdevopstfstate"
    
  }
}

