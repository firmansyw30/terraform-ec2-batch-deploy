locals {
  instance_names = [
    "JatimMamba", "LokaVata", "GI-HUN", "SmartPeople", "Bear Cyber Hunt",
    "Penyelump Handal", "GeoProps", "PROPIX", "Geostate", "PATEM-UPN",
    "Prismapro", "Demi2SKS", "GeoMaster", "Master Spark", "GFRIEN",
    "Edgize", "GeoPlan.JSON", "Doa Bapak", "Doa Ibu", "GGNT",
    "MfSF", "Manoots", "Capy Capy", "El Nino La Nina", "BlueMatrix",
    "WOI", "Ghats", "Geoblastify", "EAST", "OkeGas"
  ]
}

module "network" {
  source = "./modules/network"
  vpc_id = "<VPC_ID>"
}

module "keypair" {
  source         = "./modules/keypair"
  instance_names = local.instance_names
}

module "ec2" {
  source            = "./modules/ec2"
  instance_names    = local.instance_names
  ami_id            = "<AMI_ID>"
  instance_type     = "<INSTANCE_TYPE>"
  subnet_ids        = module.network.subnet_ids
  security_group_id = module.network.security_group_id
}
