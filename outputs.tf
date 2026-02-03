# Terraform 출력 정의

output "project_info" {
  description = "Project information"
  value = {
    name        = var.project_name
    environment = var.environment
    region      = var.region
  }
}

output "terraform_version" {
  description = "Terraform version used"
  value       = "Terraform ${terraform.workspace}"
}

# 리소스가 생성되면 여기에 출력 정보를 추가하세요
# 예시:
# output "instance_id" {
#   description = "Created instance ID"
#   value       = kakaocloud_instance.example.id
# }
