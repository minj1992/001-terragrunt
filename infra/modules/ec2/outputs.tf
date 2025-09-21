output "instance_ip" {
  value = aws_instance.APP001-WEB.public_ip
}

output "instance_id" {
  value = aws_instance.APP001-WEB.id
}

output "public_dns" {
  value = aws_instance.APP001-WEB.public_dns
}

output "key_name" {
  value = aws_key_pair.app001-key-r.key_name
}
