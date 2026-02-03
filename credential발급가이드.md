# 카카오 클라우드 Application Credential 발급 가이드

## 🔐 자격증명 발급 단계

### 1단계: 카카오 클라우드 콘솔 접속

```
URL: https://console.kakaocloud.com
```

1. 웹 브라우저 열기
2. 위 URL 접속
3. 카카오 계정으로 로그인

### 2단계: IAM 메뉴 접속

1. 좌측 네비게이션 메뉴에서 **"IAM"** 클릭
2. 또는 상단 검색창에 "IAM" 입력

### 3단계: Application Credential 메뉴

1. IAM 하위 메뉴에서 **"Application Credential"** 선택
2. 기존 Credential 목록이 표시됨

### 4단계: 새 Credential 생성

1. **"Credential 생성"** 또는 **"+ 생성"** 버튼 클릭
2. 생성 폼이 나타남

### 5단계: 정보 입력

다음 정보를 입력:

- **이름**: terraform-lab (또는 원하는 이름)
- **설명**: Terraform 실습용 credential (선택사항)
- **유효기간**: 설정 (또는 무제한)
- **권한**: 필요한 권한 선택
  - Compute (인스턴스 관리)
  - Network (VPC, 서브넷 관리)
  - Load Balancer
  - Kubernetes Engine (선택)

### 6단계: Credential 생성 및 복사

1. **"생성"** 버튼 클릭
2. 생성 완료 팝업이 나타남
3. **중요**: 다음 정보를 복사 (한 번만 표시됨!)

```
Application Credential ID: xxxx-xxxx-xxxx-xxxx
Application Credential Secret: xxxxxxxxxxxxxxxx
```

⚠️ **주의**: Secret은 생성 시 한 번만 표시됩니다!
**반드시 안전한 곳에 저장하세요!**

### 7단계: .env 파일에 입력

```bash
# 터미널에서 실행
vim .env

# 또는
code .env
```

파일 내용:
```bash
export KAKAOCLOUD_APPLICATION_CREDENTIAL_ID="복사한-credential-id"
export KAKAOCLOUD_APPLICATION_CREDENTIAL_SECRET="복사한-credential-secret"
```

### 8단계: 환경 변수 로드

```bash
source .env

# 확인
echo $KAKAOCLOUD_APPLICATION_CREDENTIAL_ID
```

## 🔍 문제 해결

### Credential 메뉴가 안 보이는 경우
- 계정 권한 확인 필요
- 프로젝트 관리자 또는 소유자 권한 필요
- 조직 관리자에게 문의

### Secret을 잃어버린 경우
- 다시 확인 불가능
- 새 Credential을 생성해야 함
- 기존 Credential은 삭제 권장

### 권한 오류가 발생하는 경우
- Credential의 권한 범위 확인
- 필요한 서비스 권한 추가
- IAM 정책 검토

## 📸 참고 스크린샷 경로

콘솔 > IAM > Application Credential > 생성

