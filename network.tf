# Data source for existing VPC
data "aws_vpc" "existing" {
  id = "<VPC_ID>"
}

# Data source for all subnet in VPC
data "aws_subnets" "all" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.existing.id]
  }
}

# Security Group dengan port 22, 80, 443 terbuka
resource "aws_security_group" "web_gis_mapid_sg" {
  name        = "web_gis_mapid_sg"
  description = "Allow SSH, HTTP, and HTTPS (WEB GIS Competition) MAPID"
  vpc_id      = data.aws_vpc.existing.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] #Not secure for production
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "WebAccessSG"
  }
}