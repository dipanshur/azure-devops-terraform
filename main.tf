module "vnet1" {
  source = "./modules/vnets"


  location            = "centralindia"
  prefix              = "tflab1"
  env                 = "development"
  isExtraSubnetNeeded = true

  inbound_rules = {
    http = {
      name                   = "Allow-HTTP"
      access                 = "Allow"
      source_address_prefix  = "*"
      destination_port_range = "80"
      protocol               = "Tcp"
      priority               = 110
    }
  }

}

module "vnet2" {
  source = "./modules/vnets"

  location            = "centralindia"
  prefix              = "tflab2"
  env                 = "test"
  isExtraSubnetNeeded = false

  inbound_rules = {
    http = {
      name                   = "Allow-HTTP"
      access                 = "Allow"
      source_address_prefix  = "*"
      destination_port_range = "80"
      protocol               = "Tcp"
      priority               = 110
    }
    mysql = {
      name                   = "Allow-MySQL"
      access                 = "Allow"
      source_address_prefix  = "*"
      destination_port_range = "1433"
      priority               = 120
      protocol               = "Tcp"
    }
  }

}
