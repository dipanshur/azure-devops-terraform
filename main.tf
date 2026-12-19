module "vnet1" {
    source = "./modules/vnets"


    location = "centralindia"
    prefix = "tflab1"
    env = "development"
    isExtraSubnetNeeded = true

  
}

module "vnet2" {
    source = "./modules/vnets"

    location = "centralindia"
    prefix = "tflab2"
    env = "test"
    isExtraSubnetNeeded = false
  
}