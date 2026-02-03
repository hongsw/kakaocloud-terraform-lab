# 카카오 클라우드 Terraform 실습

카카오 클라우드 인프라를 Terraform으로 관리하는 실습 프로젝트입니다.

## 📋 사전 준비사항

### 1. Terraform 설치 확인
```bash
terraform version
# Terraform v1.5.7 이상 필요 (권장: v1.11.0+)
```

### 2. 카카오 클라우드 자격증명 발급

카카오 클라우드 콘솔에서 Application Credential을 발급받아야 합니다:

1. [카카오 클라우드 콘솔](https://console.kakaocloud.com) 접속
2. IAM 메뉴로 이동
3. Application Credential 생성
4. ID와 Secret 복사

## 🚀 시작하기

### 1. 환경 변수 설정

```bash
# 자격증명 설정
export KAKAOCLOUD_APPLICATION_CREDENTIAL_ID="your-credential-id"
export KAKAOCLOUD_APPLICATION_CREDENTIAL_SECRET="your-credential-secret"
```

또는 `.env` 파일 사용:
```bash
cp .env.example .env
# .env 파일을 편집하여 자격증명 입력
source .env
```

### 2. Terraform 초기화

```bash
terraform init
```

### 3. 실행 계획 확인

```bash
terraform plan
```

### 4. 인프라 배포

```bash
terraform apply
```

### 5. 리소스 정리

```bash
terraform destroy
```

## 📁 프로젝트 구조

```
kakaocloud-terraform-lab/
├── README.md                 # 이 파일
├── .env.example             # 환경변수 템플릿
├── .gitignore               # Git 제외 파일
├── provider.tf              # Provider 설정
├── variables.tf             # 변수 정의
├── terraform.tfvars.example # 변수 값 예제
├── outputs.tf               # 출력 정의
└── examples/                # 예제 디렉토리
    ├── 01-basic/           # 기본 예제
    ├── 02-network/         # 네트워크 예제
    └── 03-compute/         # 컴퓨트 예제
```

## 📖 예제 목록

1. **기본 설정** (`examples/01-basic/`)
   - Provider 설정
   - 기본 리소스 조회

2. **네트워크** (`examples/02-network/`)
   - VPC 생성
   - Subnet 구성
   - Security Group 설정

3. **컴퓨트** (`examples/03-compute/`)
   - Instance 생성
   - Load Balancer 구성

## 🔒 보안 주의사항

- `.env` 파일과 `terraform.tfvars` 파일은 **절대 Git에 커밋하지 마세요**
- 자격증명은 환경 변수로 관리하는 것을 권장합니다
- `.gitignore`에 민감한 파일이 포함되어 있는지 확인하세요

## 📚 참고 문서

- [KakaoCloud Terraform Provider 공식 문서](https://kakaoenterprise.github.io/terraform-provider-kakaocloud/)
- [Terraform Registry](https://registry.terraform.io/providers/kakaoenterprise/kakaocloud/latest/docs)
- [KakaoCloud 기술 문서](https://docs.kakaocloud.com/)

## 🆘 문제 해결

### Terraform 버전 오류
```bash
# Terraform 업그레이드
brew upgrade terraform
```

### Provider 다운로드 실패
```bash
# Provider 캐시 정리 후 재시도
rm -rf .terraform
terraform init
```

### 인증 오류
- 환경 변수가 올바르게 설정되었는지 확인
- 자격증명이 만료되지 않았는지 확인
- IAM 권한이 충분한지 확인
