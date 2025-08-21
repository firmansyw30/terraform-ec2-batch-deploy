variable "ami_id" {
  type    = string
  default = "ami-01d23da707abb0f2f"
}

variable "instance_type" {
  type    = string
  default = "t3.small"
}

variable "vpc_id" {
  type    = string
  default = "vpc-0c561d1c60f78671f"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-3"
}
