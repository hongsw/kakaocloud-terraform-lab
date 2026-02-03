# 예제 2: 네트워크 구성

VPC, Subnet, Security Group 등 네트워크 리소스를 생성하는 예제입니다.

## 목표

- VPC 생성 및 관리
- Subnet 구성
- Security Group 설정
- 네트워크 리소스 간 관계 이해

## 리소스

이 예제에서 생성하는 리소스:

- VPC (Virtual Private Cloud)
- Public Subnet
- Private Subnet
- Security Group
- Network ACL (선택사항)

## 사용 방법

### 1. 환경 변수 설정

```bash
cd examples/02-network
source ../../.env
```

### 2. 변수 설정

`terraform.tfvars` 파일을 생성하여 변수 값을 설정하세요:

```hcl
vpc_cidr = "10.0.0.0/16"
public_subnet_cidr = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"
```

### 3. Terraform 실행

```bash
terraform init
terraform plan
terraform apply
```

### 4. 리소스 확인

```bash
terraform show
terraform output
```

### 5. 정리

```bash
terraform destroy
```

## 주의사항

- VPC CIDR 블록은 중복되지 않도록 설정하세요
- Subnet CIDR은 VPC CIDR 범위 내에 있어야 합니다
- Security Group 규칙은 최소 권한 원칙을 따르세요

## 학습 포인트

1. **VPC**: 격리된 네트워크 환경 구성
2. **Subnet**: 네트워크 분할 및 관리
3. **Security Group**: 인스턴스 레벨 방화벽 설정
4. **의존성 관리**: 리소스 간 의존 관계 설정

## 다음 단계

`03-compute` 예제에서 이 네트워크에 인스턴스를 배포해보세요!
