#!/bin/bash

echo "===== GrapheneOS Dependency Check ====="

commands=(
git
git-lfs
repo
python3
gpg
ssh
ssh-keygen
openssl
diff
hostname
rsync
unzip
zip
node
npm
yarn
gperf
)

missing=0

for cmd in "${commands[@]}"; do
    if command -v "$cmd" >/dev/null 2>&1; then
        echo "[OK] $cmd"
    else
        echo "[MISSING] $cmd"
        missing=$((missing+1))
    fi
done

echo
echo "===== 32-bit Libraries ====="

dpkg -s libc6:i386 >/dev/null 2>&1 \
    && echo "[OK] 32-bit glibc" \
    || echo "[MISSING] 32-bit glibc"

dpkg -s libstdc++6:i386 >/dev/null 2>&1 \
    && echo "[OK] 32-bit GCC runtime" \
    || echo "[MISSING] 32-bit GCC runtime"

echo
echo "===== Versions ====="

git --version
python3 --version
node --version
npm --version
yarn --version
repo --version

echo
echo "===== RESULT ====="

if [ "$missing" -eq 0 ]; then
    echo "All required commands are installed."
else
    echo "$missing commands are missing."
fi

