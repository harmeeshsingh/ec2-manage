#!/bin/bash
# bootstrap.sh
# Runs ONCE when the instance is first created
# Install all dependencies your platform pipeline needs

set -e  # Exit on any error

echo "============================================"
echo "🔧 Bootstrapping EC2 Instance"
echo "============================================"

# Update system packages
sudo yum update -y

# Install common tools
sudo yum install -y \
  git \
  curl \
  wget \
  unzip \
  python3 \
  python3-pip \
  docker

# Start Docker service
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker ec2-user

# Install AWS CLI v2 (usually pre-installed on Amazon Linux 2)
if ! command -v aws &> /dev/null; then
  curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
  unzip awscliv2.zip
  sudo ./aws/install
  rm -rf awscliv2.zip aws/
fi

echo "============================================"
echo "✅ Bootstrap Complete!"
echo "============================================"
