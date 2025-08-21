# Generate unique SSH key pairs
resource "tls_private_key" "generate_mapid_webgis_keypair" {
  count = length(local.instance_names)

  algorithm = "RSA"
  rsa_bits  = 4096
}

# Save each private key to a file (for download)
resource "local_file" "mapid_webgis_keypair" {
  count = length(local.instance_names)

  content         = tls_private_key.generate_mapid_webgis_keypair[count.index].private_key_openssh
  filename        = "${local.instance_names[count.index]}-keypair.pem" # Format: JatimMamba-keypair.pem
  file_permission = "0600"
}

# Upload public keys to AWS
resource "aws_key_pair" "upload_mapid_webgis_keypair" {
  count = length(local.instance_names)

  key_name   = "${local.instance_names[count.index]}-keypair" # Format: JatimMamba-keypair
  public_key = tls_private_key.generate_mapid_webgis_keypair[count.index].public_key_openssh
}