# 예제 2: 네트워크 구성
# VPC, Subnet, Security Group 생성

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kakaocloud = {
      source  = "kakaoenterprise/kakaocloud"
      version = "~> 0.1.0"
    }
  }
}

provider "kakaocloud" {
  # 환경 변수로 인증
}

# 로컬 변수
locals {
  project_name = "kakaocloud-network-example"
  environment  = "dev"

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    Example     = "02-network"
  }
}

# VPC 생성
# 실제 리소스 타입은 공식 문서를 참조하세요
# https://kakaoenterprise.github.io/terraform-provider-kakaocloud/

# resource "kakaocloud_vpc" "main" {
#   name        = "${local.project_name}-vpc"
#   cidr_block  = var.vpc_cidr
#   description = "Main VPC for ${local.project_name}"
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-vpc"
#   })
# }

# Public Subnet
# resource "kakaocloud_subnet" "public" {
#   name              = "${local.project_name}-public-subnet"
#   vpc_id            = kakaocloud_vpc.main.id
#   cidr_block        = var.public_subnet_cidr
#   availability_zone = var.availability_zone
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-public-subnet"
#     Type = "public"
#   })
# }

# Private Subnet
# resource "kakaocloud_subnet" "private" {
#   name              = "${local.project_name}-private-subnet"
#   vpc_id            = kakaocloud_vpc.main.id
#   cidr_block        = var.private_subnet_cidr
#   availability_zone = var.availability_zone
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-private-subnet"
#     Type = "private"
#   })
# }

# Security Group - Web Server
# resource "kakaocloud_security_group" "web" {
#   name        = "${local.project_name}-web-sg"
#   description = "Security group for web servers"
#   vpc_id      = kakaocloud_vpc.main.id
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-web-sg"
#   })
# }

# Security Group Rules - Ingress
# resource "kakaocloud_security_group_rule" "web_http" {
#   security_group_id = kakaocloud_security_group.web.id
#   type              = "ingress"
#   protocol          = "tcp"
#   from_port         = 80
#   to_port           = 80
#   cidr_blocks       = ["0.0.0.0/0"]
#   description       = "Allow HTTP from anywhere"
# }

# resource "kakaocloud_security_group_rule" "web_https" {
#   security_group_id = kakaocloud_security_group.web.id
#   type              = "ingress"
#   protocol          = "tcp"
#   from_port         = 443
#   to_port           = 443
#   cidr_blocks       = ["0.0.0.0/0"]
#   description       = "Allow HTTPS from anywhere"
# }

# Security Group Rules - Egress
# resource "kakaocloud_security_group_rule" "web_egress" {
#   security_group_id = kakaocloud_security_group.web.id
#   type              = "egress"
#   protocol          = "-1"
#   from_port         = 0
#   to_port           = 0
#   cidr_blocks       = ["0.0.0.0/0"]
#   description       = "Allow all outbound traffic"
# }
