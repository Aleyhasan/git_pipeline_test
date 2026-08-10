module "rgs" {
  source = "../landing_zone/rg"

  rgs = {
    rg1 = {
      name     = "rgbanana"
      location = "central india"
    }
  }
}

module "vnets" {
  depends_on = [module.rgs]
  source     = "../landing_zone/vnet"

  vnets = {
    vnet1 = {
      name                = "vnet-banana"
      location            = "central india"
      resource_group_name = "rgbanana"
      address_space       = ["10.0.0.0/16"]
    }
  }

}

module "subnets" {
  depends_on = [module.vnets]
  source     = "../landing_zone/subnet"

  subnets = {
    subnet1 = {
      name                 = "subnet1"
      resource_group_name  = "rgbanana"
      virtual_network_name = "vnet-banana"
      address_prefixes     = ["10.0.1.0/24"]
    }
    subnet2 = {
      name                 = "subnet2"
      resource_group_name  = "rgbanana"
      virtual_network_name = "vnet-banana"
      address_prefixes     = ["10.0.1.0/24"]
    }
  }

}
