# 예제 3: 컴퓨트 리소스
# 인스턴스 및 로드 밸런서 생성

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
  project_name = "kakaocloud-compute-example"
  environment  = "dev"

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    Example     = "03-compute"
  }
}

# 기존 네트워크 리소스 참조 (데이터 소스)
# 실제 리소스 타입은 공식 문서를 참조하세요

# data "kakaocloud_vpc" "main" {
#   name = "kakaocloud-network-example-vpc"
# }

# data "kakaocloud_subnet" "public" {
#   name = "kakaocloud-network-example-public-subnet"
# }

# SSH Key Pair 생성
# resource "kakaocloud_key_pair" "main" {
#   name       = var.key_name
#   public_key = file(var.public_key_path)
#
#   tags = merge(local.common_tags, {
#     Name = var.key_name
#   })
# }

# 인스턴스 생성
# resource "kakaocloud_instance" "web" {
#   name              = "${local.project_name}-web-instance"
#   instance_type     = var.instance_type
#   image_id          = var.image_id
#   key_name          = kakaocloud_key_pair.main.name
#   subnet_id         = data.kakaocloud_subnet.public.id
#   security_group_ids = [var.security_group_id]
#
#   # 루트 볼륨 설정
#   root_volume {
#     size = 20
#     type = "SSD"
#   }
#
#   # 사용자 데이터 (초기화 스크립트)
#   user_data = templatefile("${path.module}/user-data.sh", {
#     hostname = "${local.project_name}-web"
#   })
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-web-instance"
#     Role = "web-server"
#   })
# }

# 추가 데이터 볼륨 (선택사항)
# resource "kakaocloud_volume" "data" {
#   name              = "${local.project_name}-data-volume"
#   size              = 50
#   type              = "SSD"
#   availability_zone = var.availability_zone
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-data-volume"
#   })
# }

# 볼륨 연결
# resource "kakaocloud_volume_attachment" "data" {
#   instance_id = kakaocloud_instance.web.id
#   volume_id   = kakaocloud_volume.data.id
#   device_name = "/dev/sdb"
# }

# 로드 밸런서 (선택사항)
# resource "kakaocloud_load_balancer" "web" {
#   name            = "${local.project_name}-web-lb"
#   type            = "application"
#   subnet_ids      = [data.kakaocloud_subnet.public.id]
#   security_groups = [var.security_group_id]
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-web-lb"
#   })
# }

# 타겟 그룹
# resource "kakaocloud_lb_target_group" "web" {
#   name     = "${local.project_name}-web-tg"
#   port     = 80
#   protocol = "HTTP"
#   vpc_id   = data.kakaocloud_vpc.main.id
#
#   health_check {
#     enabled             = true
#     interval            = 30
#     path                = "/"
#     port                = "traffic-port"
#     protocol            = "HTTP"
#     timeout             = 5
#     healthy_threshold   = 2
#     unhealthy_threshold = 2
#   }
#
#   tags = merge(local.common_tags, {
#     Name = "${local.project_name}-web-tg"
#   })
# }

# 타겟 등록
# resource "kakaocloud_lb_target_group_attachment" "web" {
#   target_group_id = kakaocloud_lb_target_group.web.id
#   target_id       = kakaocloud_instance.web.id
#   port            = 80
# }

# 리스너
# resource "kakaocloud_lb_listener" "web" {
#   load_balancer_id = kakaocloud_load_balancer.web.id
#   port             = 80
#   protocol         = "HTTP"
#
#   default_action {
#     type             = "forward"
#     target_group_id  = kakaocloud_lb_target_group.web.id
#   }
# }
