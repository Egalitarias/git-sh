#!/bin/bash

if [ ! "${USER}" == "root" ]; then
    echo "Run as root, bye"
    exit 0
fi

echo "Root check success"

apt -y upgrade
apt -y install

ufw default deny incoming
ufw default deny routed  
ufw default allow outgoing 

ufw allow 22
ufw allow 80
ufw allow 443
ufw allow 8000
ufw allow 8100
ufw allow 8101
ufw allow 8102
ufw enable
ufw status

echo "Use this random password: "
tr -dc "\!-\~" </dev/urandom | head -c 64 ; echo
adduser deploy
addgroup apps
usermod -G apps deploy
mkdir /src
chmod 777 /src

echo "Editor set to vi"
echo "export EDITOR=vi" >> ~/.bashrc

