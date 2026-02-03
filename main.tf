# KakaoCloud 실습 - 메인 설정
# 실제 사용 가능한 리소스로 구성된 예제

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
  # 환경 변수로 인증:
  # KAKAOCLOUD_APPLICATION_CREDENTIAL_ID
  # KAKAOCLOUD_APPLICATION_CREDENTIAL_SECRET
}

# 로컬 변수
locals {
  project_name = var.project_name
  environment  = var.environment
  region       = var.region

  common_tags = merge(var.common_tags, {
    Timestamp = timestamp()
  })
}

# ========================================
# 데이터 소스: 기존 리소스 조회
# ========================================

# 사용 가능한 인스턴스 타입 조회
data "kakaocloud_instance_flavors" "available" {}

# 사용 가능한 이미지 조회
data "kakaocloud_images" "available" {}

# 사용 가능한 VPC 조회
data "kakaocloud_vpcs" "existing" {}

# 사용 가능한 K8s 버전 조회
data "kakaocloud_kubernetes_engine_versions" "available" {}

# ========================================
# 출력: 조회한 정보 출력
# ========================================

output "available_instance_flavors" {
  description = "사용 가능한 인스턴스 타입 목록"
  value = {
    count   = length(data.kakaocloud_instance_flavors.available.instance_flavors)
    flavors = [for f in data.kakaocloud_instance_flavors.available.instance_flavors : f.name]
  }
}

output "available_images_count" {
  description = "사용 가능한 이미지 개수"
  value       = length(data.kakaocloud_images.available.images)
}

output "existing_vpcs_count" {
  description = "기존 VPC 개수"
  value       = length(data.kakaocloud_vpcs.existing.vpcs)
}

output "k8s_versions" {
  description = "사용 가능한 Kubernetes 버전"
  value       = data.kakaocloud_kubernetes_engine_versions.available.versions
}

output "project_summary" {
  description = "프로젝트 정보 요약"
  value = {
    name        = local.project_name
    environment = local.environment
    region      = local.region
  }
}
