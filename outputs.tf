output "instance_ids" {
  value = module.ec2.instance_ids
}

output "instance_ips" {
  value = module.ec2.public_ips
}
