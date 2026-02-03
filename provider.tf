# KakaoCloud Provider 설정
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kakaocloud = {
      source  = "kakaoenterprise/kakaocloud"
      version = "~> 0.1.0"
    }
  }
}

# Provider 설정
# 인증은 환경 변수를 사용하는 것을 권장합니다:
# - KAKAOCLOUD_APPLICATION_CREDENTIAL_ID
# - KAKAOCLOUD_APPLICATION_CREDENTIAL_SECRET
provider "kakaocloud" {
  # 환경 변수를 사용하지 않는 경우 아래 주석을 해제하고 값을 입력하세요
  # (보안상 권장하지 않음 - 환경 변수 사용 권장)

  # application_credential_id     = var.kakaocloud_credential_id
  # application_credential_secret = var.kakaocloud_credential_secret
}
