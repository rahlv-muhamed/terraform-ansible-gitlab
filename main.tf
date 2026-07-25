module "network" {
  source      = "./modules/network"
  vpc_name    = var.vpc_name
  subnet_name = var.subnet_name
  subnet_cidr = var.subnet_cidr
  region      = var.region
}

module "ip" {
  source = "./modules/ip"
  name   = "static-ip"
  region = var.region
}

module "vm" {
  source       = "./modules/compute"
  vm_name      = var.vm_name
  machine_type = var.machine_type
  network_id   = module.network.network_id
  subnet_id    = module.network.subnet_id
  static_ip    = module.ip.ipv4
  public_key   = var.public_key
  region       = var.region
  zone         = var.zone
}


