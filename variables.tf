# 카카오 클라우드 자격증명 변수
# 환경 변수를 사용하는 것을 권장하지만, 필요시 변수로 관리할 수 있습니다

variable "kakaocloud_credential_id" {
  description = "KakaoCloud Application Credential ID"
  type        = string
  default     = ""
  sensitive   = true
}

variable "kakaocloud_credential_secret" {
  description = "KakaoCloud Application Credential Secret"
  type        = string
  default     = ""
  sensitive   = true
}

# 리전 설정
variable "region" {
  description = "KakaoCloud region to deploy resources"
  type        = string
  default     = "kr-central-2"
}

# 프로젝트 정보
variable "project_name" {
  description = "Project name for resource tagging"
  type        = string
  default     = "terraform-lab"
}

variable "environment" {
  description = "Environment (dev, staging, prod)"
  type        = string
  default     = "dev"
}

# 공통 태그
variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
    Project   = "kakaocloud-lab"
  }
}
