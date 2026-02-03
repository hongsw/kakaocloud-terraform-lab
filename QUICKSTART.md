# 빠른 시작 가이드

카카오 클라우드 Terraform 실습을 5분 안에 시작하는 가이드입니다.

## 1단계: 자격증명 발급 (5분)

### 카카오 클라우드 콘솔 접속

1. [카카오 클라우드 콘솔](https://console.kakaocloud.com)에 로그인
2. 좌측 메뉴에서 **IAM** 선택
3. **Application Credential** 메뉴 클릭
4. **Credential 생성** 버튼 클릭

### Credential 정보 저장

생성된 Credential 정보를 안전한 곳에 저장하세요:
- **Credential ID**: `xxxx-xxxx-xxxx-xxxx`
- **Credential Secret**: `xxxxxxxxxxxxxxxx`

⚠️ **중요**: Secret은 생성 시 한 번만 표시됩니다!

## 2단계: 환경 설정 (2분)

### 환경 변수 파일 생성

```bash
# 프로젝트 디렉토리로 이동
cd kakaocloud-terraform-lab

# 환경 변수 파일 생성
cp .env.example .env

# .env 파일 편집 (vim, nano, 또는 VSCode 사용)
vim .env
```

### 자격증명 입력

`.env` 파일에 발급받은 자격증명을 입력:

```bash
export KAKAOCLOUD_APPLICATION_CREDENTIAL_ID="your-credential-id-here"
export KAKAOCLOUD_APPLICATION_CREDENTIAL_SECRET="your-credential-secret-here"
```

### 환경 변수 로드

```bash
source .env
```

### 확인

```bash
echo $KAKAOCLOUD_APPLICATION_CREDENTIAL_ID
# 출력: your-credential-id-here
```

## 3단계: 첫 번째 예제 실행 (3분)

### 기본 예제 실행

```bash
# 예제 디렉토리로 이동
cd examples/01-basic

# Terraform 초기화
terraform init

# 실행 계획 확인
terraform plan

# 적용 (리소스가 주석 처리되어 있어 실제로는 아무것도 생성되지 않음)
terraform apply
```

### 예상 출력

```
Apply complete! Resources: 0 added, 0 changed, 0 destroyed.

Outputs:

common_tags = {
  "Example" = "01-basic"
  "ManagedBy" = "Terraform"
  "Project" = "kakaocloud-basic-example"
}
project_info = {
  "environment" = "dev"
  "name" = "kakaocloud-basic-example"
}
```

## 4단계: 다음 단계

### 공식 문서 확인

실제 리소스를 생성하려면 공식 문서를 참조하세요:

1. **Provider 문서**: https://kakaoenterprise.github.io/terraform-provider-kakaocloud/
2. **사용 가능한 리소스 확인**
3. **예제 코드 수정**

### 예제 파일 수정

예제 파일의 주석을 해제하고 실제 리소스를 생성:

```terraform
# 예: examples/02-network/main.tf
resource "kakaocloud_vpc" "main" {
  name        = "${local.project_name}-vpc"
  cidr_block  = var.vpc_cidr
  # ...
}
```

### 리소스 생성 테스트

```bash
cd examples/02-network
terraform init
terraform plan
terraform apply
```

## 5단계: 정리

### 생성한 리소스 삭제

```bash
# 현재 예제 디렉토리에서
terraform destroy

# 확인 메시지가 나오면 'yes' 입력
```

### 모든 예제 정리

```bash
# 루트 디렉토리로 이동
cd ../..

# 각 예제 디렉토리에서 destroy 실행
for dir in examples/*/; do
  (cd "$dir" && terraform destroy -auto-approve)
done
```

## 문제 해결

### Credential 인증 오류

```bash
# 환경 변수 확인
env | grep KAKAOCLOUD

# .env 파일 다시 로드
source .env
```

### Provider 다운로드 실패

```bash
# Terraform 캐시 정리
rm -rf .terraform
rm -f .terraform.lock.hcl

# 다시 초기화
terraform init
```

### Terraform 버전 문제

```bash
# 현재 버전 확인
terraform version

# Homebrew로 업그레이드
brew upgrade terraform
```

## 추가 리소스

- 📖 [상세 README](README.md)
- 🌐 [KakaoCloud Terraform Provider](https://kakaoenterprise.github.io/terraform-provider-kakaocloud/)
- 📚 [KakaoCloud 기술 문서](https://docs.kakaocloud.com/)
- 🔧 [Terraform Registry](https://registry.terraform.io/providers/kakaoenterprise/kakaocloud/latest/docs)

## 다음 학습 경로

1. ✅ 기본 설정 완료
2. 📚 [예제 01: 기본 설정](examples/01-basic/README.md)
3. 🌐 [예제 02: 네트워크 구성](examples/02-network/README.md)
4. 💻 [예제 03: 컴퓨트 리소스](examples/03-compute/README.md)
5. 🚀 실전 프로젝트 진행

---

**즐거운 학습 되세요!** 🎉
