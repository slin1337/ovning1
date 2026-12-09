#!/bin/bash

#GREEN='\033[0;32m'
#YELLOW='\033[0;33m'
#XX='\033[0m'

echo -e "===== System information ====="
uname -a
echo ""

echo "===== Universiell crontab ====="
cat /etc/crontab
echo ""

echo "===== Lokal användarens crontab ====="
crontab -l
echo ""

echo "===== Filer med SUID bit satt ====="
find / -perm -u=s -type f 2>/dev/null
echo ""

echo "===== Filer med GUID bit satt ====="
find / -perm -u=g -type f 2>/dev/null | head -n 20
echo "...Det finns antagligen fler GUID filer att undersöka"
echo ""

echo "===== Valfri programvara installerad (/opt) ====="
ls /opt
echo ""

echo "===== Undersöker sudo behörigheter ====="
sudo -l
echo ""

echo "===== Användarnamn och grupper ======"
id
echo ""

echo "===== Lyssnande portar ======"
ps aux | grep LISTEN
echo ""

echo "===== Kollar användarens .ssh katalog"
ls /home/$USER/.ssh
echo ""
