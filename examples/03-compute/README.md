# 예제 3: 컴퓨트 리소스

인스턴스(VM)와 로드 밸런서를 생성하는 예제입니다.

## 목표

- 가상 머신 인스턴스 생성
- 인스턴스 타입 및 이미지 선택
- 로드 밸런서 구성
- 인스턴스와 네트워크 연결

## 리소스

이 예제에서 생성하는 리소스:

- Instance (Virtual Machine)
- Key Pair
- Load Balancer (선택사항)
- Target Group (선택사항)

## 사전 준비

이 예제는 `02-network` 예제에서 생성한 네트워크 리소스를 사용합니다.
먼저 `02-network` 예제를 실행하거나, 기존 VPC/Subnet ID를 사용하세요.

## 사용 방법

### 1. SSH 키 페어 생성

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/kakaocloud_key -N ""
```

### 2. 환경 변수 설정

```bash
cd examples/03-compute
source ../../.env
```

### 3. 변수 설정

`terraform.tfvars` 파일 생성:

```hcl
instance_type = "t1.medium"
key_name = "my-keypair"
public_key_path = "~/.ssh/kakaocloud_key.pub"
```

### 4. Terraform 실행

```bash
terraform init
terraform plan
terraform apply
```

### 5. 인스턴스 접속

```bash
# 인스턴스 IP 확인
terraform output instance_public_ip

# SSH 접속
ssh -i ~/.ssh/kakaocloud_key ubuntu@<instance_ip>
```

### 6. 정리

```bash
terraform destroy
```

## 주의사항

- 인스턴스 타입에 따라 비용이 발생합니다
- SSH 키는 안전하게 보관하세요
- 사용하지 않는 인스턴스는 반드시 삭제하세요
- Security Group 설정을 확인하여 필요한 포트만 개방하세요

## 학습 포인트

1. **인스턴스 생성**: VM 생성 및 설정
2. **키 페어**: SSH 접근 관리
3. **로드 밸런서**: 트래픽 분산 및 고가용성
4. **리소스 참조**: 다른 리소스의 ID 참조 방법

## 고급 주제

- Auto Scaling Group 구성
- 여러 가용 영역에 인스턴스 분산
- 사용자 데이터(User Data)를 통한 초기화
- 로드 밸런서 헬스 체크 설정
