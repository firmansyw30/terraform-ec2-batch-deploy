output "keypair_names" {
  value = [for k in aws_key_pair.this : k.key_name]
}
