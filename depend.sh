#!/bin/bash

set -e

echo "Updating Ubuntu..."
sudo apt update

echo "Enabling 32-bit architecture..."
sudo dpkg --add-architecture i386
sudo apt update

echo "Installing GrapheneOS dependencies..."

sudo apt install -y \
git git-lfs repo \
python3 gnupg \
openssh-client openssl \
diffutils fontconfig libfontconfig1 \
libfreetype6 fonts-dejavu-core \
hostname rsync \
unzip zip gperf \
build-essential \
libc6:i386 \
libstdc++6:i386 \
libgcc-s1:i386 \
curl wget ca-certificates

echo "Installing Node.js 24..."

curl -fsSL https://deb.nodesource.com/setup_24.x | sudo -E bash -

sudo apt install -y nodejs

echo "Installing Yarn..."

sudo npm install -g yarn

echo "Configuring Git LFS..."

sudo git lfs install --system

echo "=================================="
echo " GrapheneOS dependencies installed"
echo "=================================="

echo "Git: $(git --version)"
echo "Repo: $(repo --version)"
echo "Python: $(python3 --version)"
echo "Node: $(node --version)"
echo "NPM: $(npm --version)"
echo "Yarn: $(yarn --version)"

