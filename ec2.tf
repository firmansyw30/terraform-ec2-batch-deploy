# List nama instance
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

# Create EC2 instances dengan:
# - Nama sesuai list
# - Key pair unik per instance
# - Distribusi merata di semua subnet
resource "aws_instance" "webgis_server" {
  count = length(local.instance_names) # List following name

  ami                    = "<AMI_ID>"
  instance_type          = "<INSTANCE_TYPE>"
  key_name               = "${local.instance_names[count.index]}-keypair"                   # Keypair name following instance name
  subnet_id              = data.aws_subnets.all.ids[count.index % length(data.aws_subnets.all.ids)] # Rotate subnet
  vpc_security_group_ids = [aws_security_group.web_gis_mapid_sg.id] # Using existing security group
  associate_public_ip_address = true # Open Public Access

  tags = {
    Name = local.instance_names[count.index]
  }
}