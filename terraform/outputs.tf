output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.networking.public_subnet_ids
}

output "private_subnets" {
  value = module.networking.private_subnet_ids
}

output "instance_public_ip" {
  value = module.ec2.public_ip
}
