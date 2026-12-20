#!/usr/bin/bash

# globals
PACKAGE_LIST=(
    vim
    emacs-nox
    ufw
    git
    htop
    make
    gcc
    podman
    podman-compose
    mpv
    ufw
    tmux
    newsboat
    irssi
    tree
    nmap
    traceroute
    curl
    lynx
    
)

# check if script running as root. if not, exit.
if (( $EUID != 0 )); then
    echo "${0##*/}: Please run the script as root."
    exit
fi

# modify sources to include contrib
perl -p -i -e 's/main/main contrib/' /etc/apt/sources.list

# modify sshd_config to allow public key authentication
perl -p -i -e 's/#PubkeyAuthentication yes/PubkeyAuthentication yes/' /etc/ssh/sshd_config
perl -p -i -e 's/#AuthorizedKeysFile      .ssh/authorized_keys .ssh/authorized_keys2/AuthorizedKeysFile      .ssh/authorized_keys .ssh/authorized_keys2/' /etc/ssh/sshd_config

# update sources and upgrade distro
apt update && apt upgrade -y

# install packages
for p in "${PACKAGE_LIST[@]}"
do
    apt install -y $p
done

# enable host firewall
ufw allow 22/tcp
ufw enable
ufw logging on
