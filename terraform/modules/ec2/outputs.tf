output "instance_id" {
  value = aws_instance.prod-server1.id
}

output "public_ip" {
  value = aws_instance.prod-server1.public_ip
}