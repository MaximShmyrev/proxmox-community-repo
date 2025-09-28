# Proxmox VE 9 — Switch to No-Subscription Repositories

This repository contains a script to switch **Proxmox VE 9**  
(Debian 13 Trixie) from the default **enterprise repositories**  
(which require a paid subscription) to the **no-subscription repositories**.

## 🚀 Usage

1. Clone this repository to your Proxmox node:
   ```bash
   git clone https://github.com/MaximShmyrev/proxmox-community-repo.git 
   cd proxmox-no-subscription
   ```

2. Make the script executable:
   ```bash
   chmod +x switch-to-no-subscription.sh
   ```

3. Run the script:
   ```bash
   ./switch-to-no-subscription.sh
   ```

4. Update the package lists (the script already runs `apt update`,  
   but you can run it again manually if you want to verify):
   ```bash
   apt update
   ```

5. Upgrade the system packages:
   ```bash
   apt full-upgrade -y
   ```

## 📋 What the script does

- Disables `/etc/apt/sources.list.d/pve-enterprise.sources`
- Creates `/etc/apt/sources.list.d/pve-no-subscription.sources`
- If `/etc/apt/sources.list.d/ceph.sources` exists:
  - Disables it
  - Creates `/etc/apt/sources.list.d/ceph-no-subscription.sources`
- Runs `apt update` at the end

## ⚠️ Notes

- This script is intended for **Proxmox VE 9** on Debian 13 (Trixie).
- If you upgrade to a future major version of Proxmox, make sure to adjust the `Suites:` value to match the new Debian codename.
- If you are not using Ceph, you can safely ignore the ceph repository part.

## ✅ Why use no-subscription

The no-subscription repositories are publicly available and contain the same
packages as the enterprise repository, but without access to enterprise support.

This is the recommended setup for home labs, testing, and non-commercial use.
