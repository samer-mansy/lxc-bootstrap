# ⚙️ LXC Bootstrap CLI Tool

> *Because setting up containers manually is fun… the first 3 times.* 😄

A **simple interactive Bash tool** to bootstrap Linux / LXC environments with:

* Network configuration
* SSH setup
* User creation
* Firewall rules
* Basic system tools

---

## ⚡ Quick Start

```bash
bash lxc-bootstrap.sh
```

✔ Fully interactive CLI wizard
✔ Works on Debian/Ubuntu-based systems
✔ Designed for LXC / minimal environments

---

## 🚀 What This Tool Does

### 🌐 1. Network Configuration

* Detects available network interfaces
* Lets you select the active interface
* Supports:

  * DHCP mode
  * Static IP mode

✔ Automatically writes to `/etc/network/interfaces`

---

### 👤 2. User Management

* Creates a new system user
* Adds user to `sudo` group
* Optional:

  * Passwordless sudo mode

---

### 🔐 3. SSH Setup

* Installs OpenSSH server
* Enables SSH service
* Configures basic SSH settings

⚠️ Note: Defaults allow root + password login (meant for lab/testing environments)

---

### 🔥 4. Firewall (UFW)

* Installs UFW firewall
* Automatically allows SSH
* Enables firewall with safe defaults

---

### 🧰 5. System Tools

Installs common admin tools:

* curl
* vim
* git
* htop
* net-tools
* sudo

---

### 🌍 6. DNS Fix

* Sets Google DNS (8.8.8.8)
* Sets Cloudflare DNS (1.1.1.1)

---

## 🧠 Workflow Overview

```
Start Script
   │
   ├── Detect Network Interfaces
   ├── Select Interface
   ├── Configure Network (DHCP/Static)
   ├── Fix DNS
   ├── Install Tools
   ├── Setup SSH
   ├── Create User
   ├── Enable Firewall
   │
   ▼
✔ Ready-to-use LXC/Server environment
```

---

## 💡 Features

* ⚡ Fully interactive setup wizard
* 🧠 Auto-detects network interfaces
* 🖥️ Supports LXC / minimal containers
* 🔐 Basic SSH + firewall configuration
* 👤 User provisioning built-in

---

## ⚠️ Security Notes (IMPORTANT)

This script is designed for **lab / homelab environments**.

Before production use:

* ❌ Disable root SSH login
* 🔑 Use SSH key authentication only
* 🔥 Harden SSH config further
* 🧱 Restrict firewall rules by IP

---

## 🛠️ Requirements

* Debian / Ubuntu base system
* Root privileges
* Working network interface

---

## 📦 Installed Packages

* openssh-server
* ufw
* sudo
* curl
* git
* vim
* htop
* net-tools

---

## 🧪 Use Cases

* 🏠 Home lab LXC containers
* ☁️ Cloud VM initialization
* 🖥️ Fresh Linux server setup
* ⚙️ Rapid testing environments

---

## 🐛 Limitations

* Uses `/etc/network/interfaces` (not Netplan)
* Basic SSH security (not production hardened)
* DNS is overwritten in `/etc/resolv.conf`
* Assumes single active interface for simplicity

---

## 🔧 Suggested Improvements

If you want to upgrade this tool:

* Add SSH key authentication
* Replace DNS handling with systemd-resolved
* Add fail2ban integration
* Add VLAN support
* Add logging system
* Add rollback feature

---

## 🚀 Why This Script Exists

Instead of running:

* `ip a`
* `nano /etc/network/interfaces`
* `adduser`
* `apt install openssh-server`
* `ufw enable`

👉 You run **one script and everything is ready**

---

## 👨‍💻 Author

**Samer Mansy**

> Because I got tired of configuring LXC containers the hard way 😄
