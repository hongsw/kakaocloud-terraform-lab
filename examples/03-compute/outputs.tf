# 컴퓨트 리소스 출력

output "project_info" {
  description = "Project information"
  value = {
    name        = local.project_name
    environment = local.environment
  }
}

# 인스턴스 정보
# output "instance_id" {
#   description = "ID of the created instance"
#   value       = kakaocloud_instance.web.id
# }

# output "instance_public_ip" {
#   description = "Public IP address of the instance"
#   value       = kakaocloud_instance.web.public_ip
# }

# output "instance_private_ip" {
#   description = "Private IP address of the instance"
#   value       = kakaocloud_instance.web.private_ip
# }

# SSH 접속 정보
# output "ssh_connection" {
#   description = "SSH connection command"
#   value       = "ssh -i ~/.ssh/kakaocloud_key ubuntu@${kakaocloud_instance.web.public_ip}"
# }

# 로드 밸런서 정보
# output "load_balancer_dns" {
#   description = "DNS name of the load balancer"
#   value       = kakaocloud_load_balancer.web.dns_name
# }

# output "load_balancer_endpoint" {
#   description = "Load balancer endpoint URL"
#   value       = "http://${kakaocloud_load_balancer.web.dns_name}"
# }

output "instance_configuration" {
  description = "Instance configuration summary"
  value = {
    instance_type    = var.instance_type
    key_name         = var.key_name
    root_volume_size = var.root_volume_size
    root_volume_type = var.root_volume_type
  }
}
