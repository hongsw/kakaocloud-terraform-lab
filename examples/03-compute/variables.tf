# 컴퓨트 리소스 변수 정의

variable "instance_type" {
  description = "Instance type (e.g., t1.small, t1.medium, t1.large)"
  type        = string
  default     = "t1.medium"
}

variable "image_id" {
  description = "ID of the image to use for the instance"
  type        = string
  default     = ""  # 실제 이미지 ID로 변경 필요
}

variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
  default     = "kakaocloud-keypair"
}

variable "public_key_path" {
  description = "Path to the SSH public key file"
  type        = string
  default     = "~/.ssh/kakaocloud_key.pub"
}

variable "security_group_id" {
  description = "ID of the security group to attach to the instance"
  type        = string
  default     = ""  # 02-network 예제에서 생성한 보안 그룹 ID
}

variable "availability_zone" {
  description = "Availability zone for the instance"
  type        = string
  default     = "kr-central-2a"
}

variable "root_volume_size" {
  description = "Size of the root volume in GB"
  type        = number
  default     = 20
}

variable "root_volume_type" {
  description = "Type of the root volume (SSD, HDD)"
  type        = string
  default     = "SSD"
}

variable "enable_monitoring" {
  description = "Enable detailed monitoring"
  type        = bool
  default     = false
}

variable "enable_public_ip" {
  description = "Associate a public IP address"
  type        = bool
  default     = true
}
