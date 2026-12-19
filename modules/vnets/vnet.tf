locals {
  tags = {
    environment = var.env
    managed_by = "${var.prefix}-terraform"
  }

  public_subnet_cidrs = [ "10.0.1.0/24", "10.0.2.0/24" ]
}


resource "azurerm_resource_group" "lab" {

    name = "${var.prefix}-devops-oct-rg"
    location = var.location
    tags = local.tags

    # lifecycle {
    #   create_before_destroy = true
    #   prevent_destroy = false
    #   ignore_changes = [ name ]
      
    # }
}

resource "azurerm_virtual_network" "lab-vnet" {
    name = "${var.prefix}-vnet"
    location = var.location
    resource_group_name = azurerm_resource_group.lab.name
    address_space = [ "10.0.0.0/16" ]

    depends_on = [ azurerm_resource_group.lab ]
    tags = local.tags
  
}

resource "azurerm_subnet" "lab-public-subnet" {
    count = var.isExtraSubnetNeeded ? 2:1
    name = "${var.prefix}-vnet-public-subnet-${count.index}"
    virtual_network_name = azurerm_virtual_network.lab-vnet.name
    resource_group_name = azurerm_resource_group.lab.name
    address_prefixes = [local.public_subnet_cidrs[count.index]]
    default_outbound_access_enabled = true
}

resource "azurerm_route_table" "lab-public-rt" {
    name = "${var.prefix}-vnet-public-route-table"
    location = var.location
    resource_group_name = azurerm_resource_group.lab.name

    route {
        name = "internet"
        address_prefix = "0.0.0.0/0"
        next_hop_type = "Internet"
    }
    
    tags = local.tags
}

resource "azurerm_subnet_route_table_association" "lab-public-association" {
    count = var.isExtraSubnetNeeded ? 2:1
    subnet_id = azurerm_subnet.lab-public-subnet[count.index].id
    route_table_id = azurerm_route_table.lab-public-rt.id
  
}

resource "azurerm_subnet" "lab-private-subnet" {
    name = "${var.prefix}-vnet-private-subnet"
    virtual_network_name = azurerm_virtual_network.lab-vnet.name
    resource_group_name = azurerm_resource_group.lab.name
    address_prefixes = [ "10.0.3.0/24" ]
    default_outbound_access_enabled = false
  
}

resource "azurerm_nat_gateway" "lab-nat-gw" {
    name = "${var.prefix}-vnet-nat-gw"
    location = var.location
    resource_group_name = azurerm_resource_group.lab.name
    tags = local.tags
  
}

resource "azurerm_subnet_nat_gateway_association" "lab-private-subnet-association" {
    subnet_id = azurerm_subnet.lab-private-subnet.id
    nat_gateway_id = azurerm_nat_gateway.lab-nat-gw.id
  
}

resource "azurerm_route_table" "lab-private-rt" {
    name = "${var.prefix}-vnet-private-route-table"
    resource_group_name = azurerm_resource_group.lab.name
    location = var.location

}