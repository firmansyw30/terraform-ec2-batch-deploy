resource "aws_instance" "this" {
  count = length(var.instance_names)

  ami                         = var.ami_id
  instance_type               = var.instance_type
  key_name                    = "${var.instance_names[count.index]}-keypair"
  subnet_id                   = var.subnet_ids[count.index % length(var.subnet_ids)]
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = true

  tags = {
    Name = var.instance_names[count.index]
  }
}
