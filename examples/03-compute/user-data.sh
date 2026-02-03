#!/bin/bash
# 인스턴스 초기화 스크립트

set -e

# 로그 파일 설정
LOG_FILE="/var/log/user-data.log"
exec > >(tee -a $LOG_FILE)
exec 2>&1

echo "=== User Data Script Started at $(date) ==="

# 시스템 업데이트
echo "Updating system packages..."
apt-get update -y
apt-get upgrade -y

# 기본 패키지 설치
echo "Installing basic packages..."
apt-get install -y \
    curl \
    wget \
    git \
    vim \
    htop \
    net-tools \
    nginx

# Nginx 설정
echo "Configuring Nginx..."
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>KakaoCloud Instance</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            background-color: white;
            border-radius: 8px;
            padding: 30px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
        }
        .info {
            background-color: #f9f9f9;
            border-left: 4px solid #4CAF50;
            padding: 15px;
            margin: 20px 0;
        }
        code {
            background-color: #f4f4f4;
            padding: 2px 6px;
            border-radius: 3px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎉 KakaoCloud Instance is Running!</h1>
        <div class="info">
            <p><strong>Hostname:</strong> <code>${hostname}</code></p>
            <p><strong>Server:</strong> Nginx</p>
            <p><strong>Managed by:</strong> Terraform</p>
        </div>
        <p>이 페이지는 KakaoCloud Terraform 예제로 생성된 인스턴스입니다.</p>
        <p>인스턴스가 정상적으로 작동하고 있습니다! ✅</p>
    </div>
</body>
</html>
EOF

# Nginx 시작
systemctl enable nginx
systemctl start nginx

# 방화벽 설정 (선택사항)
# ufw allow 22/tcp
# ufw allow 80/tcp
# ufw allow 443/tcp
# ufw --force enable

# 호스트명 설정
echo "Setting hostname..."
hostnamectl set-hostname ${hostname}

# 완료 메시지
echo "=== User Data Script Completed at $(date) ==="
echo "Instance initialization successful!"
