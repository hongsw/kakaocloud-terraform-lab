# 네트워크 리소스 출력

output "project_info" {
  description = "Project information"
  value = {
    name        = local.project_name
    environment = local.environment
  }
}

# VPC 정보
# output "vpc_id" {
#   description = "ID of the VPC"
#   value       = kakaocloud_vpc.main.id
# }

# output "vpc_cidr" {
#   description = "CIDR block of the VPC"
#   value       = kakaocloud_vpc.main.cidr_block
# }

# Subnet 정보
# output "public_subnet_id" {
#   description = "ID of the public subnet"
#   value       = kakaocloud_subnet.public.id
# }

# output "private_subnet_id" {
#   description = "ID of the private subnet"
#   value       = kakaocloud_subnet.private.id
# }

# Security Group 정보
# output "web_security_group_id" {
#   description = "ID of the web security group"
#   value       = kakaocloud_security_group.web.id
# }

output "network_summary" {
  description = "Summary of network configuration"
  value = {
    vpc_cidr            = var.vpc_cidr
    public_subnet_cidr  = var.public_subnet_cidr
    private_subnet_cidr = var.private_subnet_cidr
    availability_zone   = var.availability_zone
  }
}
