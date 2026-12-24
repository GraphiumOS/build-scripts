#!/usr/bin/env bash
set -euo pipefail

SERIAL="${1:-$(adb devices | awk '/^emulator-/{print $1; exit}')}"

if [[ -z "$SERIAL" ]]; then
    echo "Error: No running emulator found. Start an emulator or pass its serial as \$1." >&2
    exit 1
fi

echo "Using device: $SERIAL"
adb -s "$SERIAL" root
adb -s "$SERIAL" wait-for-device

adb -s "$SERIAL" shell "
    pm enable app.grapheneos.setupwizard &&
    settings put global device_provisioned 0 &&
    settings put secure user_setup_complete 0 &&
    am start -n app.grapheneos.setupwizard/.view.activity.WelcomeActivity
"
