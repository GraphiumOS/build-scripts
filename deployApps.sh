#!/bin/bash

# ==============================
# CONFIG
# ==============================

SRC_BASE=~/AndroidStudioProjects
VENDOR_BASE=~/android/graphiumos-17-qpr2/vendor

# Format:
# "ProjectFolder:VendorFolder:OutputAPKName"
APPS=(
    "Dialer:Gdialer:dialer.apk"
    "Clock:Gclock:clock.apk"
    "Contacts:Gcontacts:contacts.apk"
    "Messages:Gmessages:messages.apk"
    "Calculator:Gcalculator:calculator.apk"
    "BCR:bcr:bcr.apk"
)

# ==============================
# SCRIPT
# ==============================

echo "🚀 Copying APKs to vendor..."

for APP in "${APPS[@]}"; do
    PROJECT="${APP%%:*}"
    REST="${APP#*:}"
    VENDOR="${REST%%:*}"
    APK_NAME="${REST##*:}"

    SRC_APK="$SRC_BASE/$PROJECT/app/build/outputs/apk/debug/app-debug.apk"
    DEST_APK="$VENDOR_BASE/$VENDOR/$APK_NAME"

    if [ ! -f "$SRC_APK" ]; then
        echo "❌ Missing: $SRC_APK"
        continue
    fi

    echo "📦 $PROJECT → $VENDOR/$APK_NAME"

    cp "$SRC_APK" "$DEST_APK"

    echo "✅ Done"
done

echo "🎉 All APKs copied!"
