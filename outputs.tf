# ====================================================
# Outputs what you see at the end.
#=====================================================

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.alex_vpc_v2.id
}

output "subnet_id" {
  description = "The ID of the Subnet"
  value       = aws_subnet.alex_subnet_public_v2.id
}

output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.alex_ec2_instance_v2.id
}

output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.alex_ec2_instance_v2.public_ip
}

output "instance_public_dns" {
  description = "The public DNS of the EC2 instance"
  value       = aws_instance.alex_ec2_instance_v2.public_dns
}

output "security_group_id" {
  description = "The ID of the Security Group"
  value       = aws_security_group.alex_sg_v2.id
}
output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.alex_igw_v2.id
}

output "route_table_id" {
  description = "The ID of the Route Table"
  value       = aws_route_table.alex_rt_v2.id
}
output "availability_zone" {
  description = "The Availability Zone of the Subnet"
  value       = aws_subnet.alex_subnet_public_v2.availability_zone
}