variable "instance_names" {
  description = "List nama instance yang akan dibuat"
  type        = list(string)
}

variable "ami_id" {
  description = "AMI ID untuk instance"
  type        = string
}

variable "instance_type" {
  description = "Tipe instance EC2"
  type        = string
}

variable "subnet_ids" {
  description = "Daftar subnet id"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group id untuk EC2"
  type        = string
}
