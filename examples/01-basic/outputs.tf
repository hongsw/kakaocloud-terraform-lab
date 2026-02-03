# 출력 정의

output "project_info" {
  description = "Project information"
  value = {
    name        = local.project_name
    environment = local.environment
  }
}

output "common_tags" {
  description = "Common tags used in this example"
  value       = local.common_tags
}

# 데이터 소스 출력 예제
# 실제 데이터 소스를 사용하는 경우 주석을 해제하세요

# output "available_regions" {
#   description = "Available KakaoCloud regions"
#   value       = data.kakaocloud_regions.available
# }

# output "availability_zones" {
#   description = "Availability zones in the selected region"
#   value       = data.kakaocloud_availability_zones.available
# }

output "terraform_workspace" {
  description = "Current Terraform workspace"
  value       = terraform.workspace
}
