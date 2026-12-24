#!/bin/bash

set -e

# ==============================
# CONFIG
# ==============================

DEVICE=frankel
OUT_FILE=out/build_date.txt
PREV_FILE=out/build_date.txt.prev
PRODUCT_OUT="out/target/product/$DEVICE"


# ==============================
# STEP 1: BUILD NUMBER LOGIC
# ==============================

export OFFICIAL_BUILD=true
export BUILD_DATETIME=$(TZ=Asia/Kolkata date +%s)

TODAY=$(date +%Y%m%d)
BUILD_NUMBER=""

rm -rf $OUT_FILE
for d in releases/*/; do
    if [ -d "$d" ]; then basename "$d" ; fi
done


read -p "Enter increment number (00-99): " COUNT
COUNT=$(printf "%02d" "$((10#$COUNT))")

echo "📅 Today: $TODAY"
    BUILD_NUMBER="${TODAY}${COUNT}"



echo "🔢 Build number: $BUILD_NUMBER"

mkdir -p out
echo "$BUILD_NUMBER" > "$OUT_FILE"

# ==============================
# STEP 1b: RELEASE QUESTIONS (asked now, used after the build)
# ==============================

# previous build number and the key passphrase, checked right away
source script/release-lib.sh
release_ask "$DEVICE" "$BUILD_NUMBER"

# ==============================
# STEP 2: CLEAN PRODUCT OUT
# ==============================

echo "🧹 Cleaning previous build output..."

if [ -d "$PRODUCT_OUT" ]; then
#    rm -rf "$PRODUCT_OUT"
    echo "✅ Removed $PRODUCT_OUT"
else
    echo "ℹ️ No previous build directory"
fi

# ==============================
# STEP 3: ENV SETUP
# ==============================

echo "🔧 Setting up build environment..."

source build/envsetup.sh
lunch ${DEVICE}

# ==============================
# STEP 4: BUILD CORE
# ==============================

echo " Building full os..."

m 

echo "🏗️ Building images..."

m   target-files-package

# ==============================
# STEP 5: OTA TOOLS
# ==============================

echo "📦 Building OTA tools..."

m otatools-package

# ==============================
# STEP 6: FINALIZE
# ==============================

echo "🔚 Finalizing..."

./script/finalize.sh

# ==============================
# STEP 7: RELEASE, DELTA, SERVE
# ==============================

# Signed release, delta from the previous build and script/serve-update.sh (it does not return);
# the previous-build file is written once the release is done.
echo "🎉 Build completed successfully! Releasing..."
release_run
