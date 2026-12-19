#!/usr/bin/env bash

PACKAGE_LIST=(
    cockpit
    cockpit-machine
    cockpit-podman
)

# check if script running as root. if not, exit.
if (( $EUID != 0 )); then
    echo "${0##*/}: Please run the script as root."
    exit
fi

# install common workstation apps
if [ -f ./workstation-common.sh ]; then
    bash ./server-common.sh
fi

# install packages
for p in "${PACKAGE_LIST[@]}"
do
    apt install -y $p
done

# install cockpit-compose
curl -LO https://github.com/RXTX4816/cockpit-compose/releases/latest/download/cockpit-compose-latest.deb
apt install -y ./cockpit-compose-latest.deb
