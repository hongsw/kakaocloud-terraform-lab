# 예제 1: 기본 데이터 소스 조회
# KakaoCloud의 사용 가능한 리소스 정보를 조회합니다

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
  project_name = "kakaocloud-basic-example"
  environment  = "dev"
}

# ========================================
# 데이터 소스: 사용 가능한 리소스 조회
# ========================================

# 인스턴스 타입 목록
data "kakaocloud_instance_flavors" "all" {}

# 이미지 목록
data "kakaocloud_images" "all" {}

# 볼륨 타입 목록
data "kakaocloud_volume_type" "standard" {
  name = "standard"
}

# 기존 VPC 목록
data "kakaocloud_vpcs" "existing" {}

# 기존 서브넷 목록
data "kakaocloud_subnets" "existing" {}

# ========================================
# 출력
# ========================================

output "instance_flavors" {
  description = "사용 가능한 인스턴스 타입"
  value = {
    total = length(data.kakaocloud_instance_flavors.all.instance_flavors)
    list  = slice(
      [for f in data.kakaocloud_instance_flavors.all.instance_flavors : {
        name   = f.name
        vcpus  = f.vcpus
        ram_mb = f.ram
      }],
      0,
      min(5, length(data.kakaocloud_instance_flavors.all.instance_flavors))
    )
  }
}

output "images_summary" {
  description = "사용 가능한 이미지 요약"
  value = {
    total_count = length(data.kakaocloud_images.all.images)
    sample = slice(
      [for img in data.kakaocloud_images.all.images : {
        name   = img.name
        status = img.status
      }],
      0,
      min(3, length(data.kakaocloud_images.all.images))
    )
  }
}

output "volume_type_info" {
  description = "볼륨 타입 정보"
  value = {
    name        = data.kakaocloud_volume_type.standard.name
    description = data.kakaocloud_volume_type.standard.description
  }
}

output "network_summary" {
  description = "네트워크 리소스 요약"
  value = {
    vpc_count    = length(data.kakaocloud_vpcs.existing.vpcs)
    subnet_count = length(data.kakaocloud_subnets.existing.subnets)
  }
}

output "environment_info" {
  description = "환경 정보"
  value = {
    project     = local.project_name
    environment = local.environment
    terraform   = "✅ 정상 작동"
  }
}
