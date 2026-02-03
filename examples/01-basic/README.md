# 예제 1: 기본 설정

카카오 클라우드 Terraform Provider의 기본 설정과 데이터 소스 조회 예제입니다.

## 목표

- Provider 설정 이해하기
- 데이터 소스를 사용한 정보 조회
- Terraform 기본 명령어 익히기

## 사용 방법

### 1. 환경 변수 설정

```bash
cd examples/01-basic

# 상위 디렉토리의 .env 파일 사용
source ../../.env
```

### 2. Terraform 초기화

```bash
terraform init
```

### 3. 실행 계획 확인

```bash
terraform plan
```

### 4. 적용

```bash
terraform apply
```

### 5. 출력 확인

```bash
terraform output
```

## 학습 포인트

1. **Provider 블록**: KakaoCloud provider 설정 방법
2. **데이터 소스**: 기존 리소스 정보 조회
3. **출력**: 조회한 정보 출력

## 다음 단계

다음은 `02-network` 예제로 VPC와 네트워크 리소스를 생성해보세요!
