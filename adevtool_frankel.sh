#!/bin/bash

set -e  # stop on error

echo "🔧 Setting up environment..."

# --- Fix sandbox issue (MAIN FIX) ---
export SANDBOXING_DISABLED=1

# --- Optional: skip dependency build (faster) ---
export ADEVTOOL_SKIP_DEP_BUILD=1

# --- Enable user namespaces (safe to run repeatedly) ---
sudo sysctl -w kernel.unprivileged_userns_clone=1 >/dev/null
sudo sysctl -w user.max_user_namespaces=15000 >/dev/null

# --- Optional: relax AppArmor (only if needed) ---
sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0 >/dev/null || true

echo "🚀 Running adevtool..."

adevtool generate-all -d frankel

echo "✅ Done! Vendor blobs generated at:"
echo "   vendor/google_devices/frankel"
