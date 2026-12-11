output "vpc_id" {
  description = "Created VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Created public subnet ID"
  value       = module.network.public_subnet_id
}

output "ec2_instance_id" {
  description = "Created EC2 instance ID"
  value       = module.compute.instance_id
}

output "application_public_ip" {
  description = "Public IP address of the deployed application"
  value       = module.compute.public_ip
}

output "application_url" {
  description = "URL of the deployed application"
  value       = "http://${module.compute.public_ip}"
}
