output "subnet_ids" {
  value = data.aws_subnets.all.ids
}

output "security_group_id" {
  value = aws_security_group.web_gis_sg.id
}
output "security_group_name" {
  value = aws_security_group.web_gis_sg.name
}