resource "tls_private_key" "this" {
  count = length(var.instance_names)

  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "pem_file" {
  count = length(var.instance_names)

  content         = tls_private_key.this[count.index].private_key_openssh
  filename        = "${var.instance_names[count.index]}-keypair.pem"
  file_permission = "0600"
}

resource "aws_key_pair" "this" {
  count = length(var.instance_names)

  key_name   = "${var.instance_names[count.index]}-keypair"
  public_key = tls_private_key.this[count.index].public_key_openssh
}
