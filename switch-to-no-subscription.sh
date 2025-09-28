#!/usr/bin/env bash
# switch-to-no-subscription.sh
# Script to switch Proxmox VE 9 (Debian 13 Trixie) to the no-subscription repositories

set -e

echo "=== Disabling pve-enterprise.sources ==="
if [ -f /etc/apt/sources.list.d/pve-enterprise.sources ]; then
  if grep -q "^Enabled:" /etc/apt/sources.list.d/pve-enterprise.sources; then
    sed -i 's/^Enabled:.*/Enabled: no/' /etc/apt/sources.list.d/pve-enterprise.sources
  else
    sed -i '1i Enabled: no' /etc/apt/sources.list.d/pve-enterprise.sources
  fi
  echo "✅ pve-enterprise.sources disabled"
else
  echo "⚠️  pve-enterprise.sources not found, skipping"
fi

echo "=== Creating pve-no-subscription.sources ==="
cat >/etc/apt/sources.list.d/pve-no-subscription.sources <<'EOF'
Types: deb
URIs: http://download.proxmox.com/debian/pve
Suites: trixie
Components: pve-no-subscription
Signed-By: /usr/share/keyrings/proxmox-release-trixie.gpg
EOF
echo "✅ pve-no-subscription.sources created"

echo "=== Checking for ceph.sources ==="
if [ -f /etc/apt/sources.list.d/ceph.sources ]; then
  echo "Found ceph.sources, disabling enterprise repo..."
  if grep -q "^Enabled:" /etc/apt/sources.list.d/ceph.sources; then
    sed -i 's/^Enabled:.*/Enabled: no/' /etc/apt/sources.list.d/ceph.sources
  else
    sed -i '1i Enabled: no' /etc/apt/sources.list.d/ceph.sources
  fi

  echo "Creating ceph-no-subscription.sources..."
  cat >/etc/apt/sources.list.d/ceph-no-subscription.sources <<'EOF'
Types: deb
URIs: http://download.proxmox.com/debian/ceph-quincy
Suites: trixie
Components: no-subscription
Signed-By: /usr/share/keyrings/proxmox-release-trixie.gpg
EOF
  echo "✅ ceph-no-subscription.sources created"
else
  echo "ℹ️  ceph.sources not found, skipping"
fi

echo "=== Updating package lists ==="
apt update

echo "✅ Done!"
echo "You can now run: apt full-upgrade -y to upgrade your system."
