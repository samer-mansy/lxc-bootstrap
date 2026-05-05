#!/bin/bash

set -e

# =========================
# Colors
# =========================
GREEN="\e[32m"
RED="\e[31m"
YELLOW="\e[33m"
NC="\e[0m"

# =========================
# Functions
# =========================

get_interfaces() {
  mapfile -t IFACES < <(ip -o link show | awk -F': ' '{print $2}' | grep -E 'eth|ens' | cut -d'@' -f1)
}

show_interfaces() {
  echo -e "${YELLOW}Available Interfaces:${NC}"
  for i in "${!IFACES[@]}"; do
    IP=$(ip -4 addr show ${IFACES[$i]} | grep -oP '(?<=inet\s)\d+(\.\d+){3}' | head -n1)
    echo "$i) ${IFACES[$i]}  (IP: ${IP:-none})"
  done
}

select_interface() {
  read -p "Select interface number: " IDX
  INTERFACE=${IFACES[$IDX]}

  if [ -z "$INTERFACE" ]; then
    echo -e "${RED}Invalid selection${NC}"
    exit 1
  fi

  echo -e "${GREEN}Selected: $INTERFACE${NC}"
}

configure_network() {
  echo "1) DHCP"
  echo "2) Static"
  read -p "Choose mode: " MODE

  if [ "$MODE" == "1" ]; then
    cat <<EOF > /etc/network/interfaces
auto lo
iface lo inet loopback

auto $INTERFACE
iface $INTERFACE inet dhcp
EOF
  else
    read -p "Enter IP: " IP
    read -p "Enter CIDR (e.g. 24): " CIDR
    read -p "Enter Gateway: " GW

    cat <<EOF > /etc/network/interfaces
auto lo
iface lo inet loopback

auto $INTERFACE
iface $INTERFACE inet static
    address $IP/$CIDR
    gateway $GW
    dns-nameservers 8.8.8.8 1.1.1.1
EOF
  fi

  systemctl restart networking || true
}

setup_ssh() {
  echo -e "${YELLOW}Configuring SSH...${NC}"

  apt install -y openssh-server

  cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak

  sed -i 's/#PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config
  sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

  systemctl enable ssh
  systemctl restart ssh

  echo -e "${GREEN}SSH ready${NC}"
}

create_user() {
  read -p "Enter username: " USERNAME

  if id "$USERNAME" &>/dev/null; then
    echo "User exists"
  else
    adduser $USERNAME

    # Add to sudo group
    usermod -aG sudo $USERNAME

    # Optional: passwordless sudo
    read -p "Allow sudo without password? (y/n): " NOPASS

    if [[ "$NOPASS" == "y" ]]; then
      echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME
      chmod 440 /etc/sudoers.d/$USERNAME
    fi
  fi

  echo "=== Testing sudo ==="
  su - $USERNAME -c "sudo whoami"
}

setup_firewall() {
  echo -e "${YELLOW}Setting up firewall...${NC}"

  apt install -y ufw

  ufw allow OpenSSH
  ufw --force enable

  echo -e "${GREEN}Firewall enabled${NC}"
}

install_tools() {
  echo -e "${YELLOW}Installing tools...${NC}"

  apt update
  apt install -y sudo curl vim git htop net-tools

  echo -e "${GREEN}Tools installed${NC}"
}

fix_dns() {
  echo "nameserver 8.8.8.8" > /etc/resolv.conf
  echo "nameserver 1.1.1.1" >> /etc/resolv.conf
}

# =========================
# MAIN MENU
# =========================

clear
echo "=============================="
echo "   LXC Bootstrap CLI Tool"
echo "=============================="

get_interfaces
show_interfaces
select_interface

echo ""
configure_network
fix_dns

echo ""
install_tools
setup_ssh
create_user
setup_firewall

echo ""
echo -e "${GREEN}✔ Setup Completed Successfully${NC}"